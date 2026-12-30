import 'package:flutter/material.dart';
import '../theme/vista_theme.dart';
import '../widgets/google_logo_icon.dart';
import '../widgets/role_segmented_control.dart';
import '../widgets/vista_chrome.dart';
import '../widgets/vista_logo.dart';
import '../widgets/vista_motion.dart';
import 'home_page.dart';
import 'onboarding_page.dart';
import 'register_page.dart';
import 'verification_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  static const String routeName = '/login';

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController(text: 'raka@vista.id');
  final _passwordController = TextEditingController(text: 'vista2026');
  final _emailFocus = FocusNode();
  final _passwordFocus = FocusNode();

  bool _rememberMe = true;
  bool _obscurePassword = true;
  String? _errorBanner;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _emailFocus.dispose();
    _passwordFocus.dispose();
    super.dispose();
  }

  void _navigateToHome({String? overrideName}) {
    final email = _emailController.text.trim();
    final rawName = overrideName ?? email.split('@').first;
    final displayName = (rawName.isEmpty || rawName.toLowerCase() == 'nama')
        ? 'Raka Adriansyah'
        : '${rawName[0].toUpperCase()}${rawName.substring(1)}';

    Navigator.of(context).pushReplacement(
      VistaPageRoute<void>(
        builder: (_) => HomePage(
          userName: displayName,
          userEmail: email.isEmpty ? 'raka@vista.id' : email,
          role: AccountRole.penyewa,
        ),
      ),
    );
  }

  void _handleLogin() {
    setState(() => _errorBanner = null);

    if (!_formKey.currentState!.validate()) {
      setState(() {
        _errorBanner = 'Periksa kembali email dan kata sandi kamu.';
      });
      return;
    }

    _navigateToHome();
  }

  void _handleGoogleLogin() {
    _navigateToHome(overrideName: 'Raka Adriansyah');
  }

  void _openRecoveryPage() {
    Navigator.of(context).push(
      VistaPageRoute<void>(
        builder: (_) => VerificationPage(
          email: _emailController.text.trim().isEmpty
              ? 'raka@vista.id'
              : _emailController.text.trim(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: VistaColors.surface,
      body: Stack(
        children: [
          // Top-right editorial geometric accent circles + dot grid
          Positioned(
            top: -54,
            right: -54,
            child: IgnorePointer(
              child: ExcludeSemantics(
                child: SizedBox(
                  width: 210,
                  height: 210,
                  child: Stack(
                    children: [
                      Container(
                        width: 210,
                        height: 210,
                        decoration: const BoxDecoration(
                          color: VistaColors.cardFill,
                          shape: BoxShape.circle,
                        ),
                      ),
                      Positioned(
                        top: -12,
                        right: -12,
                        child: Container(
                          width: 112,
                          height: 112,
                          decoration: const BoxDecoration(
                            color: VistaColors.dark,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                      const Positioned(
                        left: 16,
                        bottom: 34,
                        child: VistaDotGrid(
                          width: 84,
                          height: 70,
                          step: 14,
                          dotColor: Color(0x668A9199),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          SafeArea(
            child: FocusTraversalGroup(
              child: LayoutBuilder(
                builder: (context, viewport) {
                  return SingleChildScrollView(
                    child: Center(
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          maxWidth: 460,
                          minHeight: viewport.maxHeight,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(24, 4, 24, 20),
                          child: AutofillGroup(
                            child: Form(
                              key: _formKey,
                              child: Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Align(
                                        alignment: Alignment.centerLeft,
                                        child: Transform.translate(
                                          offset: const Offset(-12, 0),
                                          child: IconButton(
                                            tooltip: 'Kembali',
                                            onPressed: () {
                                              if (Navigator.of(context)
                                                  .canPop()) {
                                                Navigator.of(context).pop();
                                              } else {
                                                Navigator.of(context)
                                                    .pushReplacement(
                                                  VistaPageRoute<void>(
                                                    builder: (_) =>
                                                        const OnboardingPage(),
                                                  ),
                                                );
                                              }
                                            },
                                            icon: const Icon(
                                              Icons.chevron_left_rounded,
                                              size: 26,
                                              color: VistaColors.inkPrimary,
                                            ),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: 12),
                                      const VistaReveal(
                                        child: VistaBrandHeader(
                                          logoSize: 28,
                                          fontSize: 15,
                                        ),
                                      ),
                                      const SizedBox(height: 14),
                                      VistaReveal(
                                        delay: const Duration(milliseconds: 50),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Semantics(
                                              header: true,
                                              child: const Text(
                                                'Masuk ke Vista.',
                                                style:
                                                    VistaTextStyles.displayTitle,
                                              ),
                                            ),
                                            const SizedBox(height: 8),
                                            const Text(
                                              'Akses penyewaan kameramu atau kelola studio rental terverifikasi.',
                                              style: VistaTextStyles.body,
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(height: 24),
                                      AnimatedSize(
                                        duration:
                                            const Duration(milliseconds: 200),
                                        curve: Curves.easeOutCubic,
                                        child: _errorBanner == null
                                            ? const SizedBox.shrink()
                                            : Padding(
                                                padding: const EdgeInsets.only(
                                                  bottom: 16,
                                                ),
                                                child: Semantics(
                                                  container: true,
                                                  liveRegion: true,
                                                  child: Container(
                                                    width: double.infinity,
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                      horizontal: 14,
                                                      vertical: 12,
                                                    ),
                                                    decoration: BoxDecoration(
                                                      color:
                                                          VistaColors.dangerBg,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                        10,
                                                      ),
                                                    ),
                                                    child: Row(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        const Icon(
                                                          Icons.error_outline,
                                                          size: 18,
                                                          color: VistaColors
                                                              .dangerInk,
                                                        ),
                                                        const SizedBox(
                                                          width: 8,
                                                        ),
                                                        Expanded(
                                                          child: Text(
                                                            _errorBanner!,
                                                            style:
                                                                const TextStyle(
                                                              fontSize: 13,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                              color: VistaColors
                                                                  .dangerInk,
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ),
                                      ),
                                      VistaReveal(
                                        delay:
                                            const Duration(milliseconds: 100),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            const Text(
                                              'Alamat Email',
                                              style: VistaTextStyles.label,
                                            ),
                                            const SizedBox(height: 8),
                                            TextFormField(
                                              key: const Key(
                                                'login_email_field',
                                              ),
                                              controller: _emailController,
                                              focusNode: _emailFocus,
                                              keyboardType:
                                                  TextInputType.emailAddress,
                                              textInputAction:
                                                  TextInputAction.next,
                                              autofillHints: const [
                                                AutofillHints.email,
                                              ],
                                              onFieldSubmitted: (_) =>
                                                  _passwordFocus.requestFocus(),
                                              decoration: const InputDecoration(
                                                hintText: 'nama@contoh.com',
                                              ),
                                              validator: (value) {
                                                final v = value?.trim() ?? '';
                                                if (v.isEmpty) {
                                                  return 'Alamat email wajib diisi';
                                                }
                                                if (!v.contains('@') ||
                                                    !v.contains('.')) {
                                                  return 'Format email tidak valid';
                                                }
                                                return null;
                                              },
                                            ),
                                            const SizedBox(height: 16),
                                            const Text(
                                              'Kata Sandi',
                                              style: VistaTextStyles.label,
                                            ),
                                            const SizedBox(height: 8),
                                            TextFormField(
                                              key: const Key(
                                                'login_password_field',
                                              ),
                                              controller: _passwordController,
                                              focusNode: _passwordFocus,
                                              obscureText: _obscurePassword,
                                              textInputAction:
                                                  TextInputAction.done,
                                              autofillHints: const [
                                                AutofillHints.password,
                                              ],
                                              onFieldSubmitted: (_) =>
                                                  _handleLogin(),
                                              decoration: InputDecoration(
                                                hintText: 'Masukkan kata sandi',
                                                suffixIcon: TextButton(
                                                  key: const Key(
                                                    'toggle_password_button',
                                                  ),
                                                  onPressed: () => setState(
                                                    () => _obscurePassword =
                                                        !_obscurePassword,
                                                  ),
                                                  style: TextButton.styleFrom(
                                                    foregroundColor:
                                                        VistaColors.accentTeal,
                                                    minimumSize:
                                                        const Size(60, 48),
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                      horizontal: 14,
                                                    ),
                                                  ),
                                                  child: Text(
                                                    _obscurePassword
                                                        ? 'Lihat'
                                                        : 'Tutup',
                                                    style: const TextStyle(
                                                      fontSize: 13,
                                                      fontWeight:
                                                          FontWeight.w700,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              validator: (value) {
                                                final v = value ?? '';
                                                if (v.isEmpty) {
                                                  return 'Kata sandi wajib diisi';
                                                }
                                                if (v.length < 6) {
                                                  return 'Kata sandi minimal 6 karakter';
                                                }
                                                return null;
                                              },
                                            ),
                                            const SizedBox(height: 8),
                                            SizedBox(
                                              width: double.infinity,
                                              child: Wrap(
                                                alignment:
                                                    WrapAlignment.spaceBetween,
                                                crossAxisAlignment:
                                                    WrapCrossAlignment.center,
                                                spacing: 8,
                                                children: [
                                                  MergeSemantics(
                                                    child: InkWell(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                        10,
                                                      ),
                                                      onTap: () => setState(
                                                        () => _rememberMe =
                                                            !_rememberMe,
                                                      ),
                                                      child: ConstrainedBox(
                                                        constraints:
                                                            const BoxConstraints(
                                                          minHeight: 48,
                                                        ),
                                                        child: Row(
                                                          mainAxisSize:
                                                              MainAxisSize.min,
                                                          children: [
                                                            Checkbox(
                                                              value:
                                                                  _rememberMe,
                                                              semanticLabel:
                                                                  'Ingat saya',
                                                              activeColor:
                                                                  VistaColors
                                                                      .accentTeal,
                                                              shape:
                                                                  RoundedRectangleBorder(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                  5,
                                                                ),
                                                              ),
                                                              onChanged: (v) =>
                                                                  setState(
                                                                () =>
                                                                    _rememberMe =
                                                                        v ??
                                                                            false,
                                                              ),
                                                            ),
                                                            const Flexible(
                                                              child:
                                                                  ExcludeSemantics(
                                                                child: Text(
                                                                  'Ingat saya',
                                                                  style:
                                                                      TextStyle(
                                                                    fontSize:
                                                                        13,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w500,
                                                                    color: VistaColors
                                                                        .inkSecondary,
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                            const SizedBox(
                                                              width: 8,
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  TextButton(
                                                    key: const Key(
                                                      'forgot_password_button',
                                                    ),
                                                    onPressed:
                                                        _openRecoveryPage,
                                                    child: const Text(
                                                      'Lupa kata sandi?',
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            const SizedBox(height: 14),
                                            VistaPressable(
                                              child: SizedBox(
                                                width: double.infinity,
                                                child: ElevatedButton(
                                                  key: const Key(
                                                    'login_submit_button',
                                                  ),
                                                  onPressed: _handleLogin,
                                                  child: const Text('MASUK'),
                                                ),
                                              ),
                                            ),
                                            const SizedBox(height: 10),
                                            const Center(
                                              child: Text(
                                                'Akses penyewa & pemilik toko dikenali otomatis.',
                                                textAlign: TextAlign.center,
                                                style: VistaTextStyles.caption,
                                              ),
                                            ),
                                            const SizedBox(height: 18),
                                            const Row(
                                              children: [
                                                Expanded(
                                                  child: Divider(
                                                    color: VistaColors
                                                        .borderHairline,
                                                  ),
                                                ),
                                                Padding(
                                                  padding: EdgeInsets.symmetric(
                                                    horizontal: 14,
                                                  ),
                                                  child: Text(
                                                    'atau',
                                                    style:
                                                        VistaTextStyles.caption,
                                                  ),
                                                ),
                                                Expanded(
                                                  child: Divider(
                                                    color: VistaColors
                                                        .borderHairline,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            const SizedBox(height: 16),
                                            VistaPressable(
                                              child: SizedBox(
                                                width: double.infinity,
                                                child: OutlinedButton(
                                                  key: const Key(
                                                    'login_google_button',
                                                  ),
                                                  onPressed: _handleGoogleLogin,
                                                  child: const Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    children: [
                                                      GoogleLogoIcon(size: 19),
                                                      SizedBox(width: 12),
                                                      Flexible(
                                                        child: Text(
                                                          'Lanjutkan dengan Google',
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                          style: TextStyle(
                                                            fontSize: 13.5,
                                                            fontWeight:
                                                                FontWeight.w700,
                                                            letterSpacing: 0,
                                                            color: VistaColors
                                                                .inkPrimary,
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                            const SizedBox(height: 18),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  Center(
                                    child: Wrap(
                                      crossAxisAlignment:
                                          WrapCrossAlignment.center,
                                      alignment: WrapAlignment.center,
                                      children: [
                                        const Text(
                                          'Baru di Vista?',
                                          style: VistaTextStyles.body,
                                        ),
                                        TextButton(
                                          key: const Key(
                                            'go_to_register_button',
                                          ),
                                          onPressed: () {
                                            Navigator.of(context).push(
                                              VistaPageRoute<void>(
                                                builder: (_) =>
                                                    const RegisterPage(),
                                              ),
                                            );
                                          },
                                          child: const Text('Buat akun baru'),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
