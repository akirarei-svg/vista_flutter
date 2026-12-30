import 'package:flutter/material.dart';
import '../services/vista_api_service.dart';
import '../theme/vista_theme.dart';
import '../widgets/gear_artwork.dart';
import '../widgets/vista_chrome.dart';
import '../widgets/vista_motion.dart';
import 'extend_rental_page.dart';
import 'qr_pass_page.dart';
import 'renter_account_pages.dart';

enum RentalStatusTab { aktif, menunggu, selesai }

class RentalOrderItem {
  const RentalOrderItem({
    required this.id,
    required this.orderCode,
    required this.gearName,
    required this.kitSummary,
    required this.storeName,
    required this.city,
    required this.scheduleLabel,
    required this.scheduleFull,
    required this.depositLabel,
    required this.statusBadge,
    required this.statusBg,
    required this.statusInk,
    required this.progress,
    required this.progressColor,
    required this.primaryAction,
    required this.primaryIsTeal,
    required this.secondaryAction,
    required this.tab,
    required this.dailyRate,
    required this.artwork,
  });

  final String id;
  final String orderCode;
  final String gearName;
  final String kitSummary;
  final String storeName;
  final String city;
  final String scheduleLabel;
  final String scheduleFull;
  final String depositLabel;
  final String statusBadge;
  final Color statusBg;
  final Color statusInk;
  final double progress;
  final Color progressColor;
  final String primaryAction;
  final bool primaryIsTeal;
  final String secondaryAction;
  final RentalStatusTab tab;
  final int dailyRate;
  final GearArtworkType artwork;
}

class RentalsView extends StatefulWidget {
  const RentalsView({super.key, this.reloadSignal = 0});

  final int reloadSignal;

  @override
  State<RentalsView> createState() => _RentalsViewState();
}

class _RentalsViewState extends State<RentalsView> {
  static const List<RentalOrderItem> _orders = <RentalOrderItem>[
    RentalOrderItem(
      id: 'vst-2409',
      orderCode: '#VST-2409',
      gearName: 'Sony Alpha 7R V',
      kitSummary: 'Sony A7R V + FE 24-70mm',
      storeName: 'KinoLens Studio',
      city: 'Yogyakarta',
      scheduleLabel: 'Kembali 14 Des 10.00',
      scheduleFull: '26 Des 10.00 – 27 Des 10.00',
      depositLabel: 'Rp 2.000.000 (Escrow)',
      statusBadge: 'Tersedia',
      statusBg: VistaColors.accentTealTint,
      statusInk: VistaColors.accentTealDeep,
      progress: 0.65,
      progressColor: VistaColors.accentTeal,
      primaryAction: 'PASS QR',
      primaryIsTeal: false,
      secondaryAction: 'Perpanjang',
      tab: RentalStatusTab.aktif,
      dailyRate: 450000,
      artwork: GearArtworkType.mirrorlessCamera,
    ),
    RentalOrderItem(
      id: 'vst-2402',
      orderCode: '#VST-2402',
      gearName: 'FE 24-105mm F4',
      kitSummary: 'Sony FE 24-105mm F4 G OSS',
      storeName: 'KinoLens Studio',
      city: 'Yogyakarta',
      scheduleLabel: 'Jatuh tempo hari ini 18.00',
      scheduleFull: '25 Des 18.00 – 26 Des 18.00',
      depositLabel: 'Rp 1.000.000 (Escrow)',
      statusBadge: 'Kembali Hari Ini',
      statusBg: VistaColors.warningBg,
      statusInk: VistaColors.warningInk,
      progress: 0.88,
      progressColor: VistaColors.dark,
      primaryAction: 'KEMBALIKAN',
      primaryIsTeal: false,
      secondaryAction: 'Perpanjang',
      tab: RentalStatusTab.aktif,
      dailyRate: 220000,
      artwork: GearArtworkType.zoomLens,
    ),
    RentalOrderItem(
      id: 'vst-2388',
      orderCode: '#VST-2388',
      gearName: 'GN60 Flash LED',
      kitSummary: 'GN60 External Flash + Diffuser',
      storeName: 'FrameHouse',
      city: 'Yogyakarta',
      scheduleLabel: 'Selesai 4 Des · Deposit kembali',
      scheduleFull: '3 Des 10.00 – 4 Des 10.00',
      depositLabel: 'Rp 500.000 (Dikembalikan)',
      statusBadge: 'Mirrorless',
      statusBg: VistaColors.subtle,
      statusInk: VistaColors.inkSecondary,
      progress: 1.0,
      progressColor: VistaColors.accentTeal,
      primaryAction: 'TULIS ULASAN',
      primaryIsTeal: true,
      secondaryAction: 'Detail',
      tab: RentalStatusTab.selesai,
      dailyRate: 140000,
      artwork: GearArtworkType.flashUnit,
    ),
  ];

