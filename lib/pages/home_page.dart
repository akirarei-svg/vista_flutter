import 'package:flutter/material.dart';
import '../data/mock_catalog.dart';
import '../data/vista_app_state.dart';
import '../services/vista_api_service.dart';
import '../theme/vista_theme.dart';
import '../widgets/gear_artwork.dart';
import '../widgets/role_segmented_control.dart';
import '../widgets/vista_chrome.dart';
import '../widgets/vista_logo.dart';
import '../widgets/vista_motion.dart';
import 'booking_flow_pages.dart';
import 'explore_view.dart';
import 'login_page.dart';
import 'product_detail_page.dart';
import 'profile_view.dart';
import 'rentals_view.dart';
import 'renter_account_pages.dart';
import 'search_page.dart';
import 'store_profile_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({
    super.key,
    this.userName = 'Raka Adriansyah',
    this.userEmail = 'raka@vista.id',
    this.role = AccountRole.penyewa,
  });

  static const String routeName = '/home';

  final String userName;
  final String userEmail;
  final AccountRole role;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  static const List<GearCategory> _homeTabs = <GearCategory>[
    GearCategory.semua,
    GearCategory.kamera,
    GearCategory.lensa,
    GearCategory.lighting,
    GearCategory.audio,
  ];

  int _categoryIndex = 0;
  String _selectedLocation = VistaMockCatalog.locations.first;
  int _navIndex = 0;
  final int _rentalsReloadTick = 0;
  final VistaApiService _api = VistaApiService();
  final VistaAppState _appState = VistaAppState.instance;
  List<RentalStore> _liveStores = VistaMockCatalog.stores;

  late UserProfileData _profile;

  @override
  void initState() {
    super.initState();
    _profile = UserProfileData(
      name: widget.userName,
      email: widget.userEmail,
      phone: '+62 812 3456 7890',
      city: _selectedLocation,
    );
    _appState.addListener(_onAppStateChanged);
    _loadStores();
  }

  @override
  void dispose() {
    _appState.removeListener(_onAppStateChanged);
    super.dispose();
  }

  void _onAppStateChanged() {
    if (mounted) setState(() {});
  }

  Future<void> _loadStores() async {
    try {
      final fetched = await _api.fetchVerifiedStores();
      if (mounted && fetched.isNotEmpty) {
        setState(() => _liveStores = fetched);
      }
    } catch (_) {
      // Fallback gracefully to bundled catalog when Laravel server is offline.
    }
  }

  List<GearItem> get _filteredGears {
    final category = _homeTabs[_categoryIndex];
    return VistaMockCatalog.gears.where((item) {
      return category == GearCategory.semua || item.category == category;
    }).toList();
  }

  void _pickLocation() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: VistaColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Pilih Area Sewa',
                  style: VistaTextStyles.sectionTitle,
                ),
                const SizedBox(height: 12),
                ...VistaMockCatalog.locations.map((city) {
                  final active = city == _selectedLocation;
                  return ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    title: Text(
                      city,
                      style: TextStyle(
                        fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                        color: active
                            ? VistaColors.accentTeal
                            : VistaColors.inkPrimary,
                      ),
                    ),
                    trailing: active
                        ? const Icon(
                            Icons.check_circle,
                            color: VistaColors.accentTeal,
                          )
                        : null,
                    onTap: () {
                      setState(() {
                        _selectedLocation = city;
                        _profile = UserProfileData(
                          name: _profile.name,
                          email: _profile.email,
                          phone: _profile.phone,
                          city: city,
                        );
                      });
                      Navigator.of(sheetContext).pop();
                    },
                  );
                }),
              ],
            ),
          ),
        );
      },
    );
  }

  void _quickAddGear(GearItem item) {
    _appState.addToCart(item);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${item.name} ditambahkan ke Tas sewa.'),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
        action: SnackBarAction(
          label: 'LIHAT TAS',
          textColor: VistaColors.accentTealBright,
          onPressed: _openCartPage,
        ),
      ),
    );
  }

  void _openCartPage() {
    Navigator.of(context).push(
      VistaPageRoute<void>(
        builder: (_) => const CartPage(),
      ),
    );
  }

  void _openNotificationsPage() {
    Navigator.of(context).push(
      VistaPageRoute<void>(
        builder: (_) => const NotificationsPage(),
      ),
    );
  }

  void _openProductDetail(GearItem item) {
    Navigator.of(context).push(
      VistaPageRoute<void>(
        builder: (_) => ProductDetailPage(gear: item),
      ),
    );
  }

  void _openStoreProfile(RentalStore store) {
    Navigator.of(context).push(
      VistaPageRoute<void>(
        builder: (_) => StoreProfilePage(
          storeName: store.name,
          city: _selectedLocation,
        ),
      ),
    );
  }

  Future<void> _openSearchPage() async {
    final targetTab = await Navigator.of(context).push<int>(
      VistaPageRoute<int>(
        builder: (_) => SearchPage(location: _selectedLocation),
      ),
    );
    if (targetTab != null && mounted) {
      setState(() => _navIndex = targetTab);
    }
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
    final p = context.vistaPalette;
    return Scaffold(
      backgroundColor: p.canvas,
      body: SafeArea(
        bottom: false,
        child: FocusTraversalGroup(
          child: IndexedStack(
            index: _navIndex,
            children: [
              _buildBerandaBody(),
              ExploreView(location: _selectedLocation),
              RentalsView(reloadSignal: _rentalsReloadTick),
              ProfileView(
                profile: _profile,
                onProfileUpdated: (updated) {
                  setState(() {
                    _profile = updated;
                    if (updated.city.isNotEmpty) {
                      _selectedLocation = updated.city;
                    }
                  });
                  _showToast('Perubahan profil disimpan.');
                },
                onOpenRentals: () => setState(() => _navIndex = 2),
                onLogout: () {
                  Navigator.of(context).pushReplacement(
                    VistaPageRoute<void>(
                      builder: (_) => const LoginPage(),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: VistaBottomNavBar(
        currentIndex: _navIndex,
        onSelected: (index) => setState(() => _navIndex = index),
      ),
    );
  }

  Widget _buildBerandaBody() {
    final gears = _filteredGears;
    final largeText = MediaQuery.textScalerOf(context).scale(14) > 20;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        VistaSpace.lg,
        VistaSpace.sm,
        VistaSpace.lg,
        VistaSpace.xl,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top bar: Circular VISTA logo | Yogyakarta v | Notifikasi | Tas (2)
              Row(
                children: [
                  const VistaBrandHeader(logoSize: 24, fontSize: 14),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Align(
                      alignment: Alignment.center,
                      child: InkWell(
                        key: const Key('home_location_button'),
                        borderRadius: BorderRadius.circular(10),
                        onTap: _pickLocation,
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(minHeight: 48),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Flexible(
                                  child: Text(
                                    _selectedLocation,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w600,
                                      color: VistaColors.inkSecondary,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 1),
                                const Icon(
                                  Icons.arrow_drop_down_rounded,
                                  size: 17,
                                  color: VistaColors.inkSecondary,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 2),
                  Builder(
                    builder: (_) {
                      final unread = _appState.notifications
                          .where((n) => n.unread)
                          .length;
                      return Semantics(
                        button: true,
                        label: unread > 0
                            ? 'Notifikasi, $unread belum dibaca'
                            : 'Notifikasi',
                        child: InkWell(
                          key: const Key('home_notifications_button'),
                          customBorder: const CircleBorder(),
                          onTap: _openNotificationsPage,
                          child: SizedBox(
                            width: 48,
                            height: 48,
                            child: Center(
                              child: Stack(
                                clipBehavior: Clip.none,
                                children: [
                                  Container(
                                    width: 34,
                                    height: 34,
                                    decoration: const BoxDecoration(
                                      color: VistaColors.subtle,
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(
                                      Icons.notifications_none_rounded,
                                      size: 18,
                                      color: VistaColors.inkPrimary,
                                    ),
                                  ),
                                  if (unread > 0)
                                    Positioned(
                                      right: 7,
                                      top: 7,
                                      child: Container(
                                        width: 7,
                                        height: 7,
                                        decoration: BoxDecoration(
                                          color: context
                                              .vistaPalette.accentPrimary,
                                          shape: BoxShape.circle,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(width: 2),
                  Semantics(
                    button: true,
                    label: 'Tas sewa, ${_appState.cartItemCount} item',
                    child: InkWell(
                      key: const Key('home_cart_button'),
                      customBorder: const StadiumBorder(),
                      onTap: _openCartPage,
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(minHeight: 48),
                        child: Center(
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 7,
                            ),
                            decoration: const ShapeDecoration(
                              color: VistaColors.subtle,
                              shape: StadiumBorder(),
                            ),
                            child: Text(
                              'Tas (${_appState.cartItemCount})',
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: VistaColors.inkPrimary,
                                fontFeatures: VistaTextStyles.tabular,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              // Minimalist flat search bar (tapping opens SearchPage)
              Semantics(
                button: true,
                label: 'Cari kamera, lensa E-Mount, studio',
                child: Material(
                  color: VistaColors.subtle,
                  borderRadius: BorderRadius.circular(12),
                  child: InkWell(
                    key: const Key('home_search_field'),
                    borderRadius: BorderRadius.circular(12),
                    onTap: _openSearchPage,
                    child: const Padding(
                      padding: EdgeInsets.fromLTRB(14, 2, 4, 2),
                      child: Row(
                        children: [
                          Expanded(
                            child: Padding(
                              padding: EdgeInsets.symmetric(vertical: 12),
                              child: Text(
                                'Cari kamera, lensa E-Mount, studio...',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 13.5,
                                  color: VistaColors.inkMuted,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(
                            width: 48,
                            height: 48,
                            child: Icon(
                              Icons.search_rounded,
                              color: VistaColors.inkPrimary,
                              size: 21,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              // Editorial Hero Promo Banner ("Gear siap pakai lintas studio." + "24 Jam ->")
              _EditorialHeroBanner(
                onTap: () => setState(() => _navIndex = 1),
              ),
              const SizedBox(height: 10),
              // Underline Category Tabs
              VistaUnderlineTabBar(
                tabs: _homeTabs.map((e) => e.label).toList(),
                selectedIndex: _categoryIndex,
                onSelected: (index) => setState(() => _categoryIndex = index),
              ),
              const SizedBox(height: 14),
              // Section: Gear Populer | Lihat semua
              SizedBox(
                width: double.infinity,
                child: Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 8,
                  children: [
                    Semantics(
                      header: true,
                      child: const Text(
                        'Gear Populer',
                        style: VistaTextStyles.sectionTitle,
                      ),
                    ),
                    TextButton(
                      onPressed: _openSearchPage,
                      style: TextButton.styleFrom(
                        foregroundColor: VistaColors.accentTeal,
                        minimumSize: const Size(48, 48),
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                      ),
                      child: const Text(
                        'Lihat semua',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 6),
              _MinimalGearGrid(
                items: gears,
                singleColumn: largeText,
                onTapCard: _openProductDetail,
                onTapAdd: _quickAddGear,
              ),
              const SizedBox(height: 18),
              const Divider(height: 1, color: VistaColors.borderHairline),
              const SizedBox(height: 16),
              // Section: Studio Terverifikasi
              Semantics(
                header: true,
                child: const Text(
                  'Studio Terverifikasi',
                  style: VistaTextStyles.sectionTitle,
                ),
              ),
              const SizedBox(height: 12),
              _MinimalVerifiedStoreRow(
                store: _liveStores.first,
                city: _selectedLocation,
                onTap: () => _openStoreProfile(_liveStores.first),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EditorialHeroBanner extends StatelessWidget {
  const _EditorialHeroBanner({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return VistaPressable(
      pressedScale: 0.985,
      child: Material(
        color: VistaColors.cardFill,
        borderRadius: BorderRadius.circular(18),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              minWidth: double.infinity,
              minHeight: 148,
            ),
            child: Stack(
              children: [
                // Subtle Swiss dot grid on right half
                const Positioned(
                  right: 72,
                  top: 14,
                  child: VistaDotGrid(
                    width: 96,
                    height: 96,
                    step: 14,
                    dotColor: Color(0x558A9199),
                  ),
                ),
                // Protruding dark obsidian circle with "24 Jam ->"
                Positioned(
                  right: -34,
                  top: 12,
                  child: ExcludeSemantics(
                    child: Container(
                      width: 156,
                      height: 156,
                      decoration: const BoxDecoration(
                        color: VistaColors.dark,
                        shape: BoxShape.circle,
                      ),
                      alignment: Alignment.centerLeft,
                      padding: const EdgeInsets.only(left: 30, bottom: 20),
                      child: const Text(
                        '24 Jam →',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                          color: VistaColors.inkOnDark,
                          fontFeatures: VistaTextStyles.tabular,
                        ),
                      ),
                    ),
                  ),
                ),
                // Left content column
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    VistaSpace.base,
                    VistaSpace.base,
                    128,
                    VistaSpace.base,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      VistaStatusBadge(label: 'Tersedia'),
                      SizedBox(height: VistaSpace.md),
                      Text(
                        'Gear siap pakai\nlintas studio.',
                        style: VistaTextStyles.pageTitle,
                      ),
                      SizedBox(height: VistaSpace.sm),
                      Text(
                        'KYC 1x · Anti bentrok · QR',
                        style: VistaTextStyles.caption,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MinimalGearGrid extends StatelessWidget {
  const _MinimalGearGrid({
    required this.items,
    required this.singleColumn,
    required this.onTapCard,
    required this.onTapAdd,
  });

  final List<GearItem> items;
  final bool singleColumn;
  final ValueChanged<GearItem> onTapCard;
  final ValueChanged<GearItem> onTapAdd;

  @override
  Widget build(BuildContext context) {
    final visible = items.take(2).toList();
    if (visible.isEmpty) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 20),
        child: Text('Belum ada gear pada kategori ini.', style: VistaTextStyles.body),
      );
    }

    if (singleColumn) {
      return Column(
        children: [
          for (var i = 0; i < visible.length; i++) ...[
            if (i > 0) const SizedBox(height: 16),
            _MinimalGearTile(
              item: visible[i],
              onTap: () => onTapCard(visible[i]),
              onAdd: () => onTapAdd(visible[i]),
            ),
          ],
        ],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: _MinimalGearTile(
            item: visible[0],
            onTap: () => onTapCard(visible[0]),
            onAdd: () => onTapAdd(visible[0]),
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: visible.length > 1
              ? _MinimalGearTile(
                  item: visible[1],
                  onTap: () => onTapCard(visible[1]),
                  onAdd: () => onTapAdd(visible[1]),
                )
              : const SizedBox.shrink(),
        ),
      ],
    );
  }
}

class _MinimalGearTile extends StatelessWidget {
  const _MinimalGearTile({
    required this.item,
    required this.onTap,
    required this.onAdd,
  });

  final GearItem item;
  final VoidCallback onTap;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    final shortStore = item.storeName.split(' ').first;

    return VistaPressable(
      pressedScale: 0.98,
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Soft subtle stage pedestal + top-left Tersedia badge
            Container(
              width: double.infinity,
              height: 136,
              decoration: BoxDecoration(
                color: context.vistaPalette.subtle,
                borderRadius: BorderRadius.circular(VistaRadius.md),
              ),
              child: Stack(
                children: [
                  Center(
                    child: GearArtwork(type: item.artwork, size: 96),
                  ),
                  const Positioned(
                    top: 10,
                    left: 10,
                    child: VistaStatusBadge(label: 'Tersedia'),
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
              '$shortStore · ${item.mountTag}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: VistaTextStyles.caption,
            ),
            const SizedBox(height: 10),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.priceShort,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: VistaTextStyles.price.copyWith(
                          color: context.vistaPalette.accentPrimary,
                        ),
                      ),
                      const Text(
                        '/ 24 jam',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 11,
                          color: VistaColors.inkSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 6),
                Semantics(
                  button: true,
                  label: 'Tambah ${item.name} ke tas sewa',
                  child: InkWell(
                    key: Key('add_${item.id}'),
                    borderRadius: BorderRadius.circular(10),
                    onTap: onAdd,
                    child: SizedBox(
                      width: 48,
                      height: 48,
                      child: Align(
                        alignment: Alignment.bottomRight,
                        child: Container(
                          width: VistaSpace.xl,
                          height: VistaSpace.xl,
                          decoration: BoxDecoration(
                            color: VistaColors.dark,
                            borderRadius: BorderRadius.circular(VistaRadius.sm),
                          ),
                          child: const Icon(
                            Icons.add_rounded,
                            color: VistaColors.inkOnDark,
                            size: 18,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _MinimalVerifiedStoreRow extends StatelessWidget {
  const _MinimalVerifiedStoreRow({
    required this.store,
    required this.city,
    required this.onTap,
  });

  final RentalStore store;
  final String city;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        StoreThumbnailArtwork(type: store.artwork, size: 58),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                store.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: VistaTextStyles.cardTitle,
              ),
              const SizedBox(height: 2),
              Text(
                '$city · ${store.distanceLabel} · ${store.unitCount} unit',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: VistaTextStyles.caption,
              ),
              const SizedBox(height: 6),
              VistaStatusBadge(
                label: 'Studio Terverifikasi',
                backgroundColor: context.vistaPalette.accentTertiary,
                textColor: context.vistaPalette.inkOnDark,
              ),
            ],
          ),
        ),
        const SizedBox(width: 10),
        OutlinedButton(
          onPressed: onTap,
          style: VistaTheme.compactOutlined(
            minWidth: 68,
            height: 36,
            padding: const EdgeInsets.symmetric(horizontal: 14),
          ),
          child: const Text('LIHAT'),
        ),
      ],
    );
  }
}
