import 'package:flutter/material.dart';
import '../data/vista_app_state.dart';
import '../theme/vista_theme.dart';
import '../widgets/gear_artwork.dart';
import '../widgets/vista_chrome.dart';
import '../widgets/vista_palette_picker.dart';

/// 36 / Verifikasi KYC (1x Semua Toko)
class KycPage extends StatefulWidget {
  const KycPage({super.key});

  @override
  State<KycPage> createState() => _KycPageState();
}

class _KycPageState extends State<KycPage> {
  final _nikController =
      TextEditingController(text: VistaAppState.instance.kycNik);
  bool _ktpUploaded = true;
  bool _selfieUploaded = false;

  @override
  void dispose() {
    _nikController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final status = VistaAppState.instance.kycStatus;
    final verified = status == 'Terverifikasi';

    return Scaffold(
      backgroundColor: VistaColors.surface,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: Column(
              children: [
                const VistaTopBar(
                  title: 'Step 1/2 · KYC',
                  trailing: Padding(
                    padding: EdgeInsets.only(right: 12),
                    child: Text(
                      'Privat',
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
                    padding: const EdgeInsets.fromLTRB(24, 10, 24, 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Semantics(
                          header: true,
                          child: const Text(
                            'Verifikasi sekali\nuntuk semua toko.',
                            style: VistaTextStyles.displayTitle,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Dokumen disimpan terenkripsi (AES-256) di bucket privat dengan Signed URL 300 detik.',
                          style: VistaTextStyles.body,
                        ),
                        const SizedBox(height: 12),
                        VistaStatusBadge(
                          label: verified ? 'Terverifikasi' : 'Menunggu Unggah',
                          backgroundColor: verified
                              ? VistaColors.accentTealTint
                              : VistaColors.warningBg,
                          textColor: verified
                              ? VistaColors.accentTealDeep
                              : VistaColors.warningInk,
                        ),
                        const Divider(
                          height: 28,
                          color: VistaColors.borderHairline,
                        ),
                        _DocUploadRow(
                          title: 'Foto KTP / SIM Asli',
                          subtitle: 'Pastikan NIK dan wajah terbaca jelas.',
                          uploaded: _ktpUploaded,
                          onTap: () =>
                              setState(() => _ktpUploaded = !_ktpUploaded),
                        ),
                        const Divider(
                          height: 1,
                          color: VistaColors.borderHairline,
                        ),
                        _DocUploadRow(
                          title: 'Swafoto (Selfie) + KTP',
                          subtitle: 'Pegang KTP di samping wajah.',
                          uploaded: _selfieUploaded,
                          onTap: () => setState(
                            () => _selfieUploaded = !_selfieUploaded,
                          ),
                        ),
                        const Divider(
                          height: 1,
                          color: VistaColors.borderHairline,
                        ),
                        const SizedBox(height: 20),
                        const Text(
                          'Nomor Induk Kependudukan (NIK)',
                          style: VistaTextStyles.label,
                        ),
                        const SizedBox(height: 8),
                        TextField(
                          controller: _nikController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            hintText: '3404 •••• •••• 0004',
                          ),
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
                          onPressed: () {
                            VistaAppState.instance
                                .submitKyc(_nikController.text.trim());
                            setState(() {
                              _ktpUploaded = true;
                              _selfieUploaded = true;
                            });
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Dokumen KYC berhasil diverifikasi.'),
                                behavior: SnackBarBehavior.floating,
                              ),
                            );
                          },
                          child: const Text('KIRIM VERIFIKASI KYC'),
                        ),
                      ),
                      const SizedBox(height: 10),
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton(
                          onPressed: () => setState(() {
                            _ktpUploaded = false;
                            _selfieUploaded = false;
                          }),
                          child: const Text('Reset Dokumen'),
                        ),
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

class _DocUploadRow extends StatelessWidget {
  const _DocUploadRow({
    required this.title,
    required this.subtitle,
    required this.uploaded,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final bool uploaded;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 74),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: VistaTextStyles.cardTitle),
                    const SizedBox(height: 3),
                    Text(subtitle, style: VistaTextStyles.caption),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: uploaded ? VistaColors.accentTeal : VistaColors.dark,
                  borderRadius: BorderRadius.circular(7),
                ),
                child: Icon(
                  uploaded ? Icons.check_rounded : Icons.add_rounded,
                  size: 16,
                  color: VistaColors.inkOnDark,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// 26 / Chat Studio (Minimalist Messaging + WA Shortcut)
class ChatPage extends StatefulWidget {
  const ChatPage({super.key, this.storeName = 'KinoLens Studio'});

  final String storeName;

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final _inputController = TextEditingController();
  final List<({String text, bool isUser, bool isTeal})> _messages = [
    (
      text:
          'Halo Kak, Sony A7R V #VST-2409 sudah kami siapkan dengan 2 baterai penuh.',
      isUser: false,
      isTeal: false,
    ),
    (
      text: 'Siap, saya meluncur sekitar jam 09.45 ya. Sudah bawa KTP fisik.',
      isUser: true,
      isTeal: false,
    ),
    (
      text: 'Ditunggu di counter, langsung scan QR Pass.',
      isUser: false,
      isTeal: true,
    ),
  ];

  @override
  void dispose() {
    _inputController.dispose();
    super.dispose();
  }

  void _send() {
    final text = _inputController.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _messages.add((text: text, isUser: true, isTeal: false));
      _inputController.clear();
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
                  title: widget.storeName,
                  trailing: TextButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Membuka WhatsApp resmi studio.'),
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                    },
                    child: const Text('WhatsApp'),
                  ),
                ),
                const Divider(height: 1, color: VistaColors.borderHairline),
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.all(20),
                    itemCount: _messages.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 14),
                    itemBuilder: (_, index) {
                      final m = _messages[index];
                      return Align(
                        alignment: m.isUser
                            ? Alignment.centerRight
                            : Alignment.centerLeft,
                        child: Container(
                          constraints: const BoxConstraints(maxWidth: 270),
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: m.isUser
                                ? VistaColors.dark
                                : (m.isTeal
                                    ? VistaColors.accentTealTint
                                    : VistaColors.subtle),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            m.text,
                            style: TextStyle(
                              fontSize: 13,
                              height: 1.45,
                              color: m.isUser
                                  ? VistaColors.inkOnDark
                                  : (m.isTeal
                                      ? VistaColors.accentTealDeep
                                      : VistaColors.inkPrimary),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const Divider(height: 1, color: VistaColors.borderHairline),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 10, 20, 14),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _inputController,
                          onSubmitted: (_) => _send(),
                          decoration: const InputDecoration(
                            hintText: 'Tulis pesan...',
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      ElevatedButton(
                        onPressed: _send,
                        style: ElevatedButton.styleFrom(
                          minimumSize: const Size(54, 48),
                          padding: EdgeInsets.zero,
                        ),
                        child: const Icon(Icons.arrow_forward_rounded, size: 20),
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

/// 27 / Notifications Center
class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  @override
  Widget build(BuildContext context) {
    final items = VistaAppState.instance.notifications;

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
                  title: 'Notifikasi',
                  trailing: TextButton(
                    onPressed: () {
                      VistaAppState.instance.markAllNotificationsRead();
                      setState(() {});
                    },
                    child: const Text('Baca semua'),
                  ),
                ),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(24, 10, 24, 24),
                    children: [
                      Semantics(
                        header: true,
                        child: const Text(
                          'Pemberitahuan.',
                          style: VistaTextStyles.displayTitle,
                        ),
                      ),
                      const SizedBox(height: 16),
                      for (final n in items) ...[
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(top: 6),
                                child: Container(
                                  width: 8,
                                  height: 8,
                                  decoration: BoxDecoration(
                                    color: n.unread
                                        ? n.dotColor
                                        : VistaColors.borderHairline,
                                    shape: BoxShape.circle,
                                  ),
                                ),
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
                                            n.title,
                                            style: VistaTextStyles.cardTitle,
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        Text(
                                          n.timeAgo,
                                          style: VistaTextStyles.caption,
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 4),
                                    Text(n.body, style: VistaTextStyles.body),
                                  ],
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
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// 29 / Wishlist & Tulis Ulasan
class WishlistReviewPage extends StatefulWidget {
  const WishlistReviewPage({super.key});

  @override
  State<WishlistReviewPage> createState() => _WishlistReviewPageState();
}

class _WishlistReviewPageState extends State<WishlistReviewPage> {
  int _stars = 5;
  final _reviewController = TextEditingController(
    text: 'Unit bersih, baterai penuh, dan proses serah terima QR sangat cepat.',
  );

  @override
  void dispose() {
    _reviewController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: VistaColors.surface,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: Column(
              children: [
                const VistaTopBar(title: 'Wishlist & Ulasan'),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(24, 10, 24, 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Tersimpan.', style: VistaTextStyles.pageTitle),
                        const SizedBox(height: 14),
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    height: 106,
                                    decoration: BoxDecoration(
                                      color: VistaColors.cardFill,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: const Center(
                                      child: GearArtwork(
                                        type: GearArtworkType.mirrorlessCamera,
                                        size: 80,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  const Text(
                                    'Sony A7R V',
                                    style: VistaTextStyles.cardTitle,
                                  ),
                                  Text(
                                    'Rp 450rb/24j',
                                    style: VistaTextStyles.price
                                        .copyWith(fontSize: 12.5),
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
                                    height: 106,
                                    decoration: BoxDecoration(
                                      color: VistaColors.cardFill,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: const Center(
                                      child: GearArtwork(
                                        type: GearArtworkType.zoomLens,
                                        size: 80,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  const Text(
                                    'FE 24-70mm',
                                    style: VistaTextStyles.cardTitle,
                                  ),
                                  Text(
                                    'Rp 240rb/24j',
                                    style: VistaTextStyles.price
                                        .copyWith(fontSize: 12.5),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const Divider(
                          height: 32,
                          color: VistaColors.borderHairline,
                        ),
                        const Text(
                          'Tulis Ulasan.',
                          style: VistaTextStyles.pageTitle,
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'GN60 Flash LED · #VST-2388 (Selesai)',
                          style: VistaTextStyles.caption,
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: List.generate(5, (i) {
                            final filled = i < _stars;
                            return IconButton(
                              tooltip: '${i + 1} bintang',
                              onPressed: () => setState(() => _stars = i + 1),
                              icon: Icon(
                                filled
                                    ? Icons.star_rounded
                                    : Icons.star_outline_rounded,
                                color: VistaColors.dark,
                                size: 28,
                              ),
                            );
                          }),
                        ),
                        const SizedBox(height: 8),
                        TextField(
                          controller: _reviewController,
                          maxLines: 4,
                          decoration: const InputDecoration(
                            hintText: 'Bagikan pengalaman sewamu...',
                          ),
                        ),
                        const SizedBox(height: 18),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.of(context).pop();
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Ulasan $_stars bintang berhasil dikirim.',
                                  ),
                                  behavior: SnackBarBehavior.floating,
                                ),
                              );
                            },
                            child: const Text('KIRIM ULASAN TERVERIFIKASI'),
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

/// 31 / Lokasi Pickup Tersimpan
class SavedPickupPage extends StatefulWidget {
  const SavedPickupPage({super.key});

  @override
  State<SavedPickupPage> createState() => _SavedPickupPageState();
}

class _SavedPickupPageState extends State<SavedPickupPage> {
  int _primaryIndex = 0;

  @override
  Widget build(BuildContext context) {
    final studios = VistaAppState.instance.savedPickups;

    return Scaffold(
      backgroundColor: VistaColors.surface,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: Column(
              children: [
                const VistaTopBar(title: 'Lokasi Pickup'),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(24, 10, 24, 24),
                    children: [
                      const Text(
                        'Studio Favorit.',
                        style: VistaTextStyles.displayTitle,
                      ),
                      const SizedBox(height: 16),
                      for (var i = 0; i < studios.length; i++) ...[
                        InkWell(
                          onTap: () => setState(() => _primaryIndex = i),
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(minHeight: 74),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          studios[i].name,
                                          style: VistaTextStyles.cardTitle,
                                        ),
                                        const SizedBox(height: 3),
                                        Text(
                                          studios[i].address,
                                          style: VistaTextStyles.caption,
                                        ),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    width: 26,
                                    height: 26,
                                    decoration: BoxDecoration(
                                      color: _primaryIndex == i
                                          ? VistaColors.accentTeal
                                          : VistaColors.subtle,
                                      borderRadius: BorderRadius.circular(7),
                                    ),
                                    child: _primaryIndex == i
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
                        ),
                        const Divider(
                          height: 1,
                          color: VistaColors.borderHairline,
                        ),
                      ],
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 8, 24, 18),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        setState(() {
                          studios.add(
                            (
                              name: 'ApertureLab Jogja',
                              address: 'Jl. Mangkubumi No. 44, Yogyakarta',
                              isPrimary: false,
                            ),
                          );
                        });
                      },
                      child: const Text('+ TAMBAH LOKASI'),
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

/// 32 / Pengaturan Akun (Preferensi Akun)
class AccountSettingsPage extends StatefulWidget {
  const AccountSettingsPage({super.key});

  @override
  State<AccountSettingsPage> createState() => _AccountSettingsPageState();
}

class _AccountSettingsPageState extends State<AccountSettingsPage> {
  final List<bool> _values = [true, true, false, true];
  static const _prefs = [
    (
      title: 'Pengingat Pengembalian H-1',
      desc: 'Notifikasi sebelum jatuh tempo sewa.',
    ),
    (
      title: 'Kirim Invoice PDF ke Email',
      desc: 'Otomatis setelah pembayaran terkonfirmasi.',
    ),
    (
      title: 'Kunci Biometrik / Face ID',
      desc: 'Keamanan tambahan saat akses Pass QR.',
    ),
    (
      title: 'Bahasa Indonesia (WIB)',
      desc: 'Format rupiah dan waktu lokal.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final p = context.vistaPalette;
    return Scaffold(
      backgroundColor: p.canvas,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: Column(
              children: [
                const VistaTopBar(title: 'Pengaturan'),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(
                      VistaSpace.lg,
                      VistaSpace.sm,
                      VistaSpace.lg,
                      VistaSpace.xl,
                    ),
                    children: [
                      Text(
                        'Preferensi Akun.',
                        style: VistaTextStyles.displayTitle
                            .copyWith(color: p.inkPrimary),
                      ),
                      const SizedBox(height: VistaSpace.lg),
                      const VistaPalettePicker(),
                      const SizedBox(height: VistaSpace.base),
                      Divider(height: 1, color: p.borderHairline),
                      const SizedBox(height: VistaSpace.sm),
                      for (var i = 0; i < _prefs.length; i++) ...[
                        InkWell(
                          onTap: () =>
                              setState(() => _values[i] = !_values[i]),
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(minHeight: 72),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: VistaSpace.md,
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          _prefs[i].title,
                                          style: VistaTextStyles.cardTitle
                                              .copyWith(color: p.inkPrimary),
                                        ),
                                        const SizedBox(height: VistaSpace.xs),
                                        Text(
                                          _prefs[i].desc,
                                          style: VistaTextStyles.caption
                                              .copyWith(color: p.inkSecondary),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    width: 24,
                                    height: 24,
                                    decoration: BoxDecoration(
                                      color: _values[i]
                                          ? p.accentPrimary
                                          : p.subtle,
                                      borderRadius: BorderRadius.circular(
                                        VistaRadius.sm - 2,
                                      ),
                                    ),
                                    child: _values[i]
                                        ? Icon(
                                            Icons.check_rounded,
                                            size: 16,
                                            color: p.inkOnDark,
                                          )
                                        : null,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Divider(height: 1, color: p.borderHairline),
                      ],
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
