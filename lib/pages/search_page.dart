import 'package:flutter/material.dart';
import '../theme/vista_theme.dart';
import '../widgets/gear_artwork.dart';
import '../widgets/vista_chrome.dart';
import '../widgets/vista_motion.dart';

class SearchResultItem {
  const SearchResultItem({
    required this.id,
    required this.name,
    required this.badgeLabel,
    required this.badgeIsTealTint,
    required this.rating,
    required this.storeName,
    required this.distanceKm,
    required this.pricePerDay,
    required this.priceShort,
    required this.availableNow,
    required this.isEMount,
    required this.artwork,
  });

  final String id;
  final String name;
  final String badgeLabel;
  final bool badgeIsTealTint;
  final String rating;
  final String storeName;
  final double distanceKm;
  final int pricePerDay;
  final String priceShort;
  final bool availableNow;
  final bool isEMount;
  final GearArtworkType artwork;

  String get distanceText =>
      '${distanceKm.toStringAsFixed(1).replaceAll('.', ',')} km';
}

class SearchPage extends StatefulWidget {
  const SearchPage({
    super.key,
    this.location = 'Yogyakarta',
    this.initialQuery = '',
  });

  static const String routeName = '/search';

  final String location;
  final String initialQuery;

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  static const List<SearchResultItem> _catalog = <SearchResultItem>[
    SearchResultItem(
      id: 'sony-a7rv',
      name: 'Sony Alpha 7R V',
      badgeLabel: 'Tersedia',
      badgeIsTealTint: true,
      rating: '4,9',
      storeName: 'KinoLens',
      distanceKm: 1.2,
      pricePerDay: 450000,
      priceShort: 'Rp 450rb',
      availableNow: true,
      isEMount: true,
      artwork: GearArtworkType.mirrorlessCamera,
    ),
    SearchResultItem(
      id: 'fujifilm-xh2',
      name: 'Fujifilm X-H2',
      badgeLabel: 'Tersedia',
      badgeIsTealTint: true,
      rating: '4,9',
      storeName: 'ApertureLab',
      distanceKm: 2.4,
      pricePerDay: 380000,
      priceShort: 'Rp 380rb',
      availableNow: true,
      isEMount: false,
      artwork: GearArtworkType.cinemaCamera,
    ),
    SearchResultItem(
      id: 'fe-24-105',
      name: 'FE 24-105mm F4',
      badgeLabel: 'Tersedia',
      badgeIsTealTint: true,
      rating: '4,8',
      storeName: 'KinoLens',
      distanceKm: 1.2,
      pricePerDay: 220000,
      priceShort: 'Rp 220rb',
      availableNow: true,
      isEMount: true,
      artwork: GearArtworkType.zoomLens,
    ),
    SearchResultItem(
      id: 'gn60-flash',
      name: 'GN60 Flash LED',
      badgeLabel: 'Mirrorless',
      badgeIsTealTint: false,
      rating: '4,9',
      storeName: 'FrameHouse',
      distanceKm: 3.1,
      pricePerDay: 140000,
      priceShort: 'Rp 140rb',
      availableNow: true,
      isEMount: false,
      artwork: GearArtworkType.flashUnit,
    ),
  ];

  static const List<String> _tabs = <String>[
    'Terdekat',
    'Termurah',
    'Tersedia',
    'E-Mount',
  ];

  late final TextEditingController _queryController;
  final FocusNode _searchFocus = FocusNode();

  int _tabIndex = 0;
  final Set<String> _compareIds = <String>{'sony-a7rv', 'fujifilm-xh2'};

  @override
  void initState() {
    super.initState();
    _queryController = TextEditingController(text: widget.initialQuery);
  }

  @override
  void dispose() {
    _queryController.dispose();
    _searchFocus.dispose();
    super.dispose();
  }

  List<SearchResultItem> get _results {
    final query = _queryController.text.trim().toLowerCase();
    final filtered = _catalog.where((item) {
      if (_tabIndex == 2 && !item.availableNow) return false;
      if (_tabIndex == 3 && !item.isEMount) return false;
      if (query.isEmpty) return true;
      return item.name.toLowerCase().contains(query) ||
          item.storeName.toLowerCase().contains(query) ||
          item.badgeLabel.toLowerCase().contains(query);
    }).toList();

    filtered.sort((a, b) {
      if (_tabIndex == 1) {
        return a.pricePerDay.compareTo(b.pricePerDay);
      }
      return a.distanceKm.compareTo(b.distanceKm);
    });
    return filtered;
  }

