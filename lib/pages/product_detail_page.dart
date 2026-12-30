import 'package:flutter/material.dart';
import '../data/mock_catalog.dart';
import '../data/vista_app_state.dart';
import '../theme/vista_theme.dart';
import '../widgets/gear_artwork.dart';
import '../widgets/vista_chrome.dart';
import '../widgets/vista_motion.dart';
import 'booking_flow_pages.dart';
import 'renter_account_pages.dart';

class ProductDetailPage extends StatefulWidget {
  const ProductDetailPage({
    super.key,
    required this.gear,
  });

  final GearItem gear;

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  bool _is24Hours = true;
  bool _addonLens = true;
  bool _addonBattery = false;

  int get _basePrice {
    return _is24Hours
        ? widget.gear.dailyPrice
        : (widget.gear.dailyPrice * 0.61).round();
  }

  int get _addonsPrice {
    var total = 0;
    if (_addonLens) total += _is24Hours ? 240000 : 150000;
    if (_addonBattery) total += _is24Hours ? 40000 : 25000;
    return total;
  }

  int get _totalPrice => _basePrice + _addonsPrice;

  String _shortRupiah(int amount) {
    if (amount >= 1000000) {
      return 'Rp ${(amount / 1000000).toStringAsFixed(2).replaceAll('.', ',')}jt';
    }
    return 'Rp ${(amount / 1000).round()}rb';
  }