  int _tabIndex = 0;
  final VistaApiService _api = VistaApiService();
  List<RentalOrderItem> _ordersList = _orders;
  bool _syncedWithBackend = false;

  @override
  void initState() {
    super.initState();
    _loadRemoteRentals();
  }

  @override
  void didUpdateWidget(covariant RentalsView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.reloadSignal != widget.reloadSignal) {
      _loadRemoteRentals();
    }
  }

  Future<void> _loadRemoteRentals() async {
    try {
      final remote = await _api.fetchRentals();
      if (!mounted || remote.isEmpty) return;
      setState(() {
        _syncedWithBackend = true;
        _ordersList = remote.map(_mapRemoteToOrder).toList();
      });
    } catch (_) {
      // Keep local fallback when Laravel backend is not running.
    }
  }

  RentalOrderItem _mapRemoteToOrder(VistaRemoteRental r) {
    final isDone = r.status == 'COMPLETED';
    final isWarn = r.status == 'LATE' || r.status == 'DISPUTED';
    final artwork = r.category.toLowerCase().contains('lensa')
        ? GearArtworkType.zoomLens
        : r.category.toLowerCase().contains('audio') ||
                r.category.toLowerCase().contains('stabilizer')
            ? GearArtworkType.wirelessMic
            : GearArtworkType.mirrorlessCamera;

    return RentalOrderItem(
      id: r.id,
      orderCode: r.bookingCode,
      gearName: r.itemName,
      kitSummary: r.itemName,
      storeName: r.storeName,
      city: r.city,
      scheduleLabel: isDone
          ? 'Selesai · Deposit kembali'
          : isWarn
              ? (r.rootCause ?? 'Perlu tindak lanjut')
              : '${r.durationLabel} · ${r.startedAgo}',
      scheduleFull: '${r.durationLabel} (${r.startedAgo})',
      depositLabel: 'Rp ${r.depositAmount} (Escrow)',
      statusBadge: isDone
          ? 'Selesai'
          : r.status == 'LATE'
              ? 'Terlambat'
              : r.status == 'DISPUTED'
                  ? 'Sengketa'
                  : 'Berjalan',
      statusBg: isDone
          ? VistaColors.subtle
          : isWarn
              ? VistaColors.warningBg
              : VistaColors.accentTealTint,
      statusInk: isDone
          ? VistaColors.inkSecondary
          : isWarn
              ? VistaColors.warningInk
              : VistaColors.accentTealDeep,
      progress: isDone ? 1.0 : (isWarn ? 0.92 : 0.65),
      progressColor: isWarn ? VistaColors.dark : VistaColors.accentTeal,
      primaryAction: isDone
          ? 'TULIS ULASAN'
          : (isWarn ? 'KEMBALIKAN' : 'PASS QR'),
      primaryIsTeal: isDone,
      secondaryAction: isDone ? 'Detail' : 'Perpanjang',
      tab: isDone ? RentalStatusTab.selesai : RentalStatusTab.aktif,
      dailyRate: r.grossAmount,
      artwork: artwork,
    );
  }

  Future<void> _handleReturn(RentalOrderItem item) async {
    try {
      await _api.markReturned(item.id);
      await _loadRemoteRentals();
      if (mounted) {
        _showToast('${item.orderCode} dikonfirmasi kembali & sync MySQL.');
      }
    } catch (_) {
      _openQrPass(item);
    }
  }

  List<RentalOrderItem> get _visibleOrders {
    if (_tabIndex == 0) {
      return _ordersList;
    }
    if (_tabIndex == 1) {
      return const [];
    }
    return _ordersList.where((o) => o.tab == RentalStatusTab.selesai).toList();
  }

  void _openQrPass(RentalOrderItem item) {
    Navigator.of(context).push(
      VistaPageRoute<void>(
        builder: (_) => QrPassPage(order: item),
      ),
    );
  }

  void _openExtend(RentalOrderItem item) {
    Navigator.of(context).push(
      VistaPageRoute<void>(
        builder: (_) => ExtendRentalPage(order: item),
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
    final orders = _visibleOrders;
    final activeCount =
        _ordersList.where((o) => o.tab == RentalStatusTab.aktif).length;

    return RefreshIndicator(
      onRefresh: _loadRemoteRentals,
      color: VistaColors.accentTeal,
      child: SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 28),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header: Sewaan Saya. | 2 Aktif pill
              Row(
                children: [
                  Expanded(
                    child: Semantics(
                      header: true,
                      child: const Text(
                        'Sewaan Saya.',
                        style: VistaTextStyles.displayTitle,
                      ),
                    ),
                  ),
                  VistaStatusBadge(
                    label: _syncedWithBackend
                        ? '$activeCount Aktif · MySQL'
                        : '$activeCount Aktif',
                  ),
                ],
              ),
              const SizedBox(height: 8),
              VistaUnderlineTabBar(
                tabs: const ['Aktif', 'Menunggu', 'Selesai'],
                selectedIndex: _tabIndex,
                onSelected: (index) => setState(() => _tabIndex = index),
              ),
              const SizedBox(height: 16),
              if (orders.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 36),
                  child: Center(
                    child: Column(
                      children: [
                        SizedBox(
                          width: 148,
                          height: 120,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              const Positioned(
                                right: 8,
                                top: 6,
                                child: VistaDotGrid(
                                  width: 60,
                                  height: 60,
                                  step: 14,
                                ),
                              ),
                              Container(
                                width: 88,
                                height: 88,
                                decoration: const BoxDecoration(
                                  color: VistaColors.cardFill,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.shopping_bag_outlined,
                                  size: 34,
                                  color: VistaColors.inkPrimary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'Belum ada sewaan menunggu.',
                          textAlign: TextAlign.center,
                          style: VistaTextStyles.sectionTitle,
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          'Pesanan baru akan muncul di sini sambil menunggu konfirmasi studio.',
                          textAlign: TextAlign.center,
                          style: VistaTextStyles.body,
                        ),
                      ],
                    ),
                  ),
                )
              else
                Column(
                  children: [
                    for (var i = 0; i < orders.length; i++) ...[
                      if (i > 0)
                        const Divider(
                          height: 32,
                          color: VistaColors.borderHairline,
                        ),
                      VistaReveal(
                        delay: Duration(milliseconds: i * 45),
                        child: _RentalOrderSection(
                          order: orders[i],
                          onPrimaryTap: () {
                            if (orders[i].primaryAction == 'PASS QR') {
                              _openQrPass(orders[i]);
                            } else if (orders[i].primaryAction == 'KEMBALIKAN') {
                              _handleReturn(orders[i]);
                            } else {
                              Navigator.of(context).push(
                                VistaPageRoute<void>(
                                  builder: (_) => const WishlistReviewPage(),
                                ),
                              );
                            }
                          },
                          onSecondaryTap: () {
                            if (orders[i].secondaryAction == 'Perpanjang') {
                              _openExtend(orders[i]);
                            } else {
                              _openQrPass(orders[i]);
                            }
                          },
                        ),
                      ),
                    ],
                  ],
                ),
            ],
          ),
        ),
      ),
      ),
    );
  }
}