  void _toggleCompare(SearchResultItem item) {
    setState(() {
      if (_compareIds.contains(item.id)) {
        _compareIds.remove(item.id);
      } else {
        _compareIds.add(item.id);
      }
    });
  }

  void _openCompareSheet() {
    final items =
        _catalog.where((item) => _compareIds.contains(item.id)).toList();

    showModalBottomSheet<void>(
      context: context,
      backgroundColor: VistaColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Bandingkan Gear (${items.length})',
                        style: VistaTextStyles.sectionTitle,
                      ),
                    ),
                    IconButton(
                      tooltip: 'Tutup',
                      onPressed: () => Navigator.of(sheetContext).pop(),
                      icon: const Icon(
                        Icons.close,
                        color: VistaColors.inkPrimary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                if (items.isEmpty)
                  const Text(
                    'Ketuk kartu gear untuk menambahkan ke perbandingan.',
                    style: VistaTextStyles.body,
                  )
                else
                  ...items.map(
                    (item) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Row(
                        children: [
                          Container(
                            width: 48,
                            height: 48,
                            decoration: BoxDecoration(
                              color: VistaColors.cardFill,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Center(
                              child: GearArtwork(type: item.artwork, size: 40),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.name,
                                  style: VistaTextStyles.cardTitle,
                                ),
                                Text(
                                  '${item.storeName} · ${item.distanceText} · ★ ${item.rating}',
                                  style: VistaTextStyles.caption,
                                ),
                              ],
                            ),
                          ),
                          Text(
                            '${item.priceShort}/24j',
                            style: VistaTextStyles.price.copyWith(fontSize: 13),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final results = _results;
    final largeText = MediaQuery.textScalerOf(context).scale(14) > 20;

    return Scaffold(
      backgroundColor: VistaColors.surface,
      body: SafeArea(
        bottom: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                VistaTopBar(
                  title: 'Pencarian',
                  trailing: TextButton(
                    key: const Key('search_cancel_button'),
                    onPressed: () => Navigator.of(context).pop(),
                    style: TextButton.styleFrom(
                      foregroundColor: VistaColors.inkPrimary,
                      minimumSize: const Size(56, 48),
                    ),
                    child: const Text(
                      'Batal',
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                // Minimalist search input
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 4, 20, 4),
                  child: Container(
                    decoration: BoxDecoration(
                      color: VistaColors.subtle,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.only(left: 14, right: 4),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            key: const Key('search_page_input'),
                            controller: _queryController,
                            focusNode: _searchFocus,
                            textInputAction: TextInputAction.search,
                            onChanged: (_) => setState(() {}),
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: VistaColors.inkPrimary,
                            ),
                            decoration: const InputDecoration(
                              hintText: 'Cari kamera, lensa, studio...',
                              filled: false,
                              border: InputBorder.none,
                              enabledBorder: InputBorder.none,
                              focusedBorder: InputBorder.none,
                              contentPadding:
                                  EdgeInsets.symmetric(vertical: 12),
                            ),
                          ),
                        ),
                        if (_queryController.text.isNotEmpty)
                          IconButton(
                            key: const Key('search_clear_button'),
                            tooltip: 'Hapus pencarian',
                            onPressed: () {
                              _queryController.clear();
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
                ),
                // Underline filter tabs
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: VistaUnderlineTabBar(
                    tabs: _tabs,
                    selectedIndex: _tabIndex,
                    onSelected: (index) => setState(() => _tabIndex = index),
                  ),
                ),
                const SizedBox(height: 6),
                // Result count + Bandingkan (N)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: SizedBox(
                    width: double.infinity,
                    child: Wrap(
                      alignment: WrapAlignment.spaceBetween,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 8,
                      children: [
                        Text(
                          '${results.length} hasil di ${widget.location}',
                          style: VistaTextStyles.caption,
                        ),
                        TextButton(
                          key: const Key('search_compare_button'),
                          onPressed: _openCompareSheet,
                          style: TextButton.styleFrom(
                            foregroundColor: VistaColors.accentTeal,
                            minimumSize: const Size(48, 48),
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                          ),
                          child: Text(
                            'Bandingkan (${_compareIds.length})',
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              fontFeatures: VistaTextStyles.tabular,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                // Results Grid
                Expanded(
                  child: results.isEmpty
                      ? Center(
                          child: Padding(
                            padding: const EdgeInsets.all(24),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.search_off_rounded,
                                  size: 34,
                                  color: VistaColors.inkSecondary,
                                ),
                                const SizedBox(height: 8),
                                const Text(
                                  'Tidak ada gear yang cocok',
                                  style: VistaTextStyles.sectionTitle,
                                ),
                                const SizedBox(height: 12),
                                ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    minimumSize: const Size(150, 48),
                                  ),
                                  onPressed: () {
                                    _queryController.clear();
                                    setState(() => _tabIndex = 0);
                                  },
                                  child: const Text('RESET PENCARIAN'),
                                ),
                              ],
                            ),
                          ),
                        )
                      : SingleChildScrollView(
                          padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                          child: _buildResultsGrid(results, largeText),
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: VistaBottomNavBar(
        currentIndex: 1,
        onSelected: (index) => Navigator.of(context).pop(index),
      ),
    );
  }

  Widget _buildResultsGrid(List<SearchResultItem> items, bool singleColumn) {
    if (singleColumn) {
      return Column(
        children: [
          for (var i = 0; i < items.length; i++) ...[
            if (i > 0) const SizedBox(height: 16),
            _MinimalSearchCard(
              item: items[i],
              inCompare: _compareIds.contains(items[i].id),
              onTap: () => _toggleCompare(items[i]),
            ),
          ],
        ],
      );
    }

    final rows = <Widget>[];
    for (var i = 0; i < items.length; i += 2) {
      final left = items[i];
      final right = i + 1 < items.length ? items[i + 1] : null;
      if (i > 0) rows.add(const SizedBox(height: 18));
      rows.add(
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: VistaReveal(
                delay: Duration(milliseconds: i * 35),
                child: _MinimalSearchCard(
                  item: left,
                  inCompare: _compareIds.contains(left.id),
                  onTap: () => _toggleCompare(left),
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: right == null
                  ? const SizedBox.shrink()
                  : VistaReveal(
                      delay: Duration(milliseconds: (i + 1) * 35),
                      child: _MinimalSearchCard(
                        item: right,
                        inCompare: _compareIds.contains(right.id),
                        onTap: () => _toggleCompare(right),
                      ),
                    ),
            ),
          ],
        ),
      );
    }
    return Column(children: rows);
  }
}

class _MinimalSearchCard extends StatelessWidget {
  const _MinimalSearchCard({
    required this.item,
    required this.inCompare,
    required this.onTap,
  });

  final SearchResultItem item;
  final bool inCompare;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return VistaPressable(
      pressedScale: 0.98,
      child: MergeSemantics(
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: onTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                width: double.infinity,
                height: 144,
                decoration: BoxDecoration(
                  color: VistaColors.cardFill,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: inCompare
                        ? VistaColors.accentTeal
                        : Colors.transparent,
                    width: 1.5,
                  ),
                ),
                child: Stack(
                  children: [
                    Center(
                      child: GearArtwork(type: item.artwork, size: 102),
                    ),
                    Positioned(
                      top: 10,
                      left: 10,
                      child: VistaStatusBadge(
                        label: item.badgeLabel,
                        backgroundColor: item.badgeIsTealTint
                            ? VistaColors.accentTealTint
                            : VistaColors.surface,
                        textColor: item.badgeIsTealTint
                            ? VistaColors.accentTealDeep
                            : VistaColors.inkSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Text(
                item.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w800,
                  color: VistaColors.inkPrimary,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                '${item.storeName} · ${item.distanceText}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: VistaTextStyles.caption,
              ),
              const SizedBox(height: 6),
              Text(
                item.priceShort,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: VistaTextStyles.price.copyWith(fontSize: 14.5),
              ),
              const Text(
                '/ 24 jam',
                style: TextStyle(
                  fontSize: 11,
                  color: VistaColors.inkSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
