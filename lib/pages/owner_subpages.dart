import 'package:flutter/material.dart';
import '../data/vista_app_state.dart';
import '../theme/vista_theme.dart';
import '../widgets/gear_artwork.dart';
import '../widgets/vista_chrome.dart';
import '../widgets/vista_motion.dart';

/// 39 / Counter Staf QR (Handover & Inspeksi Kembali)
class OwnerCounterQrPage extends StatefulWidget {
  const OwnerCounterQrPage({
    super.key,
    this.initialTab = 0,
    this.orderCode = '#VST-2409',
    this.orderId = 'ord-2409',
    this.renterName = 'Raka Pratama',
  });

  final int initialTab;
  final String orderCode;
  final String orderId;
  final String renterName;

  @override
  State<OwnerCounterQrPage> createState() => _OwnerCounterQrPageState();
}

class _OwnerCounterQrPageState extends State<OwnerCounterQrPage> {
  late int _tabIndex;
  String _unitSerial = 'SNY-A7RV-0042';
  final List<bool> _checks = <bool>[true, true, true, false];

  static const List<String> _checklistLabels = <String>[
    'Body & sensor bersih tanpa goresan',
    'Lensa & autofokus responsif',
    '2x Baterai NP-FZ100 & charger lengkap',
    'Kartu memori SD & tas pelindung',
  ];

  static const List<String> _alternateSerials = <String>[
    'SNY-A7RV-0042',
    'SNY-A7RV-0043',
    'SNY-A7RV-0044',
  ];

  @override
  void initState() {
    super.initState();
    _tabIndex = widget.initialTab;
  }

