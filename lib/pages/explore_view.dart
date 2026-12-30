import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../theme/vista_theme.dart';
import '../widgets/gear_artwork.dart';
import '../widgets/vista_chrome.dart';
import '../widgets/vista_motion.dart';
import 'store_profile_page.dart';

class ExploreStudio {
  const ExploreStudio({
    required this.id,
    required this.shortName,
    required this.name,
    required this.areaLabel,
    required this.streetAddress,
    required this.distanceKm,
    required this.subtitleDetail,
    required this.openUntil,
    required this.rating,
    required this.coordinates,
    required this.artwork,
    this.useCameraPhoto = false,
    this.openNow = true,
    this.verified = true,
  });

  final String id;
  final String shortName;
  final String name;
  final String areaLabel;
  final String streetAddress;
  final double distanceKm;
  final String subtitleDetail;
  final String openUntil;
  final double rating;
  final LatLng coordinates;
  final StoreArtworkType artwork;
  final bool useCameraPhoto;
  final bool openNow;
  final bool verified;

  String get distanceText =>
      '${distanceKm.toStringAsFixed(1).replaceAll('.', ',')} km';
}

class ExploreView extends StatefulWidget {
  const ExploreView({
    super.key,
    this.location = 'Yogyakarta',
    this.initialMapMode = false,
  });

  final String location;
  final bool initialMapMode;

  @override
  State<ExploreView> createState() => _ExploreViewState();
}

class _ExploreViewState extends State<ExploreView> {
  static const LatLng _jogjaCenter = LatLng(-7.7860, 110.3765);
  static const LatLng _userLocation = LatLng(-7.7885, 110.3745);

  static const List<ExploreStudio> _studios = <ExploreStudio>[
    ExploreStudio(
      id: 'kinolens',
      shortName: 'KinoLens',
      name: 'KinoLens Studio',
      areaLabel: 'Jakal KM 6',
      streetAddress: 'Jl. Kaliurang KM 6',
      distanceKm: 1.2,
      subtitleDetail: '42 unit · Buka s/d 21.00',
      openUntil: '21.00',
      rating: 4.9,
      coordinates: LatLng(-7.7810, 110.3860),
      artwork: StoreArtworkType.kinoLens,
    ),
    ExploreStudio(
      id: 'aperture',
      shortName: 'Aperture',
      name: 'ApertureLab Jogja',
      areaLabel: 'Jakal KM 6',
      streetAddress: 'Jl. Mangkubumi No. 44',
      distanceKm: 2.4,
      subtitleDetail: '28 unit · Buka s/d 20.00',
      openUntil: '20.00',
      rating: 4.8,
      coordinates: LatLng(-7.7755, 110.3660),
      artwork: StoreArtworkType.apertureLab,
      useCameraPhoto: true,
    ),
    ExploreStudio(
      id: 'framehouse',
      shortName: 'FrameHouse',
      name: 'FrameHouse Studio',
      areaLabel: 'Gejayan',
      streetAddress: 'Jl. Affandi No. 18',
      distanceKm: 3.1,
      subtitleDetail: '19 paket lampu & audio',
      openUntil: '21.00',
      rating: 4.9,
      coordinates: LatLng(-7.7960, 110.3890),
      artwork: StoreArtworkType.kinoLens,
      verified: false,
    ),
  ];

  static const List<String> _tabs = <String>[
    'Terdekat',
    'Rating 4.8+',
    'Buka Sekarang',
  ];

  final TextEditingController _searchController = TextEditingController();
  final MapController _mapController = MapController();

  late bool _isMapMode;
  int _tabIndex = 0;
  String _selectedStudioId = _studios.first.id;

  @override
  void initState() {
    super.initState();
    _isMapMode = widget.initialMapMode;
  }

  @override
  void dispose() {
    _searchController.dispose();
    _mapController.dispose();
    super.dispose();
  }

  List<ExploreStudio> get _filteredStudios {
    final query = _searchController.text.trim().toLowerCase();
    final list = _studios.where((studio) {
      if (_tabIndex == 1 && studio.rating < 4.8) return false;
      if (_tabIndex == 2 && !studio.openNow) return false;
      if (query.isEmpty) return true;
      return studio.name.toLowerCase().contains(query) ||
          studio.streetAddress.toLowerCase().contains(query) ||
          studio.areaLabel.toLowerCase().contains(query);
    }).toList();

    list.sort((a, b) {
      if (_tabIndex == 1) return b.rating.compareTo(a.rating);
      return a.distanceKm.compareTo(b.distanceKm);
    });
    return list;
  }

  ExploreStudio get _selectedStudio {
    return _studios.firstWhere(
      (s) => s.id == _selectedStudioId,
      orElse: () => _studios.first,
    );
  }

  void _selectStudioOnMap(ExploreStudio studio) {
    setState(() => _selectedStudioId = studio.id);
    _mapController.move(studio.coordinates, 14.0);
  }

