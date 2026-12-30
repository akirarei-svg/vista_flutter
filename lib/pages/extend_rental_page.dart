import 'package:flutter/material.dart';
import '../theme/vista_theme.dart';
import '../widgets/vista_chrome.dart';
import '../widgets/vista_motion.dart';
import 'rentals_view.dart';

class ExtendRentalPage extends StatefulWidget {
  const ExtendRentalPage({
    super.key,
    required this.order,
  });

  final RentalOrderItem order;

  @override
  State<ExtendRentalPage> createState() => _ExtendRentalPageState();
}

class _ExtendRentalPageState extends State<ExtendRentalPage> {
  int _selectedDays = 2;

  static const List<({int days, String title, String shortPrice})> _options = [
    (days: 1, title: '+1 Hari', shortPrice: 'Rp 450rb'),
    (days: 2, title: '+2 Hari', shortPrice: 'Rp 900rb'),
    (days: 3, title: '+3 Hari', shortPrice: 'Rp 1,35jt'),
  ];

  String _formatRupiah(int amount) {
    final s = amount.toString();
    final buf = StringBuffer();
    for (var i = 0; i < s.length; i++) {
      final revIndex = s.length - i;
      if (i > 0 && revIndex % 3 == 0) buf.write('.');
      buf.write(s[i]);
    }
    return 'Rp $buf';
  }

  @override
  Widget build(BuildContext context) {
    final newDay = 14 + _selectedDays;
    final totalCost = widget.order.dailyRate * _selectedDays;

    return Scaffold(
      backgroundColor: VistaColors.surface,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: Column(
              children: [
                const VistaTopBar(title: 'Perpanjangan'),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(24, 14, 24, 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Semantics(
                          header: true,
                          child: const Text(
                            'Perpanjang sewa.',
                            style: VistaTextStyles.displayTitle,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          '${widget.order.gearName} · Jadwal saat ini s/d 14 Des 10.00',
                          style: VistaTextStyles.caption,
                        ),
                        const SizedBox(height: 22),
                        // 3 Duration Option Cards
                        Row(
                          children: _options.map((opt) {
                            final active = opt.days == _selectedDays;
                            final isLast = opt.days == _options.last.days;
                            return Expanded(
                              child: Padding(
                                padding: EdgeInsets.only(right: isLast ? 0 : 10),
                                child: Semantics(
                                  button: true,
                                  selected: active,
                                  label: '${opt.title}, ${opt.shortPrice}',
                                  child: Material(
                                    color: active
                                        ? VistaColors.dark
                                        : VistaColors.cardFill,
                                    borderRadius: BorderRadius.circular(12),
                                    child: InkWell(
                                      key: Key('extend_days_${opt.days}'),
                                      borderRadius: BorderRadius.circular(12),
                                      onTap: () => setState(
                                        () => _selectedDays = opt.days,
                                      ),
                                      child: ConstrainedBox(
                                        constraints: const BoxConstraints(
                                          minHeight: 74,
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 8,
                                            vertical: 14,
                                          ),
                                          child: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Text(
                                                opt.title,
                                                style: TextStyle(
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w800,
                                                  color: active
                                                      ? VistaColors.inkOnDark
                                                      : VistaColors.inkPrimary,
                                                ),
                                              ),
                                              const SizedBox(height: 4),
                                              Text(
                                                opt.shortPrice,
                                                style: TextStyle(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w600,
                                                  color: active
                                                      ? const Color(0xFFD1D5DB)
                                                      : VistaColors
                                                          .inkSecondary,
                                                  fontFeatures:
                                                      VistaTextStyles.tabular,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 24),
                        const Divider(
                          height: 1,
                          color: VistaColors.borderHairline,
                        ),
                        _SummaryRow(
                          label: 'Jadwal Baru',
                          value: '$newDay Des 10.00',
                        ),
                        const _SummaryRow(
                          label: 'Cek Stok Unit',
                          value: 'Tersedia (Bebas bentrok)',
                          valueColor: VistaColors.accentTeal,
                        ),
                        _SummaryRow(
                          label: 'Tambahan Biaya',
                          value: _formatRupiah(totalCost),
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 8, 24, 20),
                  child: VistaPressable(
                    child: SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        key: const Key('submit_extend_button'),
                        onPressed: () {
                          Navigator.of(context).pop();
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                'Perpanjangan +$_selectedDays hari diajukan ($newDay Des 10.00).',
                              ),
                              behavior: SnackBarBehavior.floating,
                            ),
                          );
                        },
                        child: const Text('AJUKAN PERPANJANGAN'),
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

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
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
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: VistaColors.borderHairline, width: 1),
        ),
      ),
      child: Row(
        children: [
          Text(label, style: VistaTextStyles.caption),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: TextStyle(
                fontSize: 13.5,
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