  void _openUnitSwapSheet() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: VistaColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetCtx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 20, 24, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Tukar Unit Fisik (Unit Swap)',
                  style: VistaTextStyles.sectionTitle,
                ),
                const SizedBox(height: 6),
                const Text(
                  'Pilih unit cadangan dengan spesifikasi identik untuk pesanan ini.',
                  style: VistaTextStyles.body,
                ),
                const SizedBox(height: 12),
                for (final serial in _alternateSerials)
                  ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 6),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    title: Text(
                      serial,
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        color: serial == _unitSerial
                            ? VistaColors.accentTeal
                            : VistaColors.inkPrimary,
                        fontFeatures: VistaTextStyles.tabular,
                      ),
                    ),
                    subtitle: const Text(
                      'Tersedia di rak counter · Baterai 100%',
                      style: VistaTextStyles.caption,
                    ),
                    trailing: serial == _unitSerial
                        ? const Icon(
                            Icons.check_circle,
                            color: VistaColors.accentTeal,
                          )
                        : null,
                    onTap: () {
                      setState(() => _unitSerial = serial);
                      Navigator.of(sheetCtx).pop();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Unit diganti ke $serial.'),
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                    },
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _submitCounterAction() {
    final isReturn = _tabIndex == 1;
    VistaAppState.instance.updateOrderStatus(
      widget.orderId,
      isReturn ? 'completed' : 'active',
      isReturn ? 'Selesai · Deposit Kembali' : 'Sedang Disewa',
    );
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          isReturn
              ? 'Inspeksi ${widget.orderCode} selesai. Deposit dilepas.'
              : 'Handover $_unitSerial untuk ${widget.orderCode} aktif.',
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final isReturn = _tabIndex == 1;
    final checkedCount = _checks.where((v) => v).length;

    return Scaffold(
      backgroundColor: VistaColors.surface,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Column(
              children: [
                const VistaTopBar(
                  title: 'Counter Staf',
                  trailing: Padding(
                    padding: EdgeInsets.only(right: 14),
                    child: Text(
                      'QR',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                        color: VistaColors.accentTeal,
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: VistaUnderlineTabBar(
                    tabs: const ['Serah Terima', 'Inspeksi Kembali'],
                    selectedIndex: _tabIndex,
                    onSelected: (i) => setState(() => _tabIndex = i),
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(24, 18, 24, 28),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Dark QR Scanner Viewfinder Card
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: VistaColors.dark,
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Column(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: VistaColors.accentTeal,
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: const Text(
                                  'Unit Cocok ✓',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: VistaColors.inkOnDark,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 16),
                              ExcludeSemantics(
                                child: SizedBox(
                                  width: 112,
                                  height: 112,
                                  child: CustomPaint(
                                    painter: _QrScannerFramePainter(),
                                    child: const Center(
                                      child: Icon(
                                        Icons.qr_code_2_rounded,
                                        size: 62,
                                        color: VistaColors.inkOnDark,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 16),
                              Text(
                                '$_unitSerial · ${widget.orderCode}',
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w800,
                                  color: VistaColors.inkOnDark,
                                  fontFeatures: VistaTextStyles.tabular,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${widget.renterName} · KYC Valid',
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 12.5,
                                  color: Color(0xFFD0D5DD),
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
                                  'Checklist Kondisi',
                                  style: VistaTextStyles.sectionTitle,
                                ),
                              ),
                            ),
                            Text(
                              '$checkedCount/${_checks.length} Dicek',
                              style: const TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w700,
                                color: VistaColors.accentTeal,
                                fontFeatures: VistaTextStyles.tabular,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        for (var i = 0; i < _checklistLabels.length; i++) ...[
                          MergeSemantics(
                            child: InkWell(
                              borderRadius: BorderRadius.circular(10),
                              onTap: () =>
                                  setState(() => _checks[i] = !_checks[i]),
                              child: ConstrainedBox(
                                constraints:
                                    const BoxConstraints(minHeight: 48),
                                child: Row(
                                  children: [
                                    Checkbox(
                                      value: _checks[i],
                                      semanticLabel: _checklistLabels[i],
                                      activeColor: VistaColors.accentTeal,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(5),
                                      ),
                                      onChanged: (v) => setState(
                                        () => _checks[i] = v ?? false,
                                      ),
                                    ),
                                    Expanded(
                                      child: ExcludeSemantics(
                                        child: Text(
                                          _checklistLabels[i],
                                          style: const TextStyle(
                                            fontSize: 13.5,
                                            fontWeight: FontWeight.w500,
                                            color: VistaColors.inkPrimary,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          if (i < _checklistLabels.length - 1)
                            const Divider(
                              height: 1,
                              color: VistaColors.borderHairline,
                            ),
                        ],
                        const SizedBox(height: 22),
                        VistaPressable(
                          child: SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              key: const Key('owner_qr_confirm_button'),
                              onPressed: _submitCounterAction,
                              child: Text(
                                isReturn
                                    ? 'SELESAIKAN & LEPAS DEPOSIT'
                                    : 'AKTIFKAN SEWA (HANDOVER)',
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        VistaPressable(
                          child: SizedBox(
                            width: double.infinity,
                            child: OutlinedButton(
                              key: const Key('owner_unit_swap_button'),
                              onPressed: _openUnitSwapSheet,
                              child: const Text('Tukar Unit Fisik (Unit Swap)'),
                            ),
                          ),
                        ),
                      ],
                    ),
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

class _QrScannerFramePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = VistaColors.accentTealBright
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    const arm = 20.0;
    final w = size.width;
    final h = size.height;

    // Top-left
    canvas.drawLine(const Offset(0, arm), Offset.zero, paint);
    canvas.drawLine(Offset.zero, const Offset(arm, 0), paint);
    // Top-right
    canvas.drawLine(Offset(w - arm, 0), Offset(w, 0), paint);
    canvas.drawLine(Offset(w, 0), Offset(w, arm), paint);
    // Bottom-left
    canvas.drawLine(Offset(0, h - arm), Offset(0, h), paint);
    canvas.drawLine(Offset(0, h), Offset(arm, h), paint);
    // Bottom-right
    canvas.drawLine(Offset(w - arm, h), Offset(w, h), paint);
    canvas.drawLine(Offset(w, h - arm), Offset(w, h), paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// 32 / Tambah & Ubah Gear Inventaris
class OwnerAddEquipmentPage extends StatefulWidget {
  const OwnerAddEquipmentPage({super.key, this.existing});

  final StudioEquipmentUnit? existing;

  @override
  State<OwnerAddEquipmentPage> createState() => _OwnerAddEquipmentPageState();
}

class _OwnerAddEquipmentPageState extends State<OwnerAddEquipmentPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameCtrl;
  late final TextEditingController _serialCtrl;
  late final TextEditingController _categoryCtrl;
  late final TextEditingController _rate12Ctrl;
  late final TextEditingController _rate24Ctrl;
  late final TextEditingController _depositCtrl;
  late final TextEditingController _stockCtrl;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _nameCtrl = TextEditingController(text: e?.name ?? 'Sony FX3 Cinema Line');
    _serialCtrl = TextEditingController(text: e?.serialPrefix ?? 'SNY-FX3');
    _categoryCtrl = TextEditingController(
      text: e?.mountAndCategory ?? 'Sony E-Mount · Cinema',
    );
    _rate12Ctrl = TextEditingController(text: '${e?.rate12h ?? 360000}');
    _rate24Ctrl = TextEditingController(text: '${e?.rate24h ?? 580000}');
    _depositCtrl = TextEditingController(text: '${e?.deposit ?? 2500000}');
    _stockCtrl = TextEditingController(text: '${e?.totalUnits ?? 2}');
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _serialCtrl.dispose();
    _categoryCtrl.dispose();
    _rate12Ctrl.dispose();
    _rate24Ctrl.dispose();
    _depositCtrl.dispose();
    _stockCtrl.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    final total = int.tryParse(_stockCtrl.text.trim()) ?? 1;
    final unit = StudioEquipmentUnit(
      id: widget.existing?.id ??
          'eq-${DateTime.now().millisecondsSinceEpoch}',
      name: _nameCtrl.text.trim(),
      serialPrefix: _serialCtrl.text.trim().toUpperCase(),
      mountAndCategory: _categoryCtrl.text.trim(),
      rate12h: int.tryParse(_rate12Ctrl.text.trim()) ?? 200000,
      rate24h: int.tryParse(_rate24Ctrl.text.trim()) ?? 350000,
      deposit: int.tryParse(_depositCtrl.text.trim()) ?? 1000000,
      availableUnits: widget.existing != null
          ? widget.existing!.availableUnits.clamp(0, total)
          : total,
      totalUnits: total,
      artwork: widget.existing?.artwork ?? GearArtworkType.cinemaCamera,
    );
    VistaAppState.instance.addStudioEquipment(unit);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${unit.name} tersimpan ke inventaris studio.'),
        behavior: SnackBarBehavior.floating,
      ),
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.existing != null;
    return Scaffold(
      backgroundColor: VistaColors.surface,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Column(
              children: [
                VistaTopBar(
                  title: isEdit ? 'Ubah Gear' : 'Tambah Gear',
                  trailing: TextButton(
                    onPressed: _save,
                    child: const Text('Simpan'),
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(24, 10, 24, 28),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Semantics(
                            header: true,
                            child: Text(
                              isEdit
                                  ? 'Perbarui detail alat.'
                                  : 'Daftarkan gear baru.',
                              style: VistaTextStyles.pageTitle,
                            ),
                          ),
                          const SizedBox(height: 6),
                          const Text(
                            'Label QR unik otomatis dibuat berdasarkan prefix serial.',
                            style: VistaTextStyles.body,
                          ),
                          const SizedBox(height: 20),
                          _LabeledField(
                            label: 'Nama Peralatan',
                            controller: _nameCtrl,
                            hint: 'Contoh: Sony FX3 Cinema Line',
                          ),
                          _LabeledField(
                            label: 'Mount & Kategori',
                            controller: _categoryCtrl,
                            hint: 'Sony E-Mount · Mirrorless',
                          ),
                          _LabeledField(
                            label: 'Prefix Serial QR',
                            controller: _serialCtrl,
                            hint: 'SNY-FX3',
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: _LabeledField(
                                  label: 'Tarif 12 Jam (Rp)',
                                  controller: _rate12Ctrl,
                                  hint: '275000',
                                  keyboardType: TextInputType.number,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: _LabeledField(
                                  label: 'Tarif 24 Jam (Rp)',
                                  controller: _rate24Ctrl,
                                  hint: '450000',
                                  keyboardType: TextInputType.number,
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: _LabeledField(
                                  label: 'Deposit Escrow (Rp)',
                                  controller: _depositCtrl,
                                  hint: '2000000',
                                  keyboardType: TextInputType.number,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: _LabeledField(
                                  label: 'Total Unit',
                                  controller: _stockCtrl,
                                  hint: '2',
                                  keyboardType: TextInputType.number,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          VistaPressable(
                            child: SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                key: const Key('owner_save_gear_button'),
                                onPressed: _save,
                                child: Text(
                                  isEdit
                                      ? 'SIMPAN PERUBAHAN'
                                      : 'SIMPAN KE INVENTARIS',
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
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

class _LabeledField extends StatelessWidget {
  const _LabeledField({
    required this.label,
    required this.controller,
    required this.hint,
    this.keyboardType,
  });

  final String label;
  final TextEditingController controller;
  final String hint;
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: VistaTextStyles.label),
          const SizedBox(height: 6),
          TextFormField(
            controller: controller,
            keyboardType: keyboardType,
            decoration: InputDecoration(hintText: hint),
            validator: (v) =>
                (v?.trim().isEmpty ?? true) ? '$label wajib diisi' : null,
          ),
        ],
      ),
    );
  }
}

/// 40 / Owner · Keuangan, Pencairan & Staf Counter
class OwnerFinancePage extends StatefulWidget {
  const OwnerFinancePage({super.key});

  @override
  State<OwnerFinancePage> createState() => _OwnerFinancePageState();
}

class _OwnerFinancePageState extends State<OwnerFinancePage> {
  final VistaAppState _state = VistaAppState.instance;

  @override
  void initState() {
    super.initState();
    _state.addListener(_onChanged);
  }

  @override
  void dispose() {
    _state.removeListener(_onChanged);
    super.dispose();
  }

  void _onChanged() {
    if (mounted) setState(() {});
  }

  void _openPayoutSheet() {
    final balance = _state.ownerNetBalance;
    if (balance <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Saldo siap cair saat ini Rp 0.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    final options = <int>[
      if (balance >= 2500000) 2500000,
      if (balance >= 5000000) 5000000,
      balance,
    ];

    showModalBottomSheet<void>(
      context: context,
      backgroundColor: VistaColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetCtx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 20, 24, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Ajukan Pencairan ke BCA ••4821',
                  style: VistaTextStyles.sectionTitle,
                ),
                const SizedBox(height: 6),
                Text(
                  'Saldo tersedia: ${VistaAppState.formatRupiah(balance)}',
                  style: VistaTextStyles.body,
                ),
                const SizedBox(height: 14),
                for (final amt in options) ...[
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () {
                        _state.requestPayout(amt);
                        Navigator.of(sheetCtx).pop();
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Pencairan ${VistaAppState.formatRupiah(amt)} sedang diproses.',
                            ),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      },
                      child: Text(
                        amt == balance
                            ? 'CAIRKAN SEMUA (${VistaAppState.formatRupiah(amt)})'
                            : 'CAIRKAN ${VistaAppState.formatRupiah(amt)}',
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                ],
              ],
            ),
          ),
        );
      },
    );
  }

  void _openAddStaffDialog() {
    final nameCtrl = TextEditingController();
    final roleCtrl = TextEditingController(text: 'Scan QR & Handover');

    showDialog<void>(
      context: context,
      builder: (dlgCtx) {
        return AlertDialog(
          backgroundColor: VistaColors.surface,
          title: const Text(
            'Tambah Staf Counter',
            style: VistaTextStyles.sectionTitle,
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameCtrl,
                decoration: const InputDecoration(hintText: 'Nama staf'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: roleCtrl,
                decoration: const InputDecoration(hintText: 'Tugas counter'),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dlgCtx).pop(),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(96, 48),
              ),
              onPressed: () {
                final name = nameCtrl.text.trim();
                if (name.isNotEmpty) {
                  _state.addStaffMember(name, roleCtrl.text.trim());
                }
                Navigator.of(dlgCtx).pop();
              },
              child: const Text('SIMPAN'),
            ),
          ],
        );
      },
    ).then((_) {
      nameCtrl.dispose();
      roleCtrl.dispose();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: VistaColors.surface,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Column(
              children: [
                VistaTopBar(
                  title: 'Keuangan & Staf',
                  trailing: TextButton(
                    onPressed: () {
                      Navigator.of(context).push(
                        VistaPageRoute<void>(
                          builder: (_) => const OwnerTransactionsPage(),
                        ),
                      );
                    },
                    child: const Text('Riwayat'),
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(24, 12, 24, 28),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Dark balance card
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: VistaColors.dark,
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'SALDO BERSIH SIAP CAIR',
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
                                  _state.ownerNetBalance,
                                ),
                                style: const TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.w800,
                                  color: VistaColors.inkOnDark,
                                  fontFeatures: VistaTextStyles.tabular,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                'Rekening: BCA •••• 4821 · a.n. ${_state.studioName}',
                                style: const TextStyle(
                                  fontSize: 12.5,
                                  color: Color(0xFFD0D5DD),
                                ),
                              ),
                              const SizedBox(height: 16),
                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton(
                                  key: const Key('owner_request_payout_button'),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: VistaColors.surface,
                                    foregroundColor: VistaColors.inkPrimary,
                                  ),
                                  onPressed: _openPayoutSheet,
                                  child: const Text('AJUKAN PENCAIRAN'),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),
                        Row(
                          children: [
                            Expanded(
                              child: Semantics(
                                header: true,
                                child: const Text(
                                  'Staf Counter',
                                  style: VistaTextStyles.sectionTitle,
                                ),
                              ),
                            ),
                            TextButton(
                              onPressed: _openAddStaffDialog,
                              child: const Text('+ Tambah'),
                            ),
                          ],
                        ),
                        const Divider(
                          height: 1,
                          color: VistaColors.borderHairline,
                        ),
                        for (final staff in _state.staffMembers) ...[
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            child: Row(
                              children: [
                                Container(
                                  width: 40,
                                  height: 40,
                                  decoration: const BoxDecoration(
                                    color: VistaColors.subtle,
                                    shape: BoxShape.circle,
                                  ),
                                  alignment: Alignment.center,
                                  child: Text(
                                    staff.name.substring(0, 1).toUpperCase(),
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w800,
                                      color: VistaColors.inkPrimary,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        staff.name,
                                        style: VistaTextStyles.cardTitle,
                                      ),
                                      Text(
                                        staff.roleDesc,
                                        style: VistaTextStyles.caption,
                                      ),
                                    ],
                                  ),
                                ),
                                const VistaStatusBadge(label: 'Aktif'),
                              ],
                            ),
                          ),
                          const Divider(
                            height: 1,
                            color: VistaColors.borderHairline,
                          ),
                        ],
                        const SizedBox(height: 22),
                        Semantics(
                          header: true,
                          child: const Text(
                            'Kebijakan Toko',
                            style: VistaTextStyles.sectionTitle,
                          ),
                        ),
                        const SizedBox(height: 10),
                        const _PolicyRow(
                          label: 'Komisi Platform VISTA',
                          value: '8% per transaksi',
                        ),
                        const _PolicyRow(
                          label: 'Auto-Lock Slot Bayar',
                          value: '15 Menit (Anti Bentrok)',
                        ),
                        const _PolicyRow(
                          label: 'Escrow Deposit',
                          value: 'Otomatis lepas pasca inspeksi',
                        ),
                      ],
                    ),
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

class _PolicyRow extends StatelessWidget {
  const _PolicyRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: VistaColors.borderHairline, width: 1),
        ),
      ),
      child: Row(
        children: [
          Expanded(child: Text(label, style: VistaTextStyles.body)),
          const SizedBox(width: 12),
          Text(
            value,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: VistaColors.inkPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

/// 35 / Transaksi & Ledger Pendapatan Owner
class OwnerTransactionsPage extends StatefulWidget {
  const OwnerTransactionsPage({super.key});

  @override
  State<OwnerTransactionsPage> createState() => _OwnerTransactionsPageState();
}

class _OwnerTransactionsPageState extends State<OwnerTransactionsPage> {
  final VistaAppState _state = VistaAppState.instance;
  int _tabIndex = 0;

  @override
  Widget build(BuildContext context) {
    final all = _state.ownerTransactions;
    final filtered = all.where((t) {
      if (_tabIndex == 1) return t.isPositive;
      if (_tabIndex == 2) return !t.isPositive;
      return true;
    }).toList();

    return Scaffold(
      backgroundColor: VistaColors.surface,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Column(
              children: [
                VistaTopBar(
                  title: 'Transaksi',
                  trailing: TextButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Laporan CSV Desember 2026 diekspor.'),
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                    },
                    child: const Text('Ekspor'),
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(24, 10, 24, 28),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Semantics(
                          header: true,
                          child: const Text(
                            'Pendapatan Bulan Ini.',
                            style: VistaTextStyles.pageTitle,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          VistaAppState.formatRupiah(
                            _state.ownerMonthlyRevenue,
                          ),
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w800,
                            color: VistaColors.accentTeal,
                            fontFeatures: VistaTextStyles.tabular,
                          ),
                        ),
                        const SizedBox(height: 14),
                        VistaUnderlineTabBar(
                          tabs: const ['Semua', 'Masuk', 'Keluar'],
                          selectedIndex: _tabIndex,
                          onSelected: (i) => setState(() => _tabIndex = i),
                        ),
                        const SizedBox(height: 8),
                        for (final tx in filtered) ...[
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        tx.title,
                                        style: VistaTextStyles.cardTitle,
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        tx.subtitle,
                                        style: VistaTextStyles.caption,
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Text(
                                  tx.amountText,
                                  style: TextStyle(
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w800,
                                    color: tx.isPositive
                                        ? VistaColors.accentTeal
                                        : VistaColors.inkPrimary,
                                    fontFeatures: VistaTextStyles.tabular,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Divider(
                            height: 1,
                            color: VistaColors.borderHairline,
                          ),
                        ],
                      ],
                    ),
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