class _RentalOrderSection extends StatelessWidget {
  const _RentalOrderSection({
    required this.order,
    required this.onPrimaryTap,
    required this.onSecondaryTap,
  });

  final RentalOrderItem order;
  final VoidCallback onPrimaryTap;
  final VoidCallback onSecondaryTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: VistaColors.cardFill,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: GearArtwork(type: order.artwork, size: 52),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          order.gearName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: VistaTextStyles.cardTitle,
                        ),
                      ),
                      const SizedBox(width: 8),
                      VistaStatusBadge(
                        label: order.statusBadge,
                        backgroundColor: order.statusBg,
                        textColor: order.statusInk,
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${order.orderCode} · ${order.storeName}',
                    style: VistaTextStyles.caption,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    order.scheduleLabel,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: order.tab == RentalStatusTab.aktif &&
                              order.progress < 0.8
                          ? VistaColors.accentTeal
                          : VistaColors.inkPrimary,
                      fontFeatures: VistaTextStyles.tabular,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: SizedBox(
            height: 3.5,
            child: LinearProgressIndicator(
              value: order.progress,
              backgroundColor: VistaColors.borderHairline,
              valueColor: AlwaysStoppedAnimation<Color>(order.progressColor),
            ),
          ),
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              flex: 12,
              child: VistaPressable(
                child: ElevatedButton(
                  key: Key('rental_primary_${order.id}'),
                  style: VistaTheme.compactElevated(
                    backgroundColor: order.primaryIsTeal
                        ? VistaColors.accentTeal
                        : VistaColors.dark,
                    foregroundColor: VistaColors.inkOnDark,
                    minWidth: 0,
                    height: 40,
                  ),
                  onPressed: onPrimaryTap,
                  child: Text(order.primaryAction),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              flex: 7,
              child: VistaPressable(
                child: OutlinedButton(
                  key: Key('rental_secondary_${order.id}'),
                  style: VistaTheme.compactOutlined(
                    minWidth: 0,
                    height: 40,
                  ),
                  onPressed: onSecondaryTap,
                  child: Text(order.secondaryAction),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
