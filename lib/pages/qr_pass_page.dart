import 'package:flutter/material.dart';
import '../theme/vista_theme.dart';
import '../widgets/vista_chrome.dart';
import '../widgets/vista_motion.dart';
import 'extend_rental_page.dart';
import 'rentals_view.dart';
import 'renter_account_pages.dart';

class QrPassPage extends StatelessWidget {
  const QrPassPage({
    super.key,
    required this.order,
  });

  final RentalOrderItem order;

  void _showToast(BuildContext context, String message) {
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
    final shortCode = order.orderCode.replaceAll('VST-', '');

    return Scaffold(
      backgroundColor: VistaColors.surface,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: Column(
              children: [
                VistaTopBar(
                  title: 'Pass QR Sewa',
                  trailing: Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: Text(
                      shortCode,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: VistaColors.accentTeal,
                        fontFeatures: VistaTextStyles.tabular,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(24, 10, 24, 24),
                    child: Column(
                      children: [
                        Semantics(
                          header: true,
                          child: const Text(
                            'Siap Diambil.',
                            textAlign: TextAlign.center,
                            style: VistaTextStyles.displayTitle,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Tunjukkan QR ini kepada staf ${order.storeName}.',
                          textAlign: TextAlign.center,
                          style: VistaTextStyles.body,
                        ),
                        const SizedBox(height: 24),
                        // Minimalist Editorial QR Card with dot-grid accent
                        SizedBox(
                          width: 240,
                          height: 184,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              const Positioned(
                                left: 0,
                                top: 6,
                                child: VistaDotGrid(
                                  width: 64,
                                  height: 150,
                                  step: 14,
                                ),
                              ),
                              Semantics(
                                label: 'Kode QR serah terima ${order.orderCode}',
                                child: Container(
                                  width: 170,
                                  height: 170,
                                  decoration: BoxDecoration(
                                    color: VistaColors.surface,
                                    borderRadius: BorderRadius.circular(18),
                                    border: Border.all(
                                      color: VistaColors.borderHairline,
                                      width: 1.2,
                                    ),
                                  ),
                                  padding: const EdgeInsets.all(20),
                                  child: CustomPaint(
                                    painter: _MinimalQrPainter(),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),
                        const Divider(
                          height: 1,
                          color: VistaColors.borderHairline,
                        ),
                        _DetailRow(label: 'Kit', value: order.kitSummary),
                        _DetailRow(
                          label: 'Studio',
                          value: '${order.storeName.split(' ').first} · ${order.city}',
                        ),
                        _DetailRow(
                          label: 'Jadwal',
                          value: order.scheduleFull,
                          valueColor: VistaColors.accentTeal,
                        ),
                        _DetailRow(
                          label: 'Deposit',
                          value: order.depositLabel,
                        ),
                        const SizedBox(height: 16),
                        Wrap(
                          alignment: WrapAlignment.center,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            TextButton(
                              onPressed: () => _showToast(
                                context,
                                'Membuka lokasi di Google Maps.',
                              ),
                              child: const Text('Google Maps'),
                            ),
                            const Text('·', style: VistaTextStyles.caption),
                            TextButton(
                              onPressed: () {
                                Navigator.of(context).push(
                                  VistaPageRoute<void>(
                                    builder: (_) =>
                                        ChatPage(storeName: order.storeName),
                                  ),
                                );
                              },
                              child: const Text('WhatsApp Toko'),
                            ),
                            const Text('·', style: VistaTextStyles.caption),
                            TextButton(
                              onPressed: () => _showToast(
                                context,
                                'Mengunduh Invoice PDF.',
                              ),
                              child: const Text('Invoice PDF'),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        VistaPressable(
                          child: SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              key: const Key('qr_extend_button'),
                              onPressed: () {
                                Navigator.of(context).push(
                                  VistaPageRoute<void>(
                                    builder: (_) =>
                                        ExtendRentalPage(order: order),
                                  ),
                                );
                              },
                              child: const Text('PERPANJANG MASA SEWA'),
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        VistaPressable(
                          child: SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: VistaColors.dangerBg,
                                foregroundColor: VistaColors.dangerInk,
                                textStyle: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.2,
                                ),
                              ),
                              onPressed: () => _showToast(
                                context,
                                'Permintaan pembatalan / sanggah denda dikirim.',
                              ),
                              child: const Text('Batalkan / Sanggah Denda'),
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

class _DetailRow extends StatelessWidget {
  const _DetailRow({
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
      padding: const EdgeInsets.symmetric(vertical: 13),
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

class _MinimalQrPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final dark = Paint()..color = VistaColors.dark;
    final teal = Paint()..color = VistaColors.accentTeal;

    void block(double x, double y, double bw, double bh, Paint p) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(w * x, h * y, w * bw, h * bh),
          const Radius.circular(6),
        ),
        p,
      );
    }

    // 3 corner finder blocks matching Sheet 4 Pass QR design
    block(0.0, 0.0, 0.30, 0.30, dark);
    block(0.70, 0.0, 0.30, 0.30, dark);
    block(0.0, 0.70, 0.30, 0.30, dark);

    // Center teal brand module + auxiliary data modules
    block(0.43, 0.07, 0.14, 0.14, dark);
    block(0.41, 0.41, 0.19, 0.19, teal);
    block(0.72, 0.44, 0.22, 0.16, dark);
    block(0.72, 0.74, 0.24, 0.22, dark);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