  @override
  Widget build(BuildContext context) {
    final g = widget.gear;
    final price12 = (g.dailyPrice * 0.61).round();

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
                  title: 'Detail Peralatan',
                  trailing: Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: Text(
                      g.mountTag,
                      style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: VistaColors.inkSecondary,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Photo pedestal
                        Container(
                          width: double.infinity,
                          height: 206,
                          decoration: BoxDecoration(
                            color: VistaColors.cardFill,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Stack(
                            children: [
                              Center(
                                child: GearArtwork(type: g.artwork, size: 148),
                              ),
                              const Positioned(
                                top: 14,
                                left: 14,
                                child: VistaStatusBadge(label: 'Tersedia'),
                              ),
                              Positioned(
                                top: 14,
                                right: 14,
                                child: VistaStatusBadge(
                                  label: g.category.label,
                                  backgroundColor: VistaColors.surface,
                                  textColor: VistaColors.inkSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 18),
                        Semantics(
                          header: true,
                          child: Text(
                            g.name,
                            style: VistaTextStyles.pageTitle,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(g.specs, style: VistaTextStyles.caption),
                        const SizedBox(height: 18),
                        // 12 Jam vs 24 Jam package selector
                        Row(
                          children: [
                            Expanded(
                              child: _DurationCard(
                                key: const Key('pkg_12h'),
                                label: 'Paket 12 Jam',
                                price: VistaAppState.formatRupiah(price12),
                                selected: !_is24Hours,
                                onTap: () => setState(() => _is24Hours = false),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _DurationCard(
                                key: const Key('pkg_24h'),
                                label: 'Paket 24 Jam',
                                price: VistaAppState.formatRupiah(g.dailyPrice),
                                selected: _is24Hours,
                                onTap: () => setState(() => _is24Hours = true),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        const Divider(
                          height: 1,
                          color: VistaColors.borderHairline,
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'Aksesori Kompatibel',
                          style: VistaTextStyles.sectionTitle,
                        ),
                        const SizedBox(height: 8),
                        _AddonCheckRow(
                          title: 'FE 24-70mm GM II · +Rp 240rb/24j',
                          subtitle: 'E-Mount',
                          checked: _addonLens,
                          onTap: () => setState(() => _addonLens = !_addonLens),
                        ),
                        _AddonCheckRow(
                          title: 'Baterai NP-FZ100 · +Rp 40rb/24j',
                          subtitle: 'Aksesori',
                          checked: _addonBattery,
                          onTap: () =>
                              setState(() => _addonBattery = !_addonBattery),
                        ),
                        const SizedBox(height: 12),
                        const Divider(
                          height: 1,
                          color: VistaColors.borderHairline,
                        ),
                        const SizedBox(height: 14),
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    g.storeName,
                                    style: VistaTextStyles.cardTitle,
                                  ),
                                  const SizedBox(height: 2),
                                  const Text(
                                    'Deposit Rp 2jt (Kembali penuh) · Yogyakarta',
                                    style: VistaTextStyles.caption,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            TextButton(
                              onPressed: () {
                                Navigator.of(context).push(
                                  VistaPageRoute<void>(
                                    builder: (_) =>
                                        ChatPage(storeName: g.storeName),
                                  ),
                                );
                              },
                              style: TextButton.styleFrom(
                                backgroundColor: VistaColors.accentTealTint,
                                foregroundColor: VistaColors.accentTealDeep,
                                minimumSize: const Size(76, 48),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              child: const Text(
                                'WA TOKO',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                // Minimal Bottom Action Bar
                Container(
                  decoration: const BoxDecoration(
                    color: VistaColors.surface,
                    border: Border(
                      top: BorderSide(color: VistaColors.borderHairline),
                    ),
                  ),
                  child: SafeArea(
                    top: false,
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  _is24Hours ? 'Total 24 Jam' : 'Total 12 Jam',
                                  style: const TextStyle(
                                    fontSize: 11,
                                    color: VistaColors.inkSecondary,
                                  ),
                                ),
                                Text(
                                  _shortRupiah(_totalPrice),
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w800,
                                    color: VistaColors.inkPrimary,
                                    fontFeatures: VistaTextStyles.tabular,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          ElevatedButton(
                            key: const Key('detail_add_cart'),
                            onPressed: () {
                              VistaAppState.instance.addToCart(
                                g,
                                hours: _is24Hours ? 24 : 12,
                              );
                              Navigator.of(context).push(
                                VistaPageRoute<void>(
                                  builder: (_) => const CartPage(),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: VistaColors.accentTeal,
                              foregroundColor: VistaColors.inkOnDark,
                              minimumSize: const Size(112, 48),
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 12),
                            ),
                            child: const Text('+ KERANJANG'),
                          ),
                          const SizedBox(width: 8),
                          ElevatedButton(
                            key: const Key('detail_rent_now'),
                            onPressed: () {
                              Navigator.of(context).push(
                                VistaPageRoute<void>(
                                  builder: (_) => BookingSchedulePage(gear: g),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: VistaColors.dark,
                              foregroundColor: VistaColors.inkOnDark,
                              minimumSize: const Size(86, 48),
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 16),
                            ),
                            child: const Text('SEWA'),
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

class _DurationCard extends StatelessWidget {
  const _DurationCard({
    super.key,
    required this.label,
    required this.price,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final String price;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      label: '$label, $price',
      child: Material(
        color: selected ? VistaColors.surface : VistaColors.subtle,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: selected
              ? const BorderSide(color: VistaColors.dark, width: 1.6)
              : BorderSide.none,
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                    color: selected
                        ? VistaColors.accentTeal
                        : VistaColors.inkSecondary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  price,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    color: VistaColors.inkPrimary,
                    fontFeatures: VistaTextStyles.tabular,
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

class _AddonCheckRow extends StatelessWidget {
  const _AddonCheckRow({
    required this.title,
    required this.subtitle,
    required this.checked,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final bool checked;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(10),
      onTap: onTap,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 56),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: VistaColors.inkPrimary,
                    ),
                  ),
                  Text(subtitle, style: VistaTextStyles.caption),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: checked ? VistaColors.accentTeal : VistaColors.dark,
                borderRadius: BorderRadius.circular(7),
              ),
              child: Icon(
                checked ? Icons.check_rounded : Icons.add_rounded,
                size: 16,
                color: VistaColors.inkOnDark,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
