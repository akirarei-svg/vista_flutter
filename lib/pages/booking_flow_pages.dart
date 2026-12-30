import 'package:flutter/material.dart';
import '../data/mock_catalog.dart';
import '../data/vista_app_state.dart';
import '../theme/vista_theme.dart';
import '../widgets/gear_artwork.dart';
import '../widgets/vista_chrome.dart';
import '../widgets/vista_motion.dart';
import 'home_page.dart';
import 'qr_pass_page.dart';
import 'rentals_view.dart';
import 'renter_account_pages.dart';

/// 37 / Keranjang · 1 Toko & Bundling
class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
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

  @override
  Widget build(BuildContext context) {
    final items = _state.cart;

    return Scaffold(
      backgroundColor: VistaColors.surface,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Column(
              children: [
                const VistaTopBar(
                  title: 'Keranjang · 1 Toko',
                  trailing: Padding(
                    padding: EdgeInsets.only(right: 12),
                    child: Text(
                      '24 Jam',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                        color: VistaColors.accentTeal,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: items.isEmpty
                      ? Center(
                          child: Padding(
                            padding: const EdgeInsets.all(24),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.shopping_bag_outlined,
                                  size: 38,
                                  color: VistaColors.inkSecondary,
                                ),
                                const SizedBox(height: 10),
                                const Text(
                                  'Tas sewa masih kosong.',
                                  style: VistaTextStyles.sectionTitle,
                                ),
                                const SizedBox(height: 14),
                                ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    minimumSize: const Size(180, 48),
                                  ),
                                  onPressed: () => Navigator.of(context).pop(),
                                  child: const Text('JELAJAHI KATALOG'),
                                ),
                              ],
                            ),
                          ),
                        )
                      : SingleChildScrollView(
                          padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'KinoLens Studio',
                                style: VistaTextStyles.pageTitle,
                              ),
                              const SizedBox(height: 4),
                              const Text(
                                '26 Des 10.00 – 27 Des 10.00 · Ambil di Toko',
                                style: VistaTextStyles.caption,
                              ),
                              const Divider(
                                height: 28,
                                color: VistaColors.borderHairline,
                              ),
                              for (final entry in items) ...[
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      width: 68,
                                      height: 68,
                                      decoration: BoxDecoration(
                                        color: VistaColors.cardFill,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Center(
                                        child: GearArtwork(
                                          type: entry.gear.artwork,
                                          size: 56,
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
                                            entry.gear.name,
                                            style: VistaTextStyles.cardTitle,
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            entry.discountPercent > 0
                                                ? '${entry.gear.mountTag} · Diskon Kit -${entry.discountPercent}%'
                                                : '${entry.gear.mountTag} · ${entry.qty} unit',
                                            style: VistaTextStyles.caption,
                                          ),
                                          const SizedBox(height: 8),
                                          Row(
                                            children: [
                                              Expanded(
                                                child: Text(
                                                  VistaAppState.formatRupiah(
                                                    entry.subtotal,
                                                  ),
                                                  style: VistaTextStyles.price,
                                                ),
                                              ),
                                              _QtyStepper(
                                                qty: entry.qty,
                                                onDecrement: () =>
                                                    _state.updateCartQty(
                                                  entry.gear.id,
                                                  -1,
                                                ),
                                                onIncrement: () =>
                                                    _state.updateCartQty(
                                                  entry.gear.id,
                                                  1,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                const Divider(
                                  height: 28,
                                  color: VistaColors.borderHairline,
                                ),
                              ],
                              const Text(
                                'Tambahan Cepat (E-Mount)',
                                style: VistaTextStyles.sectionTitle,
                              ),
                              const SizedBox(height: 8),
                              InkWell(
                                borderRadius: BorderRadius.circular(10),
                                onTap: _state.toggleBatteryAddon,
                                child: ConstrainedBox(
                                  constraints:
                                      const BoxConstraints(minHeight: 54),
                                  child: Row(
                                    children: [
                                      const Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'Baterai NP-FZ100 + SD 128GB',
                                              style: TextStyle(
                                                fontSize: 13.5,
                                                fontWeight: FontWeight.w600,
                                                color: VistaColors.inkPrimary,
                                              ),
                                            ),
                                            Text(
                                              '+Rp 65.000 / 24 jam',
                                              style: TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.w600,
                                                color: VistaColors.accentTeal,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Container(
                                        width: 26,
                                        height: 26,
                                        decoration: BoxDecoration(
                                          color: _state.cartBatteryAddon
                                              ? VistaColors.accentTeal
                                              : VistaColors.dark,
                                          borderRadius:
                                              BorderRadius.circular(7),
                                        ),
                                        child: Icon(
                                          _state.cartBatteryAddon
                                              ? Icons.check_rounded
                                              : Icons.add_rounded,
                                          size: 16,
                                          color: VistaColors.inkOnDark,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const Divider(
                                height: 28,
                                color: VistaColors.borderHairline,
                              ),
                              _SummaryLine(
                                label: 'Subtotal Sewa',
                                value: VistaAppState.formatRupiah(
                                  _state.cartSubtotal,
                                ),
                              ),
                              if (_state.cartBundleDiscount > 0)
                                _SummaryLine(
                                  label: 'Diskon Bundling',
                                  value:
                                      '-${VistaAppState.formatRupiah(_state.cartBundleDiscount)}',
                                  valueColor: VistaColors.accentTeal,
                                ),
                              _SummaryLine(
                                label: 'Deposit Keamanan',
                                value: VistaAppState.formatRupiah(
                                  _state.cartDeposit,
                                ),
                              ),
                              _SummaryLine(
                                label: 'Status KYC',
                                value: '${_state.kycStatus} ✓',
                                valueColor: VistaColors.accentTeal,
                              ),
                              const Divider(
                                height: 24,
                                color: VistaColors.dark,
                              ),
                              Row(
                                children: [
                                  const Text(
                                    'Total Bayar',
                                    style: VistaTextStyles.cardTitle,
                                  ),
                                  const Spacer(),
                                  Text(
                                    VistaAppState.formatRupiah(
                                      _state.cartGrandTotal,
                                    ),
                                    style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w800,
                                      color: VistaColors.inkPrimary,
                                      fontFeatures: VistaTextStyles.tabular,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                ),
                if (items.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 8, 24, 18),
                    child: SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        key: const Key('cart_checkout_button'),
                        onPressed: () {
                          Navigator.of(context).push(
                            VistaPageRoute<void>(
                              builder: (_) => PaymentCheckoutPage(
                                itemTitle: items.first.gear.name,
                                totalAmount: _state.cartGrandTotal,
                                depositAmount: _state.cartDeposit,
                              ),
                            ),
                          );
                        },
                        child: const Text('LANJUT PEMBAYARAN'),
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

class _QtyStepper extends StatelessWidget {
  const _QtyStepper({
    required this.qty,
    required this.onDecrement,
    required this.onIncrement,
  });

  final int qty;
  final VoidCallback onDecrement;
  final VoidCallback onIncrement;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          tooltip: 'Kurangi jumlah',
          onPressed: onDecrement,
          icon: const Icon(Icons.remove_rounded, size: 18),
        ),
        Text(
          '$qty',
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            fontFeatures: VistaTextStyles.tabular,
          ),
        ),
        IconButton(
          tooltip: 'Tambah jumlah',
          onPressed: onIncrement,
          icon: const Icon(Icons.add_rounded, size: 18),
        ),
      ],
    );
  }
}

/// 17 / Booking Step 1 - Date & Qty
class BookingSchedulePage extends StatefulWidget {
  const BookingSchedulePage({
    super.key,
    required this.gear,
  });

  final GearItem gear;

  @override
  State<BookingSchedulePage> createState() => _BookingSchedulePageState();
}

class _BookingSchedulePageState extends State<BookingSchedulePage> {
  static const Set<int> _busyDays = <int>{18, 19};
  int _startDay = 11;
  int _endDay = 14;
  int _qty = 1;

  int get _days => (_endDay - _startDay).clamp(1, 14);
  int get _estimate => widget.gear.dailyPrice * _days * _qty;

  void _tapDay(int day) {
    if (_busyDays.contains(day)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Tanggal 18–19 Des sudah dipesan (anti bentrok).'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }
    setState(() {
      if (day <= _startDay) {
        _startDay = day;
        if (_endDay <= _startDay) _endDay = _startDay + 1;
      } else {
        // Prevent crossing busy days
        if (_startDay < 18 && day >= 18) {
          _startDay = day;
          _endDay = day + 1;
        } else {
          _endDay = day;
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    const weeks = [
      [6, 7, 8, 9, 10, 11, 12],
      [13, 14, 15, 16, 17, 18, 19],
      [20, 21, 22, 23, 24, 25, 26],
    ];

    return Scaffold(
      backgroundColor: VistaColors.surface,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: Column(
              children: [
                const VistaTopBar(title: 'Step 1/3 · Jadwal'),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(24, 10, 24, 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Semantics(
                          header: true,
                          child: const Text(
                            'Pilih tanggal sewa.',
                            style: VistaTextStyles.displayTitle,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          '${widget.gear.name} · ${widget.gear.priceShort} / 24 jam',
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: VistaColors.accentTeal,
                          ),
                        ),
                        const Divider(
                          height: 28,
                          color: VistaColors.borderHairline,
                        ),
                        const Row(
                          children: [
                            Text(
                              'Desember 2026',
                              style: VistaTextStyles.sectionTitle,
                            ),
                            Spacer(),
                            Text('‹   ›', style: VistaTextStyles.body),
                          ],
                        ),
                        const SizedBox(height: 14),
                        Row(
                          children: const ['M', 'S', 'S', 'R', 'K', 'J', 'S']
                              .map(
                                (d) => Expanded(
                                  child: Text(
                                    d,
                                    textAlign: TextAlign.center,
                                    style: VistaTextStyles.caption,
                                  ),
                                ),
                              )
                              .toList(),
                        ),
                        const SizedBox(height: 8),
                        for (final week in weeks)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 6),
                            child: Row(
                              children: week.map((dv) {
                                final isEnd = dv == _startDay || dv == _endDay;
                                final isMid = dv > _startDay && dv < _endDay;
                                final isBusy = _busyDays.contains(dv);
                                return Expanded(
                                  child: InkWell(
                                    borderRadius: BorderRadius.circular(8),
                                    onTap: () => _tapDay(dv),
                                    child: Container(
                                      height: 48,
                                      margin: const EdgeInsets.symmetric(
                                        horizontal: 2,
                                      ),
                                      decoration: BoxDecoration(
                                        color: isEnd
                                            ? VistaColors.dark
                                            : (isMid
                                                ? VistaColors.accentTealTint
                                                : Colors.transparent),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      alignment: Alignment.center,
                                      child: Text(
                                        '$dv',
                                        style: TextStyle(
                                          fontSize: 13.5,
                                          fontWeight: isEnd
                                              ? FontWeight.w800
                                              : FontWeight.w500,
                                          color: isEnd
                                              ? VistaColors.inkOnDark
                                              : (isBusy
                                                  ? VistaColors.dangerInk
                                                  : VistaColors.inkPrimary),
                                          fontFeatures: VistaTextStyles.tabular,
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                          ),
                        const SizedBox(height: 10),
                        Text(
                          'Merah (18–19) sudah dipesan · Terpilih: $_startDay–$_endDay Des ($_days hari)',
                          style: VistaTextStyles.caption,
                        ),
                        const Divider(
                          height: 28,
                          color: VistaColors.borderHairline,
                        ),
                        Row(
                          children: [
                            const Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Jumlah Unit',
                                    style: VistaTextStyles.cardTitle,
                                  ),
                                  Text(
                                    'Tersedia 2 unit pada jadwal ini',
                                    style: VistaTextStyles.caption,
                                  ),
                                ],
                              ),
                            ),
                            _QtyStepper(
                              qty: _qty,
                              onDecrement: () {
                                if (_qty > 1) setState(() => _qty -= 1);
                              },
                              onIncrement: () {
                                if (_qty < 2) setState(() => _qty += 1);
                              },
                            ),
                          ],
                        ),
                        const Divider(
                          height: 28,
                          color: VistaColors.borderHairline,
                        ),
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                'Estimasi Sewa ($_days hari)',
                                style: VistaTextStyles.body,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Text(
                              VistaAppState.formatRupiah(_estimate),
                              style: const TextStyle(
                                fontSize: 19,
                                fontWeight: FontWeight.w800,
                                color: VistaColors.inkPrimary,
                                fontFeatures: VistaTextStyles.tabular,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 8, 24, 18),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      key: const Key('booking_step1_next'),
                      onPressed: () {
                        Navigator.of(context).push(
                          VistaPageRoute<void>(
                            builder: (_) => BookingSummaryPage(
                              gear: widget.gear,
                              startDay: _startDay,
                              endDay: _endDay,
                              qty: _qty,
                            ),
                          ),
                        );
                      },
                      child: const Text('NEXT STEP'),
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

/// 18 / Booking Step 2 - Delivery & Summary
class BookingSummaryPage extends StatelessWidget {
  const BookingSummaryPage({
    super.key,
    required this.gear,
    required this.startDay,
    required this.endDay,
    required this.qty,
  });

  final GearItem gear;
  final int startDay;
  final int endDay;
  final int qty;

  @override
  Widget build(BuildContext context) {
    final days = (endDay - startDay).clamp(1, 14);
    final rentFee = gear.dailyPrice * days * qty;
    const deposit = 2000000;
    const serviceFee = 60000;
    final total = rentFee + deposit + serviceFee;
    final kycOk = VistaAppState.instance.kycStatus == 'Terverifikasi';

    return Scaffold(
      backgroundColor: VistaColors.surface,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: Column(
              children: [
                const VistaTopBar(title: 'Step 2/3 · Ringkasan'),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(24, 10, 24, 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Semantics(
                          header: true,
                          child: const Text(
                            'Ringkasan sewa.',
                            style: VistaTextStyles.displayTitle,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Ambil Langsung di Toko',
                                    style: VistaTextStyles.cardTitle,
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    '${gear.storeName} · Yogyakarta (Gratis · Scan QR)',
                                    style: VistaTextStyles.caption,
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              width: 26,
                              height: 26,
                              decoration: BoxDecoration(
                                color: VistaColors.accentTeal,
                                borderRadius: BorderRadius.circular(7),
                              ),
                              child: const Icon(
                                Icons.check_rounded,
                                size: 16,
                                color: VistaColors.inkOnDark,
                              ),
                            ),
                          ],
                        ),
                        const Divider(
                          height: 28,
                          color: VistaColors.borderHairline,
                        ),
                        _SummaryLine(
                          label: 'Peralatan',
                          value: '${gear.name} (${qty}x)',
                        ),
                        _SummaryLine(
                          label: 'Jadwal',
                          value: '$startDay Des 10.00 – $endDay Des 10.00',
                        ),
                        _SummaryLine(
                          label: 'Biaya Sewa ($days hari)',
                          value: VistaAppState.formatRupiah(rentFee),
                        ),
                        _SummaryLine(
                          label: 'Deposit Keamanan',
                          value: VistaAppState.formatRupiah(deposit),
                        ),
                        _SummaryLine(
                          label: 'Biaya Layanan',
                          value: VistaAppState.formatRupiah(serviceFee),
                        ),
                        InkWell(
                          onTap: () {
                            Navigator.of(context).push(
                              VistaPageRoute<void>(
                                builder: (_) => const KycPage(),
                              ),
                            );
                          },
                          child: _SummaryLine(
                            label: 'Status KYC',
                            value: kycOk ? 'Disetujui ✓' : 'Lengkapi KYC ›',
                            valueColor: kycOk
                                ? VistaColors.accentTeal
                                : VistaColors.warningInk,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            const Expanded(
                              child: Text(
                                'Total Tagihan',
                                style: VistaTextStyles.cardTitle,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Text(
                              VistaAppState.formatRupiah(total),
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                                color: VistaColors.inkPrimary,
                                fontFeatures: VistaTextStyles.tabular,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          'Batal >24 jam refund 100%. Deposit kembali penuh saat barang kembali aman.',
                          style: VistaTextStyles.caption,
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 8, 24, 18),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      key: const Key('booking_step2_next'),
                      onPressed: () {
                        Navigator.of(context).push(
                          VistaPageRoute<void>(
                            builder: (_) => PaymentCheckoutPage(
                              itemTitle: gear.name,
                              totalAmount: total,
                              depositAmount: deposit,
                            ),
                          ),
                        );
                      },
                      child: const Text('NEXT STEP · BAYAR'),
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

/// 19 & 38 / Payment Checkout (Timer 15m & Tunai)
class PaymentCheckoutPage extends StatefulWidget {
  const PaymentCheckoutPage({
    super.key,
    required this.itemTitle,
    required this.totalAmount,
    required this.depositAmount,
  });

  final String itemTitle;
  final int totalAmount;
  final int depositAmount;

  @override
  State<PaymentCheckoutPage> createState() => _PaymentCheckoutPageState();
}

class _PaymentCheckoutPageState extends State<PaymentCheckoutPage> {
  int _selectedMethod = 0;

  static const _methods = [
    (
      title: 'QRIS Instan',
      desc: 'Verifikasi otomatis · Bebas biaya',
    ),
    (
      title: 'Virtual Account (BCA / Mandiri)',
      desc: 'Kode VA aktif 15 menit',
    ),
    (
      title: 'e-Wallet (GoPay / OVO / DANA)',
      desc: 'Konfirmasi real-time',
    ),
    (
      title: 'Bayar Tunai di Counter Toko',
      desc: 'Khusus KYC Disetujui · DP 0%',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final totalText = VistaAppState.formatRupiah(widget.totalAmount);

    return Scaffold(
      backgroundColor: VistaColors.surface,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: Column(
              children: [
                const VistaTopBar(
                  title: 'Step 3/3 · Bayar',
                  trailing: Padding(
                    padding: EdgeInsets.only(right: 12),
                    child: Text(
                      '14:32',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                        color: VistaColors.warningInk,
                        fontFeatures: VistaTextStyles.tabular,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(24, 10, 24, 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Total Tagihan + Deposit',
                          style: VistaTextStyles.caption,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          totalText,
                          style: const TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.w800,
                            color: VistaColors.inkPrimary,
                            fontFeatures: VistaTextStyles.tabular,
                          ),
                        ),
                        const SizedBox(height: 10),
                        const VistaStatusBadge(
                          label: 'Slot terkunci 14:32 · Anti bentrok',
                          backgroundColor: VistaColors.warningBg,
                          textColor: VistaColors.warningInk,
                        ),
                        const Divider(
                          height: 28,
                          color: VistaColors.borderHairline,
                        ),
                        for (var i = 0; i < _methods.length; i++) ...[
                          InkWell(
                            borderRadius: BorderRadius.circular(10),
                            onTap: () => setState(() => _selectedMethod = i),
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(minHeight: 68),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          _methods[i].title,
                                          style: VistaTextStyles.cardTitle,
                                        ),
                                        const SizedBox(height: 2),
                                        Text(
                                          _methods[i].desc,
                                          style: VistaTextStyles.caption,
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Container(
                                    width: 26,
                                    height: 26,
                                    decoration: BoxDecoration(
                                      color: _selectedMethod == i
                                          ? VistaColors.accentTeal
                                          : VistaColors.subtle,
                                      borderRadius: BorderRadius.circular(7),
                                      border: _selectedMethod == i
                                          ? null
                                          : Border.all(
                                              color: VistaColors.borderHairline,
                                            ),
                                    ),
                                    child: _selectedMethod == i
                                        ? const Icon(
                                            Icons.check_rounded,
                                            size: 16,
                                            color: VistaColors.inkOnDark,
                                          )
                                        : null,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const Divider(
                            height: 1,
                            color: VistaColors.borderHairline,
                          ),
                        ],
                        const SizedBox(height: 16),
                        Text(
                          'Deposit ${VistaAppState.formatRupiah(widget.depositAmount)} ditahan aman dan dikembalikan penuh saat barang kembali sesuai kondisi.',
                          style: VistaTextStyles.caption,
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 8, 24, 18),
                  child: Column(
                    children: [
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          key: const Key('pay_now_button'),
                          onPressed: () {
                            Navigator.of(context).push(
                              VistaPageRoute<void>(
                                builder: (_) => PaymentStatusPage(
                                  mode: PaymentStatusMode.success,
                                  totalText: totalText,
                                  itemTitle: widget.itemTitle,
                                ),
                              ),
                            );
                          },
                          child: Text('BAYAR $totalText'),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: VistaColors.warningBg,
                                foregroundColor: VistaColors.warningInk,
                                minimumSize: const Size(0, 48),
                                textStyle: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              onPressed: () {
                                Navigator.of(context).push(
                                  VistaPageRoute<void>(
                                    builder: (_) => PaymentStatusPage(
                                      mode: PaymentStatusMode.pending,
                                      totalText: totalText,
                                      itemTitle: widget.itemTitle,
                                    ),
                                  ),
                                );
                              },
                              child: const Text('Status Menunggu'),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: VistaColors.dangerBg,
                                foregroundColor: VistaColors.dangerInk,
                                minimumSize: const Size(0, 48),
                                textStyle: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              onPressed: () {
                                Navigator.of(context).push(
                                  VistaPageRoute<void>(
                                    builder: (_) => PaymentStatusPage(
                                      mode: PaymentStatusMode.failed,
                                      totalText: totalText,
                                      itemTitle: widget.itemTitle,
                                    ),
                                  ),
                                );
                              },
                              child: const Text('Status Gagal'),
                            ),
                          ),
                        ],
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

enum PaymentStatusMode { success, pending, failed }

/// 20–22 / Payment Status (Success / Pending QRIS / Failed)
class PaymentStatusPage extends StatelessWidget {
  const PaymentStatusPage({
    super.key,
    required this.mode,
    required this.totalText,
    required this.itemTitle,
  });

  final PaymentStatusMode mode;
  final String totalText;
  final String itemTitle;

  @override
  Widget build(BuildContext context) {
    if (mode == PaymentStatusMode.pending) {
      return Scaffold(
        backgroundColor: VistaColors.surface,
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: Column(
                children: [
                  const VistaTopBar(
                    title: 'Menunggu Bayar',
                    trailing: Padding(
                      padding: EdgeInsets.only(right: 12),
                      child: Text(
                        '14:32',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                          color: VistaColors.warningInk,
                          fontFeatures: VistaTextStyles.tabular,
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
                      child: Column(
                        children: [
                          const Text(
                            'Scan QRIS.',
                            style: VistaTextStyles.displayTitle,
                          ),
                          const SizedBox(height: 10),
                          const VistaStatusBadge(
                            label: 'Kunci Slot 14 Menit',
                            backgroundColor: VistaColors.warningBg,
                            textColor: VistaColors.warningInk,
                          ),
                          const SizedBox(height: 24),
                          Container(
                            width: 170,
                            height: 170,
                            decoration: BoxDecoration(
                              color: VistaColors.surface,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: VistaColors.borderHairline,
                              ),
                            ),
                            child: const Center(
                              child: Icon(
                                Icons.qr_code_2_rounded,
                                size: 120,
                                color: VistaColors.inkPrimary,
                              ),
                            ),
                          ),
                          const Divider(
                            height: 36,
                            color: VistaColors.borderHairline,
                          ),
                          _SummaryLine(label: 'Total Bayar', value: totalText),
                          const _SummaryLine(
                            label: 'Nomor VA BCA',
                            value: '8801 0812 3456 78',
                            valueColor: VistaColors.accentTeal,
                          ),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 8, 24, 20),
                    child: SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.of(context).pushReplacement(
                            VistaPageRoute<void>(
                              builder: (_) => PaymentStatusPage(
                                mode: PaymentStatusMode.success,
                                totalText: totalText,
                                itemTitle: itemTitle,
                              ),
                            ),
                          );
                        },
                        child: const Text('SAYA SUDAH BAYAR · CEK'),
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

    final isSuccess = mode == PaymentStatusMode.success;

    return Scaffold(
      backgroundColor: VistaColors.surface,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(28, 32, 28, 24),
              child: Column(
                children: [
                  const Spacer(),
                  SizedBox(
                    width: 240,
                    height: 240,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Container(
                          width: 220,
                          height: 220,
                          decoration: BoxDecoration(
                            color: isSuccess
                                ? VistaColors.accentTealTint
                                : VistaColors.dangerBg,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const Positioned(
                          top: 16,
                          left: 16,
                          child: VistaDotGrid(width: 120, height: 100),
                        ),
                        Container(
                          width: 78,
                          height: 78,
                          decoration: BoxDecoration(
                            color: isSuccess
                                ? VistaColors.accentTeal
                                : VistaColors.dark,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            isSuccess
                                ? Icons.check_rounded
                                : Icons.close_rounded,
                            size: 38,
                            color: VistaColors.inkOnDark,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    isSuccess
                        ? 'Pembayaran\nBerhasil.'
                        : 'Pembayaran\nBelum Berhasil.',
                    textAlign: TextAlign.center,
                    style: VistaTextStyles.displayTitle,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    isSuccess
                        ? '#VST-2409 terkonfirmasi · $totalText\nPass QR pengambilan siap digunakan.'
                        : 'Saldo kurang atau sesi pembayaran habis.\nSlot unit dilepas otomatis jika melewati 15 menit.',
                    textAlign: TextAlign.center,
                    style: VistaTextStyles.body,
                  ),
                  const Spacer(),
                  if (isSuccess) ...[
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        key: const Key('payment_success_qr'),
                        onPressed: () {
                          Navigator.of(context).pushReplacement(
                            VistaPageRoute<void>(
                              builder: (_) => const QrPassPage(
                                order: RentalOrderItem(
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
                              ),
                            ),
                          );
                        },
                        child: const Text('LIHAT PASS QR'),
                      ),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: () {
                          Navigator.of(context).pushAndRemoveUntil(
                            VistaPageRoute<void>(
                              builder: (_) => const HomePage(),
                            ),
                            (_) => false,
                          );
                        },
                        child: const Text('Kembali ke Beranda'),
                      ),
                    ),
                  ] else
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: const Text('COBA BAYAR ULANG'),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SummaryLine extends StatelessWidget {
  const _SummaryLine({
    required this.label,
    required this.value,
    this.valueColor = VistaColors.inkPrimary,
  });

  final String label;
  final String value;
  final Color valueColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: VistaColors.borderHairline),
        ),
      ),
      child: Row(
        children: [
          Text(label, style: VistaTextStyles.caption),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: valueColor,
                fontFeatures: VistaTextStyles.tabular,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
