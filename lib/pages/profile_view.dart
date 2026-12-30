import 'package:flutter/material.dart';
import '../theme/vista_theme.dart';
import '../widgets/vista_chrome.dart';
import '../widgets/vista_motion.dart';
import 'edit_profile_page.dart';

class UserProfileData {
  const UserProfileData({
    required this.name,
    required this.email,
    required this.phone,
    required this.city,
  });

  final String name;
  final String email;
  final String phone;
  final String city;

  String get initials {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return 'RA';
    if (parts.length == 1) {
      return parts.first.substring(0, parts.first.length >= 2 ? 2 : 1).toUpperCase();
    }
    return '${parts.first[0]}${parts[1][0]}'.toUpperCase();
  }
}

class ProfileView extends StatelessWidget {
  const ProfileView({
    super.key,
    required this.profile,
    required this.onProfileUpdated,
    required this.onOpenRentals,
    required this.onLogout,
  });

  final UserProfileData profile;
  final ValueChanged<UserProfileData> onProfileUpdated;
  final VoidCallback onOpenRentals;
  final VoidCallback onLogout;

  void _showToast(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  Future<void> _openEditProfile(BuildContext context) async {
    final updated = await Navigator.of(context).push<UserProfileData>(
      VistaPageRoute<UserProfileData>(
        builder: (_) => EditProfilePage(initialProfile: profile),
      ),
    );
    if (updated != null) {
      onProfileUpdated(updated);
    }
  }

  @override
  Widget build(BuildContext context) {
    final menuItems = <({String title, VoidCallback onTap})>[
      (
        title: 'Verifikasi KYC (1x Semua Toko)',
        onTap: () => _showToast(
          context,
          'Status KYC: Terverifikasi untuk semua studio mitra.',
        ),
      ),
      (
        title: 'Edit Profil Pengguna',
        onTap: () => _openEditProfile(context),
      ),
      (
        title: 'Sewaan Saya & Pass QR',
        onTap: onOpenRentals,
      ),
      (
        title: 'Wishlist & Tulis Ulasan',
        onTap: () => _showToast(context, 'Wishlist & ulasan gear dibuka.'),
      ),
      (
        title: 'Pusat Notifikasi',
        onTap: () => _showToast(context, 'Semua notifikasi sudah dibaca.'),
      ),
      (
        title: 'Lokasi Pickup Tersimpan',
        onTap: () => _showToast(context, 'Lokasi utama: ${profile.city}.'),
      ),
      (
        title: 'Pengaturan Akun',
        onTap: () => _showToast(context, 'Pengaturan akun dibuka.'),
      ),
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 18, 24, 32),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Semantics(
                header: true,
                child: const Text(
                  'Profil.',
                  style: VistaTextStyles.displayTitle,
                ),
              ),
              const SizedBox(height: 18),
              // Avatar + Name + Contact + KYC Badge
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: 60,
                    height: 60,
                    decoration: const BoxDecoration(
                      color: VistaColors.dark,
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      profile.initials,
                      style: const TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.w800,
                        color: VistaColors.inkOnDark,
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          profile.name,
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                            color: VistaColors.inkPrimary,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          '${profile.email} · ${profile.phone}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: VistaTextStyles.caption,
                        ),
                        const SizedBox(height: 7),
                        const VistaStatusBadge(label: 'KYC Terverifikasi'),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 22),
              const Divider(height: 1, color: VistaColors.borderHairline),
              for (final item in menuItems) ...[
                InkWell(
                  key: Key('profile_menu_${item.title}'),
                  onTap: item.onTap,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(minHeight: 54),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              item.title,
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
                ),
                const Divider(height: 1, color: VistaColors.borderHairline),
              ],
              const SizedBox(height: 18),
              TextButton(
                key: const Key('profile_logout_button'),
                onPressed: onLogout,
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
