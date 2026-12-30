import 'package:flutter/material.dart';
import '../data/vista_app_state.dart';
import '../theme/vista_theme.dart';
import '../widgets/gear_artwork.dart';
import '../widgets/vista_chrome.dart';
import '../widgets/vista_motion.dart';
import 'login_page.dart';
import 'owner_subpages.dart';

/// Portal Pemilik Toko (Screens 30–35, 39, 40)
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
  final TextEditingController _inspectionNoteCtrl = TextEditingController();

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
    String renterName = 'Nadia P.',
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
    return Scaffold(
      backgroundColor: VistaColors.surface,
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
    final queue = _state.ownerOrders
        .where((o) => o.status == 'waiting' || o.status == 'return' || o.status == 'active')
        .toList();

    const chartData = <({String day, double ratio, bool peak})>[
      (day: 'Sen', ratio: 0.42, peak: false),
      (day: 'Sel', ratio: 0.54, peak: false),
      (day: 'Rab', ratio: 0.48, peak: false),
      (day: 'Kam', ratio: 0.68, peak: false),
      (day: 'Jum', ratio: 0.80, peak: false),
      (day: 'Sab', ratio: 1.00, peak: true),
      (day: 'Min', ratio: 0.72, peak: false),
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top header: Studio Name + Verified + SCAN QR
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
                        const SizedBox(height: 6),
                        const VistaStatusBadge(
                          label: 'Studio Terverifikasi',
                          backgroundColor: VistaColors.accentTeal,
                          textColor: VistaColors.inkOnDark,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton(
                    key: const Key('owner_scan_qr_button'),
                    onPressed: () => _openCounterQr(),
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(96, 48),
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                    ),
                    child: const Text('SCAN QR'),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              // Dark Sculptural Revenue Card
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: VistaColors.dark,
                  borderRadius: BorderRadius.circular(18),
                ),
                clipBehavior: Clip.antiAlias,
                child: Stack(
                  children: [
                    const Positioned(
                      right: 12,
                      top: 12,
                      child: VistaDotGrid(
                        width: 72,
                        height: 72,
                        step: 14,
                        dotColor: Color(0x33FFFFFF),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'PENDAPATAN BERSIH · DES 2026',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1.0,
                              color: Color(0xFFD0D5DD),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            VistaAppState.formatRupiah(
                              _state.ownerMonthlyRevenue,
                            ),
                            style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.w800,
                              color: VistaColors.inkOnDark,
                              fontFeatures: VistaTextStyles.tabular,
                            ),
                          ),
                          const SizedBox(height: 6),
                          const Text(
                            '8 Aktif · 42 Unit QR · 64 Order',
                            style: TextStyle(
                              fontSize: 12.5,
                              color: Color(0xFFD0D5DD),
                              fontFeatures: VistaTextStyles.tabular,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Wrap(
                            spacing: 10,
                            runSpacing: 8,
                            children: [
                              ElevatedButton(
                                key: const Key('owner_payout_shortcut'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: VistaColors.surface,
                                  foregroundColor: VistaColors.inkPrimary,
                                  minimumSize: const Size(124, 48),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 18,
                                  ),
                                ),
                                onPressed: _openFinance,
                                child: const Text('PENCAIRAN'),
                              ),
                              OutlinedButton(
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: VistaColors.inkOnDark,
                                  side: const BorderSide(
                                    color: Color(0x55FFFFFF),
                                  ),
                                  minimumSize: const Size(116, 48),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                  ),
                                ),
                                onPressed: _openTransactions,
                                child: const Text('TRANSAKSI'),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              // 7-day trend bar chart
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: VistaColors.cardFill,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: const [
                        Expanded(
                          child: Text(
                            'Tren 7 Hari',
                            style: VistaTextStyles.sectionTitle,
                          ),
                        ),
                        VistaStatusBadge(label: 'Puncak Sab 9,4jt'),
                      ],
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      height: 108,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          for (final bar in chartData)
                            Expanded(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Container(
                                    width: 18,
                                    height: 76 * bar.ratio,
                                    decoration: BoxDecoration(
                                      color: bar.peak
                                          ? VistaColors.accentTeal
                                          : VistaColors.dark,
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    bar.day,
                                    style: TextStyle(
                                      fontSize: 11.5,
                                      fontWeight: bar.peak
                                          ? FontWeight.w800
                                          : FontWeight.w500,
                                      color: bar.peak
                                          ? VistaColors.accentTeal
                                          : VistaColors.inkSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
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
                  VistaStatusBadge(
                    label: '${queue.length} Perlu Aksi',
                    backgroundColor: VistaColors.warningBg,
                    textColor: VistaColors.warningInk,
                  ),
                ],
              ),
              const SizedBox(height: 12),
              for (var i = 0; i < queue.length; i++) ...[
                if (i > 0)
                  const Divider(height: 24, color: VistaColors.borderHairline),
                _OwnerQueueCard(
                  order: queue[i],
                  onPrimary: () {
                    final o = queue[i];
                    if (o.status == 'waiting') {
                      _openCounterQr(
                        initialTab: 0,
                        orderCode: o.code,
                        orderId: o.id,
                        renterName: o.renterName,
                      );
                    } else {
                      _openCounterQr(
                        initialTab: 1,
                        orderCode: o.code,
                        orderId: o.id,
                        renterName: o.renterName,
                      );
                    }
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

  // 31 / Kelola Alat.
  Widget _buildEquipmentTab() {
    final filtered = _state.studioEquipment.where((unit) {
      if (_equipmentTab == 1) return unit.availableUnits > 0;
      if (_equipmentTab == 2) return unit.availableUnits < unit.totalUnits;
      return true;
    }).toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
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
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(104, 48),
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                    ),
                    child: const Text('+ TAMBAH'),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              VistaUnderlineTabBar(
                tabs: const ['Semua', 'Tersedia', 'Disewa'],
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

  // 33 / Pesanan.
  Widget _buildOrdersTab() {
    final targetStatus = switch (_ordersTab) {
      0 => 'waiting',
      1 => 'active',
      _ => 'return',
    };
    final visible = _state.ownerOrders
        .where((o) => o.status == targetStatus)
        .toList();

    const conditions = <String>[
      'Tersedia · Mulus',
      'Lecet Ringan',
      'Tidak Tersedia',
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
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
                    style: ElevatedButton.styleFrom(
                      backgroundColor: VistaColors.accentTeal,
                      foregroundColor: VistaColors.inkOnDark,
                      minimumSize: const Size(98, 48),
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                    ),
                    child: const Text('SCAN QR'),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              VistaUnderlineTabBar(
                tabs: const ['Menunggu', 'Aktif', 'Kembali'],
                selectedIndex: _ordersTab,
                onSelected: (i) => setState(() => _ordersTab = i),
              ),
              const SizedBox(height: 16),
              if (visible.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 36),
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
                    const Divider(height: 28, color: VistaColors.borderHairline),
                  _buildOrderDetailBlock(visible[i]),
                ],
              if (_ordersTab == 2) ...[
                const SizedBox(height: 20),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: VistaColors.cardFill,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Inspeksi Kembali & Kerusakan',
                        style: VistaTextStyles.sectionTitle,
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: List.generate(conditions.length, (idx) {
                          final active = idx == _conditionIndex;
                          return Semantics(
                            button: true,
                            selected: active,
                            label: conditions[idx],
                            child: InkWell(
                              borderRadius: BorderRadius.circular(10),
                              onTap: () =>
                                  setState(() => _conditionIndex = idx),
                              child: ConstrainedBox(
                                constraints:
                                    const BoxConstraints(minHeight: 48),
                                child: Center(
                                  widthFactor: 1,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 8,
                                    ),
                                    decoration: BoxDecoration(
                                      color: active
                                          ? VistaColors.dark
                                          : VistaColors.surface,
                                      borderRadius: BorderRadius.circular(999),
                                      border: Border.all(
                                        color: active
                                            ? VistaColors.dark
                                            : VistaColors.borderHairline,
                                      ),
                                    ),
                                    child: Text(
                                      conditions[idx],
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                        color: active
                                            ? VistaColors.inkOnDark
                                            : VistaColors.inkPrimary,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          );
                        }),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _inspectionNoteCtrl,
                        decoration: const InputDecoration(
                          hintText:
                              'Catatan kondisi fisik (opsional jika mulus)...',
                          fillColor: VistaColors.surface,
                        ),
                      ),
                      const SizedBox(height: 14),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            if (visible.isNotEmpty) {
                              _state.updateOrderStatus(
                                visible.first.id,
                                'completed',
                                'Selesai · Deposit Kembali',
                              );
                            }
                            _showToast(
                              'Inspeksi (${conditions[_conditionIndex]}) dikonfirmasi & deposit dilepas.',
                            );
                          },
                          child: const Text('KONFIRMASI & LEPAS DEPOSIT'),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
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
                '${order.code} · ${order.itemName}',
                style: VistaTextStyles.cardTitle,
              ),
            ),
            const SizedBox(width: 8),
            VistaStatusBadge(
              label: order.badgeLabel,
              backgroundColor: order.status == 'return'
                  ? VistaColors.warningBg
                  : VistaColors.accentTealTint,
              textColor: order.status == 'return'
                  ? VistaColors.warningInk
                  : VistaColors.accentTealDeep,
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
                flex: 3,
                child: ElevatedButton(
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
                flex: 2,
                child: OutlinedButton(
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
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => _openCounterQr(
                initialTab: 1,
                orderCode: order.code,
                orderId: order.id,
                renterName: order.renterName,
              ),
              child: const Text('INSPEKSI QR'),
            ),
          ),
      ],
    );
  }

  // 34 / Profil Studio.
  Widget _buildStudioProfileTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: const [
                  Expanded(
                    child: Text(
                      'Profil Studio.',
                      style: VistaTextStyles.displayTitle,
                    ),
                  ),
                  VistaStatusBadge(
                    label: 'Terverifikasi',
                    backgroundColor: VistaColors.accentTeal,
                    textColor: VistaColors.inkOnDark,
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                '${widget.ownerName} · ${widget.ownerEmail}',
                style: VistaTextStyles.caption,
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
              const Text('WhatsApp Counter', style: VistaTextStyles.label),
              const SizedBox(height: 6),
              TextField(controller: _studioWaCtrl),
              const SizedBox(height: 16),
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
              const SizedBox(height: 22),
              const Divider(height: 1, color: VistaColors.borderHairline),
              _StudioNavRow(
                title: 'Keuangan, Pencairan & Staf Counter',
                onTap: _openFinance,
              ),
              const Divider(height: 1, color: VistaColors.borderHairline),
              _StudioNavRow(
                title: 'Riwayat Transaksi & Komisi',
                onTap: _openTransactions,
              ),
              const Divider(height: 1, color: VistaColors.borderHairline),
              _StudioNavRow(
                title: 'Buka Counter Staf QR',
                onTap: () => _openCounterQr(),
              ),
              const Divider(height: 1, color: VistaColors.borderHairline),
              const SizedBox(height: 16),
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
    required this.onPrimary,
    required this.onReject,
  });

  final OwnerIncomingOrder order;
  final VoidCallback onPrimary;
  final VoidCallback onReject;

  @override
  Widget build(BuildContext context) {
    final isWaiting = order.status == 'waiting';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                '${order.code} · ${order.itemName}',
                style: VistaTextStyles.cardTitle,
              ),
            ),
            const SizedBox(width: 8),
            VistaStatusBadge(
              label: order.badgeLabel,
              backgroundColor: order.status == 'return'
                  ? VistaColors.warningBg
                  : VistaColors.accentTealTint,
              textColor: order.status == 'return'
                  ? VistaColors.warningInk
                  : VistaColors.accentTealDeep,
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          '${order.renterName} · ${order.paymentSummary}',
          style: VistaTextStyles.caption,
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              flex: 3,
              child: ElevatedButton(
                onPressed: onPrimary,
                child: Text(isWaiting ? 'SERAH TERIMA' : 'INSPEKSI QR'),
              ),
            ),
            if (isWaiting) ...[
              const SizedBox(width: 10),
              Expanded(
                flex: 2,
                child: OutlinedButton(
                  onPressed: onReject,
                  child: const Text('Tolak'),
                ),
              ),
            ],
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

  @override
  Widget build(BuildContext context) {
    final available = unit.availableUnits > 0;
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
              child: Center(child: GearArtwork(type: unit.artwork, size: 50)),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          unit.name,
                          style: VistaTextStyles.cardTitle,
                        ),
                      ),
                      const SizedBox(width: 8),
                      VistaStatusBadge(
                        label: available
                            ? '${unit.availableUnits}/${unit.totalUnits} Tersedia'
                            : 'Disewa Penuh',
                        backgroundColor: available
                            ? VistaColors.accentTealTint
                            : VistaColors.warningBg,
                        textColor: available
                            ? VistaColors.accentTealDeep
                            : VistaColors.warningInk,
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${unit.serialPrefix} · ${unit.mountAndCategory}',
                    style: VistaTextStyles.caption,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${VistaAppState.formatRupiah(unit.rate24h)} / 24 jam',
                    style: VistaTextStyles.price.copyWith(fontSize: 13.5),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: onEdit,
                child: const Text('Ubah Detail'),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: ElevatedButton(
                onPressed: onPrintQr,
                child: const Text('CETAK LABEL QR'),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _StudioNavRow extends StatelessWidget {
  const _StudioNavRow({required this.title, required this.onTap});

  final String title;
  final VoidCallback onTap;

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
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: VistaColors.inkPrimary,
                  ),
                ),
              ),
              const Icon(
                Icons.chevron_right_rounded,
                size: 20,
                color: VistaColors.inkSecondary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
