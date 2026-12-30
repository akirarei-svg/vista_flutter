import 'package:flutter/material.dart';
import 'pages/home_page.dart';
import 'pages/login_page.dart';
import 'pages/onboarding_page.dart';
import 'pages/owner_shell_page.dart';
import 'pages/register_page.dart';
import 'pages/search_page.dart';
import 'pages/splash_page.dart';
import 'pages/verification_page.dart';
import 'theme/vista_theme.dart';
import 'widgets/vista_motion.dart';

void main() {
  runApp(const VistaApp());
}

class VistaApp extends StatelessWidget {
  const VistaApp({
    super.key,
    this.initialRoute = SplashPage.routeName,
  });

  final String initialRoute;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<VistaPalette>(
      valueListenable: VistaPaletteController.instance,
      builder: (context, palette, _) {
        return MaterialApp(
          title: 'VISTA',
          debugShowCheckedModeBanner: false,
          theme: VistaTheme.fromPalette(palette),
          initialRoute: initialRoute,
          onGenerateRoute: (settings) {
            return switch (settings.name) {
              SplashPage.routeName => VistaPageRoute<void>(
                  settings: settings,
                  fadeOnly: true,
                  builder: (_) => const SplashPage(),
                ),
              OnboardingPage.routeName => VistaPageRoute<void>(
                  settings: settings,
                  fadeOnly: true,
                  builder: (_) => const OnboardingPage(),
                ),
              RegisterPage.routeName => VistaPageRoute<void>(
                  settings: settings,
                  builder: (_) => const RegisterPage(),
                ),
              VerificationPage.routeName => VistaPageRoute<void>(
                  settings: settings,
                  builder: (_) => const VerificationPage(),
                ),
              HomePage.routeName => VistaPageRoute<void>(
                  settings: settings,
                  builder: (_) => const HomePage(),
                ),
              OwnerShellPage.routeName => VistaPageRoute<void>(
                  settings: settings,
                  builder: (_) => const OwnerShellPage(),
                ),
              SearchPage.routeName => VistaPageRoute<void>(
                  settings: settings,
                  builder: (_) => const SearchPage(),
                ),
              _ => VistaPageRoute<void>(
                  settings: settings,
                  builder: (_) => const LoginPage(),
                ),
            };
          },
        );
      },
    );
  }
}
