import 'package:flutter/material.dart';
import '../data/mock_catalog.dart';
import '../theme/vista_theme.dart';
import '../widgets/gear_artwork.dart';
import '../widgets/vista_chrome.dart';
import '../widgets/vista_motion.dart';
import 'product_detail_page.dart';
import 'renter_account_pages.dart';

class StoreProfilePage extends StatefulWidget {
  const StoreProfilePage({
    super.key,
    this.storeName = 'KinoLens Studio',
    this.city = 'Yogyakarta',
  });

  final String storeName;
  final String city;

  @override
  State<StoreProfilePage> createState() => _StoreProfilePageState();
}

class _StoreProfilePageState extends State<StoreProfilePage> {
  int _tabIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: VistaColors.surface,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                VistaTopBar(
                  title: 'Profil Studio',
                  trailing: TextButton(
                    onPressed: () {
                      Navigator.of(context).push(
                        VistaPageRoute<void>(
                          builder: (_) =>
                              ChatPage(storeName: widget.storeName),
                        ),
                      );
                    },
                    child: const Text('WA Toko'),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 6, 24, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Semantics(
                              header: true,
                              child: Text(
                                widget.storeName,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: VistaTextStyles.pageTitle,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          const VistaStatusBadge(
                            label: 'Studio Terverifikasi',
                            backgroundColor: VistaColors.accentTeal,
                            textColor: VistaColors.inkOnDark,
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '${widget.city} · 1,2 km · Buka 08.00 – 21.00',
                        style: VistaTextStyles.caption,
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        '4,9 Rating  ·  42 Produk  ·  128 Ulasan',
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                          color: VistaColors.inkPrimary,
                          fontFeatures: VistaTextStyles.tabular,
                        ),
                      ),
                      const SizedBox(height: 10),
                      VistaUnderlineTabBar(
                        tabs: const ['Produk (42)', 'Ulasan', 'Aturan Toko'],
                        selectedIndex: _tabIndex,
                        onSelected: (index) =>
                            setState(() => _tabIndex = index),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(24, 16, 24, 28),
                    child: switch (_tabIndex) {
                      0 => _buildProductsGrid(),
                      1 => _buildReviewsTab(),
                      _ => _buildRulesTab(),
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProductsGrid() {
    final items = VistaMockCatalog.gears.take(4).toList();
    final rows = <Widget>[];
    for (var i = 0; i < items.length; i += 2) {
      final left = items[i];
      final right = i + 1 < items.length ? items[i + 1] : null;
      if (i > 0) rows.add(const SizedBox(height: 18));
      rows.add(
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: _StoreProductTile(
                gear: left,
                available: i != 2,
                onTap: () => _openDetail(left),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: right == null
                  ? const SizedBox.shrink()
                  : _StoreProductTile(
                      gear: right,
                      available: true,
                      onTap: () => _openDetail(right),
                    ),
            ),
          ],
        ),
      );
    }
    return Column(children: rows);
  }

  void _openDetail(GearItem gear) {
    Navigator.of(context).push(
      VistaPageRoute<void>(builder: (_) => ProductDetailPage(gear: gear)),
    );
  }

  Widget _buildReviewsTab() {
    const reviews = [
      (
        author: 'Dimas Arya · 5,0',
        meta: 'Sony A7R V · 2 hari lalu',
        body:
            'Unit mulus seperti baru, baterai penuh, proses serah terima QR cepat banget.',
      ),
      (
        author: 'Nadia Putri · 4,9',
        meta: 'FE 24-70mm GM II · 5 hari lalu',
        body:
            'Lensa bersih tanpa jamur, staf ramah saat cek kondisi dan pengembalian deposit.',
      ),
      (
        author: 'Bima Santoso · 5,0',
        meta: 'Paket Lighting · 1 minggu lalu',
        body:
            'Sangat membantu untuk liputan mendadak, jadwal real-time akurat.',
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              '4.9',
              style: TextStyle(
                fontSize: 38,
                fontWeight: FontWeight.w800,
                color: VistaColors.inkPrimary,
                fontFeatures: VistaTextStyles.tabular,
              ),
            ),
            SizedBox(width: 16),
            Expanded(
              child: Text(
                'Berdasarkan 128 ulasan penyewa terverifikasi (status selesai).',
                style: VistaTextStyles.body,
              ),
            ),
          ],
        ),
        const Divider(height: 28, color: VistaColors.borderHairline),
        for (final r in reviews) ...[
          Text(r.author, style: VistaTextStyles.cardTitle),
          const SizedBox(height: 2),
          Text(
            r.meta,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: VistaColors.accentTeal,
            ),
          ),
          const SizedBox(height: 6),
          Text(r.body, style: VistaTextStyles.body),
          const Divider(height: 28, color: VistaColors.borderHairline),
        ],
      ],
    );
  }

  Widget _buildRulesTab() {
    const rules = [
      'Wajib KYC disetujui sebelum checkout & bawa KTP fisik saat ambil.',
      'Keterlambatan di atas 30 menit dikenakan denda Rp 50rb/jam.',
      'Pembatalan >24 jam refund 100%, <24 jam refund 50%.',
      'Deposit dikembalikan penuh setelah inspeksi QR kondisi bersih.',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Aturan Sewa Studio', style: VistaTextStyles.sectionTitle),
        const SizedBox(height: 14),
        for (var i = 0; i < rules.length; i++) ...[
          Row(
            children: [
              Expanded(
                child: Text(
                  rules[i],
                  style: const TextStyle(
                    fontSize: 13.5,
                    color: VistaColors.inkPrimary,
                    height: 1.45,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Container(
                width: 26,
                height: 26,
                decoration: BoxDecoration(
                  color: i.isEven ? VistaColors.dark : VistaColors.accentTeal,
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
          const Divider(height: 26, color: VistaColors.borderHairline),
        ],
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Membuka lokasi ${widget.storeName} di Maps.'),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            child: const Text('Buka di Google Maps'),
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: VistaColors.accentTeal,
              foregroundColor: VistaColors.inkOnDark,
            ),
            onPressed: () {
              Navigator.of(context).push(
                VistaPageRoute<void>(
                  builder: (_) => ChatPage(storeName: widget.storeName),
                ),
              );
            },
            child: const Text('CHAT WHATSAPP TOKO'),
          ),
        ),
      ],
    );
  }
}

class _StoreProductTile extends StatelessWidget {
  const _StoreProductTile({
    required this.gear,
    required this.available,
    required this.onTap,
  });

  final GearItem gear;
  final bool available;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            height: 136,
            decoration: BoxDecoration(
              color: VistaColors.cardFill,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Stack(
              children: [
                Center(child: GearArtwork(type: gear.artwork, size: 96)),
                Positioned(
                  top: 10,
                  left: 10,
                  child: VistaStatusBadge(
                    label: available ? 'Tersedia' : 'Tidak Tersedia',
                    backgroundColor: available
                        ? VistaColors.accentTealTint
                        : VistaColors.dangerBg,
                    textColor: available
                        ? VistaColors.accentTealDeep
                        : VistaColors.dangerInk,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Text(
            gear.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: VistaTextStyles.cardTitle,
          ),
          const SizedBox(height: 2),
          Text('${gear.priceShort} / 24j', style: VistaTextStyles.price),
        ],
      ),
    );
  }
}
