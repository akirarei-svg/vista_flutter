import 'package:flutter/material.dart';
import '../data/vista_app_state.dart';
import '../theme/vista_theme.dart';
import '../widgets/gear_artwork.dart';
import '../widgets/vista_chrome.dart';
import '../widgets/vista_motion.dart';

/// 39 / Counter Staf — Handover & Return QR (1:1 Figcraft Minimalism)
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
  final List<bool> _checks = <bool>[true, true, true, true];

  static const List<String> _checklistLabels = <String>[
    'Body Sony A7R V (Grade A · Mulus)',
    '2x Baterai NP-FZ100 + Charger',
    'Lensa FE 24-70mm GM II + Hood',
    'Foto kondisi awal privat (4/4)',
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

    return Scaffold(
      backgroundColor: VistaColors.surface,
      body: SafeArea(
        bottom: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Column(
              children: [
                VistaTopBar(
                  title: 'Counter Staf QR',
                  trailing: TextButton(
                    onPressed: _openUnitSwapSheet,
                    style: TextButton.styleFrom(
                      foregroundColor: VistaColors.accentTeal,
                      minimumSize: const Size(56, 48),
                    ),
                    child: const Text(
                      'SWAP',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w800,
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
                    padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Minimal Horizontal Dark QR Scan Strip (matches Figcraft 39)
                        Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: VistaColors.dark,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          clipBehavior: Clip.antiAlias,
                          child: Stack(
                            children: [
                              const Positioned(
                                right: 12,
                                top: 10,
                                child: VistaDotGrid(
                                  width: 96,
                                  height: 76,
                                  step: 14,
                                  dotColor: Color(0x44525860),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(18),
                                child: Row(
                                  children: [
                                    ExcludeSemantics(
                                      child: Container(
                                        width: 66,
                                        height: 66,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(8),
                                          border: Border.all(
                                            color: VistaColors.inkOnDark,
                                            width: 1.5,
                                          ),
                                        ),
                                        alignment: Alignment.center,
                                        child: Container(
                                          width: 50,
                                          height: 2,
                                          color: VistaColors.accentTealBright,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          const Text(
                                            'Unit Cocok ✓',
                                            style: TextStyle(
                                              fontSize: 18,
                                              fontWeight: FontWeight.w800,
                                              color: VistaColors.inkOnDark,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            '$_unitSerial · ${widget.orderCode}',
                                            style: const TextStyle(
                                              fontSize: 12,
                                              color: Color(0xFFD0D5DD),
                                              fontFeatures:
                                                  VistaTextStyles.tabular,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            '${widget.renterName} · KYC Valid (KTP)',
                                            style: const TextStyle(
                                              fontSize: 11.5,
                                              fontWeight: FontWeight.w600,
                                              color: Color(0xFF5EEAD4),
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
                        const SizedBox(height: 24),
                        Semantics(
                          header: true,
                          child: const Text(
                            'Checklist Kondisi',
                            style: VistaTextStyles.sectionTitle,
                          ),
                        ),
                        const SizedBox(height: 10),
                        for (var i = 0; i < _checklistLabels.length; i++) ...[
                          MergeSemantics(
                            child: InkWell(
                              borderRadius: BorderRadius.circular(10),
                              onTap: () =>
                                  setState(() => _checks[i] = !_checks[i]),
                              child: ConstrainedBox(
                                constraints:
                                    const BoxConstraints(minHeight: 54),
                                child: Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 8),
                                  child: Row(
                                    children: [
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
                                      const SizedBox(width: 12),
                                      Checkbox(
                                        value: _checks[i],
                                        semanticLabel: _checklistLabels[i],
                                        activeColor: i == 3
                                            ? VistaColors.accentTeal
                                            : VistaColors.dark,
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(6),
                                        ),
                                        onChanged: (v) => setState(
                                          () => _checks[i] = v ?? false,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const Divider(
                            height: 1,
                            color: VistaColors.borderHairline,
                          ),
                        ],
                        const SizedBox(height: 26),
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
      bottomNavigationBar: VistaBottomNavBar(
        currentIndex: 2,
        items: VistaBottomNavBar.ownerItems,
        onSelected: (_) => Navigator.of(context).pop(),
      ),
    );
  }
}

/// 32 / Tambah & Ubah Gear Inventaris (1:1 Figcraft Minimalism)
class OwnerAddEquipmentPage extends StatefulWidget {
  const OwnerAddEquipmentPage({super.key, this.existing});

  final StudioEquipmentUnit? existing;

  @override
  State<OwnerAddEquipmentPage> createState() => _OwnerAddEquipmentPageState();
}

class _OwnerAddEquipmentPageState extends State<OwnerAddEquipmentPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameCtrl;
  late final TextEditingController _categoryCtrl;
  late final TextEditingController _ratesCtrl;
  late final TextEditingController _depositCtrl;
  late final TextEditingController _serialCtrl;
  bool _photoSelected = false;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _nameCtrl = TextEditingController(text: e?.name ?? 'Sony Alpha 7R V');
    _categoryCtrl = TextEditingController(
      text: e?.mountAndCategory ?? 'Sony E-Mount · Mirrorless',
    );
    final r12 = VistaAppState.formatRupiah(e?.rate12h ?? 275000);
    final r24 = VistaAppState.formatRupiah(e?.rate24h ?? 450000);
    _ratesCtrl = TextEditingController(text: '$r12  /  $r24');
    _depositCtrl = TextEditingController(
      text: VistaAppState.formatRupiah(e?.deposit ?? 2000000),
    );
    _serialCtrl = TextEditingController(
      text: e != null
          ? '${e.serialPrefix}-0043 (Buffer 2 jam)'
          : 'SNY-A7RV-0043 (Buffer 2 jam)',
    );
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _categoryCtrl.dispose();
    _ratesCtrl.dispose();
    _depositCtrl.dispose();
    _serialCtrl.dispose();
    super.dispose();
  }

  int _parseAmount(String text, int fallback) {
    final digits = text.replaceAll(RegExp(r'[^0-9]'), '');
    return int.tryParse(digits) ?? fallback;
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    final parts = _ratesCtrl.text.split('/');
    final rate12 = _parseAmount(parts.first, 275000);
    final rate24 = parts.length > 1 ? _parseAmount(parts[1], 450000) : 450000;
    final deposit = _parseAmount(_depositCtrl.text, 2000000);
    final rawSerial = _serialCtrl.text.trim().split(' ').first;
    final prefix = rawSerial.contains('-00')
        ? rawSerial.substring(0, rawSerial.lastIndexOf('-'))
        : rawSerial;

    final unit = StudioEquipmentUnit(
      id: widget.existing?.id ??
          'eq-${DateTime.now().millisecondsSinceEpoch}',
      name: _nameCtrl.text.trim(),
      serialPrefix: prefix.isEmpty ? 'SNY-GEAR' : prefix.toUpperCase(),
      mountAndCategory: _categoryCtrl.text.trim(),
      rate12h: rate12,
      rate24h: rate24,
      deposit: deposit,
      availableUnits: widget.existing?.availableUnits ?? 2,
      totalUnits: widget.existing?.totalUnits ?? 2,
      artwork: widget.existing?.artwork ?? GearArtworkType.mirrorlessCamera,
    );
    VistaAppState.instance.addStudioEquipment(unit);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${unit.name} diterbitkan ke katalog studio.'),
        behavior: SnackBarBehavior.floating,
      ),
    );
    Navigator.of(context).pop();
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
                const VistaTopBar(title: 'Tambah Gear'),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Semantics(
                            header: true,
                            child: const Text(
                              'Detail Peralatan.',
                              style: VistaTextStyles.displayTitle,
                            ),
                          ),
                          const SizedBox(height: 16),
                          // Photo Upload Stage matching Figcraft 32
                          Semantics(
                            button: true,
                            label: 'Unggah Foto Produk Studio Stage',
                            child: InkWell(
                              borderRadius: BorderRadius.circular(12),
                              onTap: () => setState(
                                () => _photoSelected = !_photoSelected,
                              ),
                              child: Container(
                                width: double.infinity,
                                height: 96,
                                decoration: BoxDecoration(
                                  color: VistaColors.subtle,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                alignment: Alignment.center,
                                child: _photoSelected
                                    ? Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          GearArtwork(
                                            type: widget.existing?.artwork ??
                                                GearArtworkType
                                                    .mirrorlessCamera,
                                            size: 62,
                                          ),
                                          const SizedBox(width: 12),
                                          const Text(
                                            'Foto Studio Stage Siap ✓',
                                            style: TextStyle(
                                              fontSize: 13,
                                              fontWeight: FontWeight.w700,
                                              color: VistaColors.accentTeal,
                                            ),
                                          ),
                                        ],
                                      )
                                    : const Text(
                                        '+ Unggah Foto Produk (Studio Stage)',
                                        style: TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w700,
                                          color: VistaColors.accentTeal,
                                        ),
                                      ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 18),
                          _LabeledField(
                            label: 'Nama Produk',
                            controller: _nameCtrl,
                            hint: 'Sony Alpha 7R V',
                          ),
                          _LabeledField(
                            label: 'Mount & Kategori',
                            controller: _categoryCtrl,
                            hint: 'Sony E-Mount · Mirrorless',
                          ),
                          _LabeledField(
                            label: 'Tarif 12 Jam / 24 Jam',
                            controller: _ratesCtrl,
                            hint: 'Rp 275.000  /  Rp 450.000',
                          ),
                          _LabeledField(
                            label: 'Deposit Keamanan',
                            controller: _depositCtrl,
                            hint: 'Rp 2.000.000',
                          ),
                          _LabeledField(
                            label: 'Serial QR Unit',
                            controller: _serialCtrl,
                            hint: 'SNY-A7RV-0043 (Buffer 2 jam)',
                          ),
                          const SizedBox(height: 18),
                          VistaPressable(
                            child: SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                key: const Key('owner_save_gear_button'),
                                onPressed: _save,
                                child: const Text('TERBITKAN KE KATALOG'),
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
  });

  final String label;
  final TextEditingController controller;
  final String hint;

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
            style: const TextStyle(
              fontSize: 13.5,
              color: VistaColors.inkSecondary,
              fontFeatures: VistaTextStyles.tabular,
            ),
            decoration: InputDecoration(hintText: hint),
            validator: (v) =>
                (v?.trim().isEmpty ?? true) ? '$label wajib diisi' : null,
          ),
        ],
      ),
    );
  }
}

/// 40 / Owner — Pencairan, Staf & Kebijakan (1:1 Figcraft Minimalism)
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
                  'Ajukan Pencairan ke BCA •••• 4821',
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
        bottom: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Column(
              children: [
                const VistaTopBar(
                  title: 'Owner · Keuangan',
                  trailing: Padding(
                    padding: EdgeInsets.only(right: 12),
                    child: Text(
                      'Komisi 8%',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                        color: VistaColors.accentTeal,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(24, 14, 24, 28),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Pure White Editorial Balance Header (matches Figcraft 40)
                        const Text(
                          'Saldo Bersih Siap Cair',
                          style: VistaTextStyles.caption,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          VistaAppState.formatRupiah(_state.ownerNetBalance),
                          style: const TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.6,
                            color: VistaColors.inkPrimary,
                            fontFeatures: VistaTextStyles.tabular,
                          ),
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          'BCA •••• 4821 · Terenkripsi AES-256',
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                            color: VistaColors.accentTeal,
                            fontFeatures: VistaTextStyles.tabular,
                          ),
                        ),
                        const SizedBox(height: 18),
                        VistaPressable(
                          child: SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              key: const Key('owner_request_payout_button'),
                              onPressed: _openPayoutSheet,
                              child: const Text('AJUKAN PENCAIRAN'),
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                        const Divider(
                          height: 1,
                          color: VistaColors.borderHairline,
                        ),
                        const SizedBox(height: 18),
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
                        for (final staff in _state.staffMembers) ...[
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        staff.name,
                                        style: VistaTextStyles.cardTitle,
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        staff.roleDesc,
                                        style: VistaTextStyles.caption,
                                      ),
                                    ],
                                  ),
                                ),
                                const VistaStatusBadge(label: 'Tersedia'),
                              ],
                            ),
                          ),
                          const Divider(
                            height: 1,
                            color: VistaColors.borderHairline,
                          ),
                        ],
                        const SizedBox(height: 24),
                        Semantics(
                          header: true,
                          child: const Text(
                            'Kebijakan Toko',
                            style: VistaTextStyles.sectionTitle,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const _PolicyRow(
                          label: 'Denda Telat',
                          value: 'Rp 50rb / jam',
                        ),
                        const _PolicyRow(
                          label: 'Batal >24j / <24j',
                          value: '100% / 50%',
                        ),
                        const _PolicyRow(
                          label: 'Batas No-Show',
                          value: '2 jam',
                        ),
                        _PolicyRow(
                          label: 'WhatsApp',
                          value: _state.studioWhatsapp.replaceAll(' ', '-').replaceFirst('+62-', '+62 '),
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
      bottomNavigationBar: VistaBottomNavBar(
        currentIndex: 3,
        items: VistaBottomNavBar.ownerItems,
        onSelected: (_) => Navigator.of(context).pop(),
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
              fontFeatures: VistaTextStyles.tabular,
            ),
          ),
        ],
      ),
    );
  }
}

/// 35 / Transaksi & Ledger Pendapatan Owner (1:1 Figcraft Minimalism)
class OwnerTransactionsPage extends StatelessWidget {
  const OwnerTransactionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final state = VistaAppState.instance;
    final txs = state.ownerTransactions;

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
                    padding: const EdgeInsets.fromLTRB(24, 14, 24, 28),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Pendapatan Bulan Ini',
                          style: VistaTextStyles.caption,
                        ),
                        const SizedBox(height: 6),
                        Semantics(
                          header: true,
                          child: Text(
                            VistaAppState.formatRupiah(
                              state.ownerMonthlyRevenue,
                            ),
                            style: const TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.6,
                              color: VistaColors.inkPrimary,
                              fontFeatures: VistaTextStyles.tabular,
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        const Divider(
                          height: 1.2,
                          thickness: 1.2,
                          color: VistaColors.dark,
                        ),
                        const SizedBox(height: 4),
                        for (final tx in txs) ...[
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 16),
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
                                      const SizedBox(height: 3),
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
                                        : (tx.title.startsWith('Komisi')
                                            ? VistaColors.inkSecondary
                                            : VistaColors.inkPrimary),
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
