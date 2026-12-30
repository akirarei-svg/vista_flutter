import 'package:flutter/material.dart';
import '../theme/vista_theme.dart';
import '../widgets/gear_artwork.dart';
import '../widgets/vista_chrome.dart';
import '../widgets/vista_motion.dart';
import 'home_page.dart';
import 'login_page.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  static const String routeName = '/onboarding';

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _goToLogin() {
    Navigator.of(context).pushReplacement(
      VistaPageRoute<void>(builder: (_) => const LoginPage()),
    );
  }

  void _goToHome() {
    Navigator.of(context).pushReplacement(
      VistaPageRoute<void>(builder: (_) => const HomePage()),
    );
  }

  void _handleNext() {
    if (_currentIndex < 2) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 280),
        curve: Curves.easeOutCubic,
      );
    } else {
      _goToHome();
    }
  }

  void _handleBack() {
    if (_currentIndex > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 240),
        curve: Curves.easeOutCubic,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLast = _currentIndex == 2;

    return Scaffold(
      backgroundColor: VistaColors.surface,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: Column(
              children: [
                VistaTopBar(
                  showBack: _currentIndex > 0,
                  onBack: _handleBack,
                  title: 'Step ${_currentIndex + 1}/3',
                  trailing: TextButton(
                    key: const Key('onboarding_skip_button'),
                    onPressed: _goToLogin,
                    child: Text(isLast ? 'Masuk' : 'Lewati'),
                  ),
                ),
                Expanded(
                  child: PageView(
                    key: const Key('onboarding_pageview'),
                    controller: _pageController,
                    onPageChanged: (index) =>
                        setState(() => _currentIndex = index),
                    children: [
                      _StepOneSlide(onArrowTap: _handleNext),
                      const _StepTwoSlide(),
                      const _StepThreeSlide(),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 8, 24, 20),
                  child: AnimatedSwitcher(
                    duration: MediaQuery.disableAnimationsOf(context)
                        ? Duration.zero
                        : const Duration(milliseconds: 200),
                    child: isLast
                        ? Column(
                            key: const ValueKey<String>('step3_ctas'),
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              VistaPressable(
                                child: SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton(
                                    key: const Key('onboarding_next_button'),
                                    onPressed: _goToHome,
                                    child: const Text('JELAJAHI KATALOG'),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 10),
                              VistaPressable(
                                child: SizedBox(
                                  width: double.infinity,
                                  child: OutlinedButton(
                                    key: const Key('onboarding_login_button'),
                                    onPressed: _goToLogin,
                                    child: const Text('MASUK AKUN'),
                                  ),
                                ),
                              ),
                            ],
                          )
                        : VistaPressable(
                            key: const ValueKey<String>('step12_cta'),
                            child: SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                key: const Key('onboarding_next_button'),
                                onPressed: _handleNext,
                                child: const Text('NEXT STEP'),
                              ),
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

class _StepOneSlide extends StatelessWidget {
  const _StepOneSlide({required this.onArrowTap});

  final VoidCallback onArrowTap;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 250,
            width: double.infinity,
            child: Stack(
              alignment: Alignment.center,
              children: [
                const Positioned(
                  top: 8,
                  left: 0,
                  child: VistaDotGrid(width: 150, height: 150, step: 15),
                ),
                Container(
                  width: 184,
                  height: 184,
                  decoration: BoxDecoration(
                    color: VistaColors.surface,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x0A111315),
                        blurRadius: 24,
                        offset: Offset(0, 10),
                      ),
                    ],
                  ),
                  child: const Center(
                    child: GearArtwork(
                      type: GearArtworkType.mirrorlessCamera,
                      size: 146,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          Semantics(
            button: true,
            label: 'Langkah berikutnya',
            child: Material(
              color: VistaColors.dark,
              shape: const CircleBorder(),
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: onArrowTap,
                child: const SizedBox(
                  width: 48,
                  height: 48,
                  child: Icon(
                    Icons.arrow_forward_rounded,
                    color: VistaColors.inkOnDark,
                    size: 22,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Semantics(
            header: true,
            child: const Text(
              'Pilih gear sesuai\nkebutuhanmu.',
              style: VistaTextStyles.displayTitle,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Bandingkan ketersediaan kamera mirrorless, lensa prime, hingga lighting dari puluhan studio terverifikasi secara real-time.',
            style: VistaTextStyles.body,
          ),
        ],
      ),
    );
  }
}

class _StepTwoSlide extends StatelessWidget {
  const _StepTwoSlide();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.only(top: 12, bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Full-bleed overlapping obsidian ("Anti Bentrok") & light grey circles + straddling dot grid
          SizedBox(
            height: 350,
            width: double.infinity,
            child: ClipRect(
              child: Stack(
                children: [
                  Positioned(
                    right: -76,
                    top: 18,
                    child: Container(
                      width: 308,
                      height: 308,
                      decoration: const BoxDecoration(
                        color: VistaColors.subtle,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                  Positioned(
                    left: -72,
                    top: 14,
                    child: Container(
                      width: 306,
                      height: 306,
                      decoration: const BoxDecoration(
                        color: VistaColors.dark,
                        shape: BoxShape.circle,
                      ),
                      alignment: Alignment.center,
                      child: const Padding(
                        padding: EdgeInsets.only(left: 56),
                        child: Text(
                          'Anti Bentrok',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            color: VistaColors.inkOnDark,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const Positioned(
                    left: 196,
                    top: 96,
                    child: VistaDotGrid(
                      width: 112,
                      height: 112,
                      step: 14,
                      dotColor: Color(0x738A9199),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 36),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                _ChecklistRow(
                  text: 'Kunci slot otomatis 15 menit saat memilih pembayaran.',
                  badgeColor: VistaColors.dark,
                ),
                Divider(height: 36, color: VistaColors.borderHairline),
                _ChecklistRow(
                  text:
                      'Verifikasi KYC sekali saja, berlaku di semua studio mitra.',
                  badgeColor: VistaColors.accentTeal,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ChecklistRow extends StatelessWidget {
  const _ChecklistRow({
    required this.text,
    required this.badgeColor,
  });

  final String text;
  final Color badgeColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w500,
              color: VistaColors.inkPrimary,
              height: 1.45,
            ),
          ),
        ),
        const SizedBox(width: 16),
        ExcludeSemantics(
          child: Container(
            width: 26,
            height: 26,
            decoration: BoxDecoration(
              color: badgeColor,
              borderRadius: BorderRadius.circular(7),
            ),
            child: const Icon(
              Icons.check_rounded,
              size: 16,
              color: VistaColors.inkOnDark,
            ),
          ),
        ),
      ],
    );
  }
}

class _StepThreeSlide extends StatelessWidget {
  const _StepThreeSlide();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.only(top: 12, bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Full-bleed overlapping mint & deep teal ("QR Pass") circles + dot grid
          SizedBox(
            height: 368,
            width: double.infinity,
            child: ClipRect(
              child: Stack(
                children: [
                  Positioned(
                    left: -76,
                    top: 16,
                    child: Container(
                      width: 332,
                      height: 332,
                      decoration: const BoxDecoration(
                        color: VistaColors.accentTealTint,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                  const Positioned(
                    left: 34,
                    top: 66,
                    child: VistaDotGrid(
                      width: 138,
                      height: 124,
                      step: 15,
                      dotColor: Color(0x668A9199),
                    ),
                  ),
                  Positioned(
                    right: -28,
                    top: 48,
                    child: Container(
                      width: 244,
                      height: 244,
                      decoration: const BoxDecoration(
                        color: VistaColors.accentTeal,
                        shape: BoxShape.circle,
                      ),
                      alignment: Alignment.centerLeft,
                      child: const Padding(
                        padding: EdgeInsets.only(left: 30),
                        child: Text(
                          'QR Pass',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            color: VistaColors.inkOnDark,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Semantics(
                  header: true,
                  child: const Text(
                    'Ambil & kembali\ncukup scan QR.',
                    style: VistaTextStyles.displayTitle,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Bayar fleksibel via QRIS, Virtual Account, atau tunai di counter toko dengan jaminan deposit transparan.',
                  style: VistaTextStyles.body,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
