import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/vista_theme.dart';
import '../widgets/role_segmented_control.dart';
import '../widgets/vista_chrome.dart';
import '../widgets/vista_motion.dart';
import 'home_page.dart';
import 'owner_shell_page.dart';

class VerificationPage extends StatefulWidget {
  const VerificationPage({
    super.key,
    this.email = 'raka@vista.id',
    this.userName = 'Raka Adriansyah',
    this.role = AccountRole.penyewa,
  });

  static const String routeName = '/verification';

  final String email;
  final String userName;
  final AccountRole role;

  @override
  State<VerificationPage> createState() => _VerificationPageState();
}

class _VerificationPageState extends State<VerificationPage> {
  final List<TextEditingController> _otpControllers = [
    TextEditingController(text: '4'),
    TextEditingController(text: '8'),
    TextEditingController(text: '2'),
    TextEditingController(text: '1'),
    TextEditingController(),
    TextEditingController(),
  ];
  final List<FocusNode> _otpFocusNodes =
      List.generate(6, (_) => FocusNode());
  late final TextEditingController _resetEmailController;

  @override
  void initState() {
    super.initState();
    _resetEmailController = TextEditingController(text: widget.email);
  }

  @override
  void dispose() {
    for (final c in _otpControllers) {
      c.dispose();
    }
    for (final f in _otpFocusNodes) {
      f.dispose();
    }
    _resetEmailController.dispose();
    super.dispose();
  }

  void _handleVerify() {
    Navigator.of(context).pushAndRemoveUntil(
      VistaPageRoute<void>(
        builder: (_) => widget.role == AccountRole.pemilikToko
            ? OwnerShellPage(
                ownerName: widget.userName,
                ownerEmail: widget.email,
              )
            : HomePage(
                userName: widget.userName,
                userEmail: widget.email,
                role: widget.role,
              ),
      ),
      (_) => false,
    );
  }

  void _handleResetLink() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Tautan reset kata sandi dikirim ke ${_resetEmailController.text.trim()}.',
        ),
        behavior: SnackBarBehavior.floating,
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
                const VistaTopBar(title: 'Verifikasi'),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(24, 14, 24, 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Semantics(
                          header: true,
                          child: const Text(
                            'Cek kotak masuk.',
                            style: VistaTextStyles.displayTitle,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Masukkan kode 6 digit yang dikirim ke ${widget.email}.',
                          style: VistaTextStyles.body,
                        ),
                        const SizedBox(height: 22),
                        // 6 OTP Boxes
                        Row(
                          children: List.generate(6, (index) {
                            final filled =
                                _otpControllers[index].text.isNotEmpty;
                            return Expanded(
                              child: Padding(
                                padding: EdgeInsets.only(
                                  right: index < 5 ? 8 : 0,
                                ),
                                child: TextField(
                                  key: Key('otp_box_$index'),
                                  controller: _otpControllers[index],
                                  focusNode: _otpFocusNodes[index],
                                  keyboardType: TextInputType.number,
                                  textAlign: TextAlign.center,
                                  maxLength: 1,
                                  inputFormatters: [
                                    FilteringTextInputFormatter.digitsOnly,
                                  ],
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w800,
                                    color: VistaColors.inkPrimary,
                                    fontFeatures: VistaTextStyles.tabular,
                                  ),
                                  decoration: InputDecoration(
                                    counterText: '',
                                    hintText: '·',
                                    filled: true,
                                    fillColor: filled
                                        ? VistaColors.surface
                                        : VistaColors.subtle,
                                    contentPadding: const EdgeInsets.symmetric(
                                      vertical: 14,
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(10),
                                      borderSide: filled
                                          ? const BorderSide(
                                              color: VistaColors.dark,
                                              width: 1.4,
                                            )
                                          : BorderSide.none,
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(10),
                                      borderSide: const BorderSide(
                                        color: VistaColors.accentTeal,
                                        width: 1.6,
                                      ),
                                    ),
                                  ),
                                  onChanged: (value) {
                                    setState(() {});
                                    if (value.isNotEmpty && index < 5) {
                                      _otpFocusNodes[index + 1].requestFocus();
                                    } else if (value.isEmpty && index > 0) {
                                      _otpFocusNodes[index - 1].requestFocus();
                                    }
                                  },
                                ),
                              ),
                            );
                          }),
                        ),
                        const SizedBox(height: 22),
                        VistaPressable(
                          child: SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              key: const Key('verify_submit_button'),
                              onPressed: _handleVerify,
                              child: const Text('VERIFIKASI & LANJUT'),
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Center(
                          child: TextButton(
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Kode baru telah dikirim.'),
                                  behavior: SnackBarBehavior.floating,
                                ),
                              );
                            },
                            child: const Text('Kirim ulang kode dalam 00:42'),
                          ),
                        ),
                        const SizedBox(height: 28),
                        Semantics(
                          header: true,
                          child: const Text(
                            'Atur ulang sandi.',
                            style: VistaTextStyles.pageTitle,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Masukkan email terdaftar untuk menerima tautan pemulihan.',
                          style: VistaTextStyles.body,
                        ),
                        const SizedBox(height: 16),
                        TextField(
                          controller: _resetEmailController,
                          keyboardType: TextInputType.emailAddress,
                          decoration: const InputDecoration(
                            hintText: 'raka@vista.id',
                          ),
                        ),
                        const SizedBox(height: 14),
                        VistaPressable(
                          child: SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: VistaColors.accentTeal,
                                foregroundColor: VistaColors.inkOnDark,
                              ),
                              onPressed: _handleResetLink,
                              child: const Text('KIRIM TAUTAN RESET'),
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
