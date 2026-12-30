import 'package:flutter/material.dart';
import '../data/vista_app_state.dart';
import '../theme/vista_theme.dart';
import '../widgets/gear_artwork.dart';
import '../widgets/vista_chrome.dart';
import '../widgets/vista_motion.dart';
import '../widgets/vista_palette_picker.dart';
import 'login_page.dart';
import 'owner_subpages.dart';

/// Portal Pemilik Toko (Screens 30-35, 39, 40)
class OwnerShellPage extends StatefulWidget {
  const OwnerShellPage({
    super.key,
    this.ownerName = 'Dimas Pratama',
    this.ownerEmail = VistaAppState.ownerDemoEmail,
  });

  static const String routeName = '/owner';

  final String ownerName;
  final String ownerEmail;

  @override
  State<OwnerShellPage> createState() => _OwnerShellPageState();
}

class _OwnerShellPageState extends State<OwnerShellPage> {
  final VistaAppState _state = VistaAppState.instance;

  int _navIndex = 0;
  int _equipmentTab = 0;
  int _ordersTab = 0;
  int _conditionIndex = 0;

  late final TextEditingController _studioNameCtrl;
  late final TextEditingController _studioAddressCtrl;
  late final TextEditingController _studioHoursCtrl;
  late final TextEditingController _studioWaCtrl;
  final TextEditingController _inspectionNoteCtrl = TextEditingController(
    text:
        'Elemen depan bersih, lens hood & tutup lengkap, kontak mount normal. Foto kondisi diunggah privat.',
  );

  @override
  void initState() {
    super.initState();
    _studioNameCtrl = TextEditingController(text: _state.studioName);
    _studioAddressCtrl = TextEditingController(text: _state.studioAddress);
    _studioHoursCtrl = TextEditingController(text: _state.studioHours);
    _studioWaCtrl = TextEditingController(text: _state.studioWhatsapp);
    _state.addListener(_onStateChanged);
  }

  @override
  void dispose() {
    _state.removeListener(_onStateChanged);
    _studioNameCtrl.dispose();
    _studioAddressCtrl.dispose();
    _studioHoursCtrl.dispose();
    _studioWaCtrl.dispose();
    _inspectionNoteCtrl.dispose();
    super.dispose();
  }

  void _onStateChanged() {
    if (mounted) setState(() {});
  }

  void _openCounterQr({
    int initialTab = 0,
    String orderCode = '#VST-2409',
    String orderId = 'ord-2409',
    String renterName = 'Raka Pratama',
  }) {
    Navigator.of(context).push(
      VistaPageRoute<void>(
        builder: (_) => OwnerCounterQrPage(
          initialTab: initialTab,
          orderCode: orderCode,
          orderId: orderId,
          renterName: renterName,
        ),
      ),
    );
  }

  void _openFinance() {
    Navigator.of(context).push(
      VistaPageRoute<void>(
        builder: (_) => const OwnerFinancePage(),
      ),
    );
  }

  void _openTransactions() {
    Navigator.of(context).push(
      VistaPageRoute<void>(
        builder: (_) => const OwnerTransactionsPage(),
      ),
    );
  }

  void _openAddEquipment({StudioEquipmentUnit? existing}) {
    Navigator.of(context).push(
      VistaPageRoute<void>(
        builder: (_) => OwnerAddEquipmentPage(existing: existing),
      ),
    );
  }