  void _openStoreProfile(ExploreStudio studio) {
    Navigator.of(context).push(
      VistaPageRoute<void>(
        builder: (_) => StoreProfilePage(
          storeName: studio.name,
          city: widget.location,
        ),
      ),
    );
  }

  void _showToast(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return _isMapMode ? _buildMapView() : _buildListView();
  }

  Widget _buildListView() {
    final studios = _filteredStudios;

    return SingleChildScrollView(
      key: const ValueKey<String>('explore_list'),
      padding: const EdgeInsets.fromLTRB(
        VistaSpace.lg,
        VistaSpace.base,
        VistaSpace.lg,
        VistaSpace.xl,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header: Jelajah Studio. | Lihat Peta ->
              Row(
                children: [
                  Expanded(
                    child: Semantics(
                      header: true,
                      child: const Text(
                        'Jelajah Studio.',
                        style: VistaTextStyles.displayTitle,
                      ),
                    ),
                  ),
                  TextButton(
                    key: const Key('explore_mode_peta'),
                    onPressed: () => setState(() => _isMapMode = true),
                    child: const Text('Lihat Peta →'),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              // Clean subtle search bar
              Container(
                decoration: BoxDecoration(
                  color: VistaColors.subtle,
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.fromLTRB(14, 2, 4, 2),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        key: const Key('explore_search_input'),
                        controller: _searchController,
                        onChanged: (_) => setState(() {}),
                        decoration: InputDecoration(
                          hintText:
                              '${widget.location} · Cari studio atau gear...',
                          filled: false,
                          border: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          contentPadding:
                              const EdgeInsets.symmetric(vertical: 12),
                        ),
                      ),
                    ),
                    if (_searchController.text.isNotEmpty)
                      IconButton(
                        tooltip: 'Hapus pencarian',
                        onPressed: () {
                          _searchController.clear();
                          setState(() {});
                        },
                        icon: const Icon(
                          Icons.close_rounded,
                          size: 18,
                          color: VistaColors.inkSecondary,
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 6),
              // Underline filter tabs
              VistaUnderlineTabBar(
                tabs: _tabs,
                selectedIndex: _tabIndex,
                onSelected: (index) => setState(() => _tabIndex = index),
              ),
              const SizedBox(height: 16),
              if (studios.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 28),
                  child: Center(
                    child: Text(
                      'Studio tidak ditemukan di area ini.',
                      style: VistaTextStyles.body,
                    ),
                  ),
                )
              else
                Column(
                  children: [
                    for (var i = 0; i < studios.length; i++) ...[
                      if (i > 0) const SizedBox(height: 22),
                      _MinimalStudioCard(
                        studio: studios[i],
                        onOpenStore: () => _openStoreProfile(studios[i]),
                        onLocateOnMap: () {
                          setState(() {
                            _selectedStudioId = studios[i].id;
                            _isMapMode = true;
                          });
                        },
                      ),
                    ],
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMapView() {
    final selected = _selectedStudio;

    return Column(
      key: const ValueKey<String>('explore_map'),
      children: [
        // Top bar: < | Peta Studio | Daftar
        VistaTopBar(
          title: 'Peta Studio',
          onBack: () => setState(() => _isMapMode = false),
          trailing: TextButton(
            key: const Key('explore_mode_daftar'),
            onPressed: () => setState(() => _isMapMode = false),
            child: const Text('Daftar'),
          ),
        ),
        // Real Yogyakarta OpenStreetMap in crisp editorial frame
        Expanded(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: Stack(
                children: [
                  Positioned.fill(
                    child: FlutterMap(
                      mapController: _mapController,
                      options: MapOptions(
                        initialCenter: _jogjaCenter,
                        initialZoom: 13.0,
                        minZoom: 11.0,
                        maxZoom: 18.0,
                        interactionOptions: const InteractionOptions(
                          flags: InteractiveFlag.all & ~InteractiveFlag.rotate,
                        ),
                      ),
                      children: [
                        TileLayer(
                          urlTemplate:
                              'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                          userAgentPackageName: 'id.vista.vista_flutter',
                          errorTileCallback: (_, _, _) {},
                        ),
                        MarkerLayer(
                          markers: [
                            // Teal center user location dot
                            Marker(
                              point: _userLocation,
                              width: 32,
                              height: 32,
                              child: ExcludeSemantics(
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: VistaColors.accentTeal
                                        .withValues(alpha: 0.22),
                                    shape: BoxShape.circle,
                                  ),
                                  padding: const EdgeInsets.all(7),
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: VistaColors.accentTeal,
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: VistaColors.surface,
                                        width: 2,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            ..._studios.map((studio) {
                              final isSelected = studio.id == selected.id;
                              return Marker(
                                point: studio.coordinates,
                                width: 200,
                                height: 48,
                                child: Center(
                                  child: Semantics(
                                    button: true,
                                    selected: isSelected,
                                    label:
                                        'Studio ${studio.name}, jarak ${studio.distanceText}',
                                    child: Material(
                                      color: isSelected
                                          ? VistaColors.dark
                                          : VistaColors.accentTeal,
                                      elevation: 0,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(
                                          VistaRadius.sm,
                                        ),
                                        side: const BorderSide(
                                          color: VistaColors.surface,
                                          width: 1.5,
                                        ),
                                      ),
                                      child: InkWell(
                                        key: Key('map_pin_${studio.id}'),
                                        borderRadius: BorderRadius.circular(
                                          VistaRadius.sm,
                                        ),
                                        onTap: () => _selectStudioOnMap(studio),
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: VistaSpace.md,
                                            vertical: VistaSpace.sm,
                                          ),
                                          child: Text(
                                            '${studio.shortName} · ${studio.distanceText}',
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w700,
                                              color: VistaColors.inkOnDark,
                                              fontFeatures:
                                                  VistaTextStyles.tabular,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            }),
                          ],
                        ),
                      ],
                    ),
                  ),
                  // Recenter Yogyakarta button (single purposeful frosted blur over live OSM tiles)
                  Positioned(
                    right: VistaSpace.md,
                    bottom: VistaSpace.md,
                    child: Semantics(
                      button: true,
                      label: 'Pusatkan peta ke Yogyakarta',
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(VistaRadius.md),
                        child: BackdropFilter(
                          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                          child: Material(
                            color: VistaColors.surface.withValues(alpha: 0.84),
                            shape: RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(VistaRadius.md),
                              side: const BorderSide(
                                color: VistaColors.borderHairline,
                                width: 1,
                              ),
                            ),
                            child: InkWell(
                              key: const Key('map_recenter_button'),
                              borderRadius:
                                  BorderRadius.circular(VistaRadius.md),
                              onTap: () =>
                                  _mapController.move(_jogjaCenter, 13.0),
                              child: const SizedBox(
                                width: VistaSpace.xxl,
                                height: VistaSpace.xxl,
                                child: Icon(
                                  Icons.my_location_rounded,
                                  color: VistaColors.accentTeal,
                                  size: 20,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        // Bottom Editorial Studio Preview Panel (matches Sheet 2 Peta Studio)
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 18),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 180),
                child: Column(
                  key: ValueKey<String>(selected.id),
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            selected.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                              color: VistaColors.inkPrimary,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        const VistaStatusBadge(
                          label: 'Studio Terverifikasi',
                          backgroundColor: VistaColors.accentTeal,
                          textColor: VistaColors.inkOnDark,
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${selected.streetAddress} · ${selected.distanceText} · Buka s/d ${selected.openUntil}',
                      style: VistaTextStyles.caption,
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            style: VistaTheme.compactElevated(
                              minWidth: 0,
                              height: 42,
                            ),
                            onPressed: () => _openStoreProfile(selected),
                            child: const Text('LIHAT TOKO'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: OutlinedButton(
                            style: VistaTheme.compactOutlined(
                              minWidth: 0,
                              height: 42,
                            ),
                            onPressed: () => _showToast(
                              'Membuka rute ke ${selected.name} (${selected.streetAddress}).',
                            ),
                            child: const Text('Arah Lokasi'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _MinimalStudioCard extends StatelessWidget {
  const _MinimalStudioCard({
    required this.studio,
    required this.onOpenStore,
    required this.onLocateOnMap,
  });

  final ExploreStudio studio;
  final VoidCallback onOpenStore;
  final VoidCallback onLocateOnMap;

  @override
  Widget build(BuildContext context) {
    return VistaPressable(
      pressedScale: 0.985,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: onLocateOnMap,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: SizedBox(
                width: double.infinity,
                height: 144,
                child: studio.useCameraPhoto
                    ? ExcludeSemantics(
                        child: Image.asset(
                          'assets/images/login_hero_camera.jpg',
                          fit: BoxFit.cover,
                        ),
                      )
                    : StoreThumbnailArtwork(type: studio.artwork, size: 144),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(studio.name, style: VistaTextStyles.sectionTitle),
                    const SizedBox(height: 3),
                    Text(
                      '${studio.areaLabel} · ${studio.distanceText} · ${studio.subtitleDetail}',
                      style: VistaTextStyles.caption,
                    ),
                    const SizedBox(height: 8),
                    VistaStatusBadge(
                      label: studio.verified
                          ? 'Studio Terverifikasi'
                          : 'Tersedia',
                      backgroundColor: studio.verified
                          ? VistaColors.accentTeal
                          : VistaColors.accentTealTint,
                      textColor: studio.verified
                          ? VistaColors.inkOnDark
                          : VistaColors.accentTealDeep,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              ElevatedButton(
                onPressed: onOpenStore,
                style: VistaTheme.compactElevated(
                  minWidth: 74,
                  height: 36,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                ),
                child: const Text('TOKO'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
