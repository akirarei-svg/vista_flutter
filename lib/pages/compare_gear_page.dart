import 'package:flutter/material.dart';
import '../data/mock_catalog.dart';
import '../theme/vista_theme.dart';
import '../widgets/gear_artwork.dart';
import '../widgets/vista_chrome.dart';
import '../widgets/vista_motion.dart';
import 'product_detail_page.dart';

class CompareGearPage extends StatelessWidget {
  const CompareGearPage({super.key});

  @override
  Widget build(BuildContext context) {
    const specs = [
      (label: 'RESOLUSI', a: '61 MP Full-Frame', b: '40 MP APS-C'),
      (label: 'VIDEO', a: '8K 24p / 4K 60p', b: '8K 30p ProRes'),
      (label: 'MOUNT', a: 'Sony E-Mount', b: 'Fujifilm X-Mount'),
      (label: 'DEPOSIT', a: 'Rp 2.000.000', b: 'Rp 1.500.000'),
      (label: 'STUDIO', a: 'KinoLens (1,2 km)', b: 'ApertureLab (2,4 km)'),
    ];

    return Scaffold(
      backgroundColor: VistaColors.surface,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Column(
              children: [
                const VistaTopBar(title: 'Bandingkan'),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Semantics(
                          header: true,
                          child: const Text(
                            'Perbandingan Gear.',
                            style: VistaTextStyles.pageTitle,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    height: 118,
                                    decoration: BoxDecoration(
                                      color: VistaColors.cardFill,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: const Center(
                                      child: GearArtwork(
                                        type: GearArtworkType.mirrorlessCamera,
                                        size: 88,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  const Text(
                                    'Sony Alpha 7R V',
                                    style: VistaTextStyles.cardTitle,
                                  ),
                                  Text(
                                    'Rp 450rb / 24j',
                                    style: VistaTextStyles.price
                                        .copyWith(fontSize: 13),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    height: 118,
                                    decoration: BoxDecoration(
                                      color: VistaColors.cardFill,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: const Center(
                                      child: GearArtwork(
                                        type: GearArtworkType.cinemaCamera,
                                        size: 88,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  const Text(
                                    'Fujifilm X-H2',
                                    style: VistaTextStyles.cardTitle,
                                  ),
                                  Text(
                                    'Rp 380rb / 24j',
                                    style: VistaTextStyles.price
                                        .copyWith(fontSize: 13),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 18),
                        const Divider(height: 1, color: VistaColors.dark),
                        for (final s in specs) ...[
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  s.label,
                                  style: const TextStyle(
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 1.0,
                                    color: VistaColors.inkSecondary,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        s.a,
                                        style: const TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w700,
                                          color: VistaColors.inkPrimary,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 14),
                                    Expanded(
                                      child: Text(
                                        s.b,
                                        style: const TextStyle(
                                          fontSize: 13,
                                          color: VistaColors.inkSecondary,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const Divider(
                            height: 1,
                            color: VistaColors.borderHairline,
                          ),
                        ],
                        const SizedBox(height: 22),
                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton(
                                onPressed: () {
                                  Navigator.of(context).push(
                                    VistaPageRoute<void>(
                                      builder: (_) => ProductDetailPage(
                                        gear: VistaMockCatalog.gears.first,
                                      ),
                                    ),
                                  );
                                },
                                child: const Text('SEWA SONY'),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: VistaColors.accentTeal,
                                  foregroundColor: VistaColors.inkOnDark,
                                ),
                                onPressed: () {
                                  Navigator.of(context).push(
                                    VistaPageRoute<void>(
                                      builder: (_) => const ProductDetailPage(
                                        gear: GearItem(
                                          id: 'fujifilm-xh2',
                                          name: 'Fujifilm X-H2',
                                          storeName: 'ApertureLab Jogja',
                                          category: GearCategory.kamera,
                                          mountTag: 'X-Mount',
                                          rating: '4.9',
                                          priceShort: 'Rp 380rb',
                                          priceUnit: 'tarif /24j',
                                          dailyPrice: 380000,
                                          specs:
                                              '40MP APS-C · 8K 30p ProRes · 2x Baterai · Tas',
                                          artwork: GearArtworkType.cinemaCamera,
                                        ),
                                      ),
                                    ),
                                  );
                                },
                                child: const Text('SEWA FUJI'),
                              ),
                            ),
                          ],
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