  void _showQrLabelSheet(StudioEquipmentUnit unit) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: VistaColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetCtx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Label QR · ${unit.name}',
                  style: VistaTextStyles.sectionTitle,
                ),
                const SizedBox(height: 14),
                Container(
                  width: 152,
                  height: 152,
                  decoration: BoxDecoration(
                    color: VistaColors.cardFill,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: VistaColors.borderHairline),
                  ),
                  child: const Center(
                    child: Icon(
                      Icons.qr_code_2_rounded,
                      size: 104,
                      color: VistaColors.dark,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  '${unit.serialPrefix}-0001 s/d 000${unit.totalUnits}',
                  style: const TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w800,
                    color: VistaColors.accentTeal,
                    fontFeatures: VistaTextStyles.tabular,
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.of(sheetCtx).pop();
                      _showToast(
                        '${unit.totalUnits} label QR ${unit.serialPrefix} siap cetak.',
                      );
                    },
                    child: const Text('CETAK LABEL QR'),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showToast(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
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
              _buildDashboardTab(),
              _buildEquipmentTab(),
              _buildOrdersTab(),
              _buildStudioProfileTab(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: VistaBottomNavBar(
        currentIndex: _navIndex,
        items: VistaBottomNavBar.ownerItems,
        onSelected: (index) => setState(() => _navIndex = index),
      ),
    );
  }

  // 30 / Owner Dashboard (Ringkasan)
  Widget _buildDashboardTab() {
    final p = context.vistaPalette;
    final queue = _state.ownerOrders
        .where((o) =>
            o.status == 'waiting' ||
            o.status == 'active' ||
            o.status == 'return')
        .take(2)
        .toList();

    const chartData = <({String day, double height, bool active, bool peak})>[
      (day: 'Sen', height: 38, active: false, peak: false),
      (day: 'Sel', height: 52, active: false, peak: false),
      (day: 'Rab', height: 44, active: false, peak: false),
      (day: 'Kam', height: 70, active: true, peak: false),
      (day: 'Jum', height: 82, active: true, peak: false),
      (day: 'Sab', height: 94, active: true, peak: true),
      (day: 'Min', height: 74, active: true, peak: false),
    ];

    return SingleChildScrollView(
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
              // Header: Studio Name + Verified + compact SCAN QR
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Semantics(
                          header: true,
                          child: Text(
                            _state.studioName,
                            style: VistaTextStyles.pageTitle,
                          ),
                        ),
                        const SizedBox(height: VistaSpace.xs),
                        VistaStatusBadge(
                          label: 'Studio Terverifikasi',
                          backgroundColor: p.accentTertiary,
                          textColor: p.inkOnDark,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: VistaSpace.md),
                  ElevatedButton(
                    key: const Key('owner_scan_qr_button'),
                    onPressed: () => _openCounterQr(),
                    style: VistaTheme.compactElevated(
                      minWidth: 88,
                      height: 36,
                      padding: const EdgeInsets.symmetric(
                        horizontal: VistaSpace.base,
                      ),
                    ),
                    child: const Text('SCAN QR'),
                  ),
                ],
              ),
              const SizedBox(height: VistaSpace.base),
              // Compact Dark Sculptural Revenue Card (1:1 Figcraft 30)
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: p.dark,
                  borderRadius: BorderRadius.circular(VistaRadius.lg),
                ),
                clipBehavior: Clip.antiAlias,
                child: Stack(
                  children: [
                    // Editorial accent circle on right half
                    Positioned(
                      right: -28,
                      top: -24,
                      child: ExcludeSemantics(
                        child: Container(
                          width: 164,
                          height: 164,
                          decoration: BoxDecoration(
                            color: p.accentOnDarkSoft,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(VistaSpace.base),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'PENDAPATAN BERSIH · DES 2026',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.8,
                              color: VistaColors.inkOnDarkMuted,
                            ),
                          ),
                          const SizedBox(height: VistaSpace.sm),
                          Text(
                            VistaAppState.formatRupiah(
                              _state.ownerMonthlyRevenue,
                            ),
                            style: VistaTextStyles.heroMetric.copyWith(
                              fontSize: 24,
                              color: VistaColors.inkOnDark,
                            ),
                          ),
                          const SizedBox(height: VistaSpace.md),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              const Expanded(
                                child: Text(
                                  '8 Aktif · 42 Unit QR · 64 Order',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: VistaColors.inkOnDarkMuted,
                                    fontFeatures: VistaTextStyles.tabular,
                                  ),
                                ),
                              ),
                              const SizedBox(width: VistaSpace.sm),
                              ElevatedButton(
                                key: const Key('owner_payout_shortcut'),
                                style: VistaTheme.compactElevated(
                                  backgroundColor: VistaColors.surface,
                                  foregroundColor: VistaColors.inkPrimary,
                                  minWidth: 96,
                                  height: 36,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: VistaSpace.base,
                                  ),
                                  letterSpacing: 0.6,
                                ),
                                onPressed: _openFinance,
                                child: const Text('PENCAIRAN'),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: VistaSpace.lg),
              // Open 7-day trend bar chart directly on white canvas (matches Figcraft 30)
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Tren 7 Hari',
                      style: VistaTextStyles.sectionTitle
                          .copyWith(color: p.inkPrimary),
                    ),
                  ),
                  Text(
                    'Puncak Sab 9,4jt',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: p.accentSecondary,
                      fontFeatures: VistaTextStyles.tabular,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              SizedBox(
                height: 116,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    for (final bar in chartData)
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Container(
                              width: 24,
                              height: bar.height * 0.92,
                              decoration: BoxDecoration(
                                color: bar.peak
                                    ? p.accentPrimary
                                    : (bar.active ? p.dark : p.subtle),
                                borderRadius: BorderRadius.circular(5),
                              ),
                            ),
                            const SizedBox(height: 7),
                            Text(
                              bar.day,
                              style: TextStyle(
                                fontSize: 10.5,
                                fontWeight: bar.active
                                    ? FontWeight.w600
                                    : FontWeight.w400,
                                color: bar.active
                                    ? VistaColors.inkPrimary
                                    : VistaColors.inkMuted,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              const Divider(height: 1, color: VistaColors.borderHairline),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: Semantics(
                      header: true,
                      child: const Text(
                        'Antrean Counter',
                        style: VistaTextStyles.sectionTitle,
                      ),
                    ),
                  ),
                  const VistaStatusBadge(
                    label: 'Kembali Hari Ini',
                    backgroundColor: VistaColors.warningBg,
                    textColor: VistaColors.warningInk,
                  ),
                ],
              ),
              const SizedBox(height: 14),
              for (var i = 0; i < queue.length; i++) ...[
                if (i > 0)
                  const Divider(height: 24, color: VistaColors.borderHairline),
                _OwnerQueueCard(
                  order: queue[i],
                  isSecondaryTeal: i == 1,
                  onPrimary: () {
                    final o = queue[i];
                    _openCounterQr(
                      initialTab: o.status == 'waiting' ? 0 : 1,
                      orderCode: o.code,
                      orderId: o.id,
                      renterName: o.renterName,
                    );
                  },
                  onReject: () {
                    _state.updateOrderStatus(
                      queue[i].id,
                      'rejected',
                      'Ditolak',
                    );
                    _showToast('Pesanan ${queue[i].code} ditolak.');
                  },
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  // 31 / Kelola Alat. (1:1 Figcraft Minimalism)
  Widget _buildEquipmentTab() {
    final filtered = _state.studioEquipment.where((unit) {
      if (_equipmentTab == 1) return unit.availableUnits > 0;
      if (_equipmentTab == 2) return unit.availableUnits < unit.totalUnits;
      return true;
    }).toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 28),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Semantics(
                      header: true,
                      child: const Text(
                        'Kelola Alat.',
                        style: VistaTextStyles.displayTitle,
                      ),
                    ),
                  ),
                  ElevatedButton(
                    key: const Key('owner_add_equipment_button'),
                    onPressed: () => _openAddEquipment(),
                    style: VistaTheme.compactElevated(
                      minWidth: 94,
                      height: 36,
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                    ),
                    child: const Text('+ TAMBAH'),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              VistaUnderlineTabBar(
                tabs: const ['Semua (42)', 'Tersedia (36)', 'Disewa (6)'],
                selectedIndex: _equipmentTab,
                onSelected: (i) => setState(() => _equipmentTab = i),
              ),
              const SizedBox(height: 16),
              for (var i = 0; i < filtered.length; i++) ...[
                if (i > 0)
                  const Divider(height: 28, color: VistaColors.borderHairline),
                _EquipmentListCard(
                  unit: filtered[i],
                  onEdit: () => _openAddEquipment(existing: filtered[i]),
                  onPrintQr: () => _showQrLabelSheet(filtered[i]),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  // 33 / Pesanan. (1:1 Figcraft Minimalism)
  Widget _buildOrdersTab() {
    final targetStatus = switch (_ordersTab) {
      0 => 'waiting',
      1 => 'active',
      _ => 'return',
    };
    final visible =
        _state.ownerOrders.where((o) => o.status == targetStatus).toList();

    const conditions = <({String label, Color bg, Color fg})>[
      (
        label: 'Tersedia · Mulus',
        bg: VistaColors.accentTeal,
        fg: VistaColors.inkOnDark,
      ),
      (
        label: 'Lecet Ringan',
        bg: VistaColors.warningBg,
        fg: VistaColors.warningInk,
      ),
      (
        label: 'Tidak Tersedia',
        bg: VistaColors.dangerBg,
        fg: VistaColors.dangerInk,
      ),
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 28),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Semantics(
                      header: true,
                      child: const Text(
                        'Pesanan.',
                        style: VistaTextStyles.displayTitle,
                      ),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () => _openCounterQr(
                      initialTab: _ordersTab == 2 ? 1 : 0,
                    ),
                    style: VistaTheme.compactElevated(
                      backgroundColor: VistaColors.accentTeal,
                      foregroundColor: VistaColors.inkOnDark,
                      minWidth: 92,
                      height: 36,
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                    ),
                    child: const Text('SCAN QR'),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              VistaUnderlineTabBar(
                tabs: const ['Menunggu (3)', 'Aktif (8)', 'Kembali (2)'],
                selectedIndex: _ordersTab,
                onSelected: (i) => setState(() => _ordersTab = i),
              ),
              const SizedBox(height: 16),
              if (visible.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 24),
                  child: Center(
                    child: Text(
                      'Tidak ada pesanan di tab ini.',
                      style: VistaTextStyles.body,
                    ),
                  ),
                )
              else
                for (var i = 0; i < visible.length; i++) ...[
                  if (i > 0)
                    const Divider(height: 24, color: VistaColors.borderHairline),
                  _buildOrderDetailBlock(visible[i]),
                ],
              const SizedBox(height: 20),
              const Divider(height: 1, color: VistaColors.borderHairline),
              const SizedBox(height: 20),
              // Section 2: Return Inspection & Condition Report (directly on white canvas!)
              Semantics(
                header: true,
                child: const Text(
                  'Inspeksi Kembali & Kerusakan',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.2,
                    color: VistaColors.inkPrimary,
                  ),
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'FE 24-105mm F4 · #VST-2402 · Deposit Rp 1jt',
                style: VistaTextStyles.caption,
              ),
              const SizedBox(height: 14),
              Row(
                children: List.generate(conditions.length, (idx) {
                  final cond = conditions[idx];
                  final selected = idx == _conditionIndex;
                  return Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(right: idx < 2 ? 8 : 0),
                      child: Semantics(
                        button: true,
                        selected: selected,
                        label: cond.label,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(8),
                          onTap: () => setState(() => _conditionIndex = idx),
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(minHeight: 48),
                            child: Center(
                              child: Container(
                                width: double.infinity,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 6,
                                  vertical: 9,
                                ),
                                decoration: BoxDecoration(
                                  color: cond.bg,
                                  borderRadius: BorderRadius.circular(8),
                                  border: selected
                                      ? Border.all(
                                          color: VistaColors.dark,
                                          width: 1.4,
                                        )
                                      : null,
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  cond.label,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                    color: cond.fg,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: _inspectionNoteCtrl,
                maxLines: 3,
                minLines: 3,
                style: const TextStyle(
                  fontSize: 12.5,
                  color: VistaColors.inkSecondary,
                  height: 1.45,
                ),
                decoration: const InputDecoration(
                  hintText: 'Catatan kondisi fisik (opsional jika mulus)...',
                  fillColor: VistaColors.subtle,
                ),
              ),
              const SizedBox(height: 16),
              VistaPressable(
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      _state.updateOrderStatus(
                        'ord-2402',
                        'completed',
                        'Selesai · Deposit Kembali',
                      );
                      _openCounterQr(
                        initialTab: 1,
                        orderCode: '#VST-2402',
                        orderId: 'ord-2402',
                        renterName: 'Dimas A.',
                      );
                    },
                    child: const Text('KONFIRMASI & LEPAS DEPOSIT'),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOrderDetailBlock(OwnerIncomingOrder order) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                '${order.itemName} · ${order.code}',
                style: VistaTextStyles.cardTitle,
              ),
            ),
            const SizedBox(width: 8),
            const VistaStatusBadge(
              label: 'Kembali Hari Ini',
              backgroundColor: VistaColors.warningBg,
              textColor: VistaColors.warningInk,
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          '${order.renterName} · ${order.paymentSummary}',
          style: VistaTextStyles.caption,
        ),
        const SizedBox(height: 12),
        if (order.status == 'waiting')
          Row(
            children: [
              Expanded(
                flex: 12,
                child: ElevatedButton(
                  style: VistaTheme.compactElevated(
                    minWidth: 0,
                    height: 38,
                  ),
                  onPressed: () {
                    _state.updateOrderStatus(
                      order.id,
                      'active',
                      'Sedang Disewa',
                    );
                    _showToast('Pesanan ${order.code} diterima.');
                  },
                  child: const Text('TERIMA PESANAN'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                flex: 6,
                child: ElevatedButton(
                  style: VistaTheme.compactElevated(
                    backgroundColor: VistaColors.dangerBg,
                    foregroundColor: VistaColors.dangerInk,
                    minWidth: 0,
                    height: 38,
                    letterSpacing: 0.2,
                  ),
                  onPressed: () {
                    _state.updateOrderStatus(order.id, 'rejected', 'Ditolak');
                    _showToast('Pesanan ${order.code} ditolak.');
                  },
                  child: const Text('Tolak'),
                ),
              ),
            ],
          )
        else if (order.status == 'active')
          Row(
            children: [
              Expanded(
                flex: 3,
                child: ElevatedButton(
                  style: VistaTheme.compactElevated(minWidth: 0, height: 38),
                  onPressed: () => _openCounterQr(
                    initialTab: 0,
                    orderCode: order.code,
                    orderId: order.id,
                    renterName: order.renterName,
                  ),
                  child: const Text('SERAH TERIMA QR'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                flex: 2,
                child: OutlinedButton(
                  style: VistaTheme.compactOutlined(minWidth: 0, height: 38),
                  onPressed: () {
                    _state.updateOrderStatus(
                      order.id,
                      'return',
                      'Kembali Hari Ini',
                    );
                    _showToast('${order.code} masuk antrean inspeksi kembali.');
                  },
                  child: const Text('Kembali'),
                ),
              ),
            ],
          )
        else
          Row(
            children: [
              Expanded(
                flex: 12,
                child: ElevatedButton(
                  style: VistaTheme.compactElevated(
                    backgroundColor: VistaColors.accentTeal,
                    foregroundColor: VistaColors.inkOnDark,
                    minWidth: 0,
                    height: 38,
                  ),
                  onPressed: () => _openCounterQr(
                    initialTab: 1,
                    orderCode: order.code,
                    orderId: order.id,
                    renterName: order.renterName,
                  ),
                  child: const Text('INSPEKSI QR'),
                ),
              ),
              const Spacer(flex: 6),
            ],
          ),
      ],
    );
  }

  // 34 / Profil Studio. (1:1 Figcraft Minimalism)
  Widget _buildStudioProfileTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  Expanded(
                    child: Text(
                      'Profil Studio.',
                      style: VistaTextStyles.displayTitle,
                    ),
                  ),
                  VistaStatusBadge(
                    label: 'Studio Terverifikasi',
                    backgroundColor: VistaColors.accentTeal,
                    textColor: VistaColors.inkOnDark,
                  ),
                ],
              ),
              const SizedBox(height: 18),
              const Text('Nama Studio', style: VistaTextStyles.label),
              const SizedBox(height: 6),
              TextField(controller: _studioNameCtrl),
              const SizedBox(height: 12),
              const Text('Alamat Pickup', style: VistaTextStyles.label),
              const SizedBox(height: 6),
              TextField(controller: _studioAddressCtrl),
              const SizedBox(height: 12),
              const Text('Jam Operasional', style: VistaTextStyles.label),
              const SizedBox(height: 6),
              TextField(controller: _studioHoursCtrl),
              const SizedBox(height: 12),
              const Text('Nomor WhatsApp', style: VistaTextStyles.label),
              const SizedBox(height: 6),
              TextField(controller: _studioWaCtrl),
              const SizedBox(height: 18),
              const Divider(height: 1, color: VistaColors.borderHairline),
              _StudioNavRow(
                title: 'Kelola Pencairan, Staf & Kebijakan',
                isTealAccent: true,
                onTap: _openFinance,
              ),
              const Divider(height: 1, color: VistaColors.borderHairline),
              _StudioNavRow(
                title: 'Riwayat Transaksi & Laporan',
                onTap: _openTransactions,
              ),
              const Divider(height: 1, color: VistaColors.borderHairline),
              const SizedBox(height: VistaSpace.lg),
              const VistaPalettePicker(),
              const SizedBox(height: VistaSpace.base),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    setState(() {
                      _state.studioName = _studioNameCtrl.text.trim();
                      _state.studioAddress = _studioAddressCtrl.text.trim();
                      _state.studioHours = _studioHoursCtrl.text.trim();
                      _state.studioWhatsapp = _studioWaCtrl.text.trim();
                    });
                    _showToast('Profil studio berhasil diperbarui.');
                  },
                  child: const Text('SIMPAN PROFIL STUDIO'),
                ),
              ),
              const SizedBox(height: 12),
              TextButton(
                key: const Key('owner_logout_button'),
                onPressed: () {
                  Navigator.of(context).pushReplacement(
                    VistaPageRoute<void>(
                      builder: (_) => const LoginPage(),
                    ),
                  );
                },
                style: TextButton.styleFrom(
                  foregroundColor: VistaColors.dangerInk,
                  padding: EdgeInsets.zero,
                  alignment: Alignment.centerLeft,
                  minimumSize: const Size(120, 48),
                ),
                child: const Text(
                  'Keluar Akun',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OwnerQueueCard extends StatelessWidget {
  const _OwnerQueueCard({
    required this.order,
    required this.isSecondaryTeal,
    required this.onPrimary,
    required this.onReject,
  });

  final OwnerIncomingOrder order;
  final bool isSecondaryTeal;
  final VoidCallback onPrimary;
  final VoidCallback onReject;

  @override
  Widget build(BuildContext context) {
    final isWaiting = order.status == 'waiting';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '${order.code} · ${order.itemName}',
          style: VistaTextStyles.cardTitle,
        ),
        const SizedBox(height: 3),
        Text(
          '${order.renterName} · ${order.paymentSummary}',
          style: VistaTextStyles.caption,
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              flex: 12,
              child: ElevatedButton(
                style: VistaTheme.compactElevated(
                  backgroundColor: isSecondaryTeal
                      ? VistaColors.accentTeal
                      : VistaColors.dark,
                  foregroundColor: VistaColors.inkOnDark,
                  minWidth: 0,
                  height: 38,
                ),
                onPressed: onPrimary,
                child: Text(isWaiting ? 'SERAH TERIMA' : 'INSPEKSI QR'),
              ),
            ),
            if (isWaiting) ...[
              const SizedBox(width: 10),
              Expanded(
                flex: 6,
                child: ElevatedButton(
                  style: VistaTheme.compactElevated(
                    backgroundColor: VistaColors.dangerBg,
                    foregroundColor: VistaColors.dangerInk,
                    minWidth: 0,
                    height: 38,
                    letterSpacing: 0.2,
                  ),
                  onPressed: onReject,
                  child: const Text('Tolak'),
                ),
              ),
            ] else
              const Spacer(flex: 6),
          ],
        ),
      ],
    );
  }
}

class _EquipmentListCard extends StatelessWidget {
  const _EquipmentListCard({
    required this.unit,
    required this.onEdit,
    required this.onPrintQr,
  });

  final StudioEquipmentUnit unit;
  final VoidCallback onEdit;
  final VoidCallback onPrintQr;

  String _shortRate(int amount) {
    return 'Rp ${(amount / 1000).round()}rb';
  }

  @override
  Widget build(BuildContext context) {
    final available = unit.availableUnits > 0;
    final metaLine = available
        ? '${unit.serialPrefix} · ${unit.availableUnits}/${unit.totalUnits} unit tersedia · ${_shortRate(unit.rate24h)}'
        : '${unit.serialPrefix} · Semua unit sedang disewa';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 68,
              height: 68,
              decoration: BoxDecoration(
                color: VistaColors.subtle,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Center(child: GearArtwork(type: unit.artwork, size: 56)),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    unit.name,
                    style: VistaTextStyles.cardTitle,
                  ),
                  const SizedBox(height: 3),
                  Text(
                    metaLine,
                    style: VistaTextStyles.caption,
                  ),
                  const SizedBox(height: 8),
                  VistaStatusBadge(
                    label: available ? 'Tersedia' : 'Tidak Tersedia',
                    backgroundColor: available
                        ? VistaColors.accentTealTint
                        : VistaColors.dangerBg,
                    textColor: available
                        ? VistaColors.accentTealDeep
                        : VistaColors.dangerInk,
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: OutlinedButton(
                style: VistaTheme.compactOutlined(minWidth: 0, height: 36),
                onPressed: onEdit,
                child: const Text('Ubah Detail'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton(
                style: VistaTheme.compactElevated(
                  backgroundColor: VistaColors.subtle,
                  foregroundColor: VistaColors.inkPrimary,
                  minWidth: 0,
                  height: 36,
                  letterSpacing: 0.1,
                ),
                onPressed: onPrintQr,
                child: const Text('Cetak Label QR'),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _StudioNavRow extends StatelessWidget {
  const _StudioNavRow({
    required this.title,
    required this.onTap,
    this.isTealAccent = false,
  });

  final String title;
  final VoidCallback onTap;
  final bool isTealAccent;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 54),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 14),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: isTealAccent ? FontWeight.w700 : FontWeight.w500,
                    color: isTealAccent
                        ? VistaColors.accentTeal
                        : VistaColors.inkPrimary,
                  ),
                ),
              ),
              Icon(
                Icons.chevron_right_rounded,
                size: 20,
                color: isTealAccent
                    ? VistaColors.accentTeal
                    : VistaColors.inkSecondary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
