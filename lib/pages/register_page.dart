import 'package:flutter/material.dart';
import '../data/vista_app_state.dart';
import '../services/vista_api_service.dart';
import '../theme/vista_theme.dart';
import '../widgets/role_segmented_control.dart';
import '../widgets/vista_chrome.dart';
import '../widgets/vista_motion.dart';
import 'verification_page.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  static const String routeName = '/register';

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController(text: 'Raka Pratama');
  final _emailController = TextEditingController(text: 'raka@vista.id');
  final _phoneController = TextEditingController(text: '+62 812 3456 7890');
  final _passwordController = TextEditingController();

  int _roleIndex = 0;
  bool _agreeKyc = true;
  bool _obscurePassword = true;
  final VistaApiService _api = VistaApiService();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleRegister() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    if (!_agreeKyc) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Setujui syarat sewa & verifikasi KYC 1x terlebih dahulu.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }
    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    final phone = _phoneController.text.trim();
    final password = _passwordController.text;
    final role =
        _roleIndex == 0 ? AccountRole.penyewa : AccountRole.pemilikToko;

    VistaAppState.instance.registerAccount(
      name: name.isEmpty ? 'Raka Pratama' : name,
      email: email.isEmpty ? 'raka@vista.id' : email,
      phone: phone.isEmpty ? '+62 812 3456 7890' : phone,
      password: password,
      role: role,
    );

    try {
      if (role == AccountRole.penyewa) {
        await _api.submitKyc(
          renterName: name.isEmpty ? 'Raka Pratama' : name,
          email: email.isEmpty ? 'raka@vista.id' : email,
          phone: phone.isEmpty ? '+62 812 3456 7890' : phone,
        );
      } else {
        await _api.registerPartner(
          ownerName: name.isEmpty ? 'Raka Pratama' : name,
          whatsapp: phone.isEmpty ? '+62 812 3456 7890' : phone,
        );
      }
    } catch (_) {
      // Allow registration flow to continue even when Laravel server is offline.
    }

    if (!mounted) return;
    Navigator.of(context).push(
      VistaPageRoute<void>(
        builder: (_) => VerificationPage(
          email: email.isEmpty ? 'raka@vista.id' : email,
          userName: name.isEmpty ? 'Raka Pratama' : name,
          role: role,
        ),
      ),
    );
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
                VistaTopBar(
                  title: 'Daftar Akun',
                  trailing: const Padding(
                    padding: EdgeInsets.only(right: 12),
                    child: Text(
                      'KYC 1x',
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
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Semantics(
                            header: true,
                            child: const Text(
                              'Buat akun baru.',
                              style: VistaTextStyles.displayTitle,
                            ),
                          ),
                          const SizedBox(height: 8),
                          VistaUnderlineTabBar(
                            tabs: const ['Penyewa Gear', 'Pemilik Toko'],
                            selectedIndex: _roleIndex,
                            onSelected: (index) =>
                                setState(() => _roleIndex = index),
                          ),
                          const SizedBox(height: 20),
                          const Text(
                            'Nama Lengkap',
                            style: VistaTextStyles.label,
                          ),
                          const SizedBox(height: 8),
                          TextFormField(
                            controller: _nameController,
                            textInputAction: TextInputAction.next,
                            decoration: const InputDecoration(
                              hintText: 'Raka Pratama',
                            ),
                            validator: (v) => (v?.trim().isEmpty ?? true)
                                ? 'Nama lengkap wajib diisi'
                                : null,
                          ),
                          const SizedBox(height: 14),
                          const Text(
                            'Alamat Email',
                            style: VistaTextStyles.label,
                          ),
                          const SizedBox(height: 8),
                          TextFormField(
                            controller: _emailController,
                            keyboardType: TextInputType.emailAddress,
                            textInputAction: TextInputAction.next,
                            decoration: const InputDecoration(
                              hintText: 'raka@vista.id',
                            ),
                            validator: (v) {
                              final text = v?.trim() ?? '';
                              if (text.isEmpty || !text.contains('@')) {
                                return 'Masukkan alamat email yang valid';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 14),
                          const Text(
                            'Nomor WhatsApp',
                            style: VistaTextStyles.label,
                          ),
                          const SizedBox(height: 8),
                          TextFormField(
                            controller: _phoneController,
                            keyboardType: TextInputType.phone,
                            textInputAction: TextInputAction.next,
                            decoration: const InputDecoration(
                              hintText: '+62 812 3456 7890',
                            ),
                            validator: (v) => (v?.trim().length ?? 0) < 8
                                ? 'Masukkan nomor WhatsApp yang valid'
                                : null,
                          ),
                          const SizedBox(height: 14),
                          const Text(
                            'Kata Sandi',
                            style: VistaTextStyles.label,
                          ),
                          const SizedBox(height: 8),
                          TextFormField(
                            controller: _passwordController,
                            obscureText: _obscurePassword,
                            textInputAction: TextInputAction.done,
                            decoration: InputDecoration(
                              hintText: 'Minimal 8 karakter',
                              suffixIcon: TextButton(
                                onPressed: () => setState(
                                  () => _obscurePassword = !_obscurePassword,
                                ),
                                style: TextButton.styleFrom(
                                  foregroundColor: VistaColors.accentTeal,
                                  minimumSize: const Size(60, 48),
                                ),
                                child: Text(
                                  _obscurePassword ? 'Lihat' : 'Tutup',
                                  style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
                            validator: (v) => (v?.length ?? 0) < 8
                                ? 'Kata sandi minimal 8 karakter'
                                : null,
                          ),
                          const SizedBox(height: 14),
                          MergeSemantics(
                            child: InkWell(
                              borderRadius: BorderRadius.circular(10),
                              onTap: () =>
                                  setState(() => _agreeKyc = !_agreeKyc),
                              child: ConstrainedBox(
                                constraints:
                                    const BoxConstraints(minHeight: 48),
                                child: Row(
                                  children: [
                                    Checkbox(
                                      value: _agreeKyc,
                                      semanticLabel:
                                          'Setuju syarat sewa dan verifikasi KYC 1x',
                                      activeColor: VistaColors.dark,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(5),
                                      ),
                                      onChanged: (v) => setState(
                                        () => _agreeKyc = v ?? false,
                                      ),
                                    ),
                                    const Expanded(
                                      child: ExcludeSemantics(
                                        child: Text(
                                          'Setuju syarat sewa & verifikasi KYC 1x.',
                                          style: TextStyle(
                                            fontSize: 13,
                                            color: VistaColors.inkSecondary,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          VistaPressable(
                            child: SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                onPressed: _handleRegister,
                                child: const Text('DAFTAR & LANJUT KYC'),
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Center(
                            child: TextButton(
                              onPressed: () => Navigator.of(context).pop(),
                              child: const Text('Sudah punya akun? Masuk'),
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
