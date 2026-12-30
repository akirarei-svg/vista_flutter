import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vista_flutter/main.dart';
import 'package:vista_flutter/pages/home_page.dart';
import 'package:vista_flutter/pages/login_page.dart';
import 'package:vista_flutter/pages/onboarding_page.dart';
import 'package:vista_flutter/pages/register_page.dart';
import 'package:vista_flutter/pages/search_page.dart';
import 'package:vista_flutter/pages/splash_page.dart';
import 'package:vista_flutter/pages/verification_page.dart';

void main() {
  group('Splash & Onboarding (Sheet 1)', () {
    testWidgets('SplashPage auto-navigates to OnboardingPage', (tester) async {
      await tester.pumpWidget(const VistaApp(initialRoute: SplashPage.routeName));

      expect(find.text('VISTA'), findsOneWidget);
      expect(
        find.text('Abadikan Lebih Banyak, Tanpa Khawatir.'),
        findsOneWidget,
      );

      await tester.pumpAndSettle();
      expect(find.text('Pilih gear sesuai\nkebutuhanmu.'), findsOneWidget);
    });

    testWidgets('OnboardingPage cycles Step 1/3 -> 2/3 -> 3/3 -> Login',
        (tester) async {
      await tester.pumpWidget(
        const VistaApp(initialRoute: OnboardingPage.routeName),
      );
      await tester.pumpAndSettle();

      // Step 1/3
      expect(find.text('Step 1/3'), findsOneWidget);
      expect(find.text('Pilih gear sesuai\nkebutuhanmu.'), findsOneWidget);
      await tester.tap(find.byKey(const Key('onboarding_next_button')));
      await tester.pumpAndSettle();

      // Step 2/3
      expect(find.text('Step 2/3'), findsOneWidget);
      expect(find.text('Anti Bentrok'), findsOneWidget);
      await tester.tap(find.byKey(const Key('onboarding_next_button')));
      await tester.pumpAndSettle();

      // Step 3/3 -> MASUK AKUN -> LoginPage
      expect(find.text('Step 3/3'), findsOneWidget);
      expect(find.text('QR Pass'), findsOneWidget);
      expect(find.text('Ambil & kembali\ncukup scan QR.'), findsOneWidget);
      await tester.tap(find.byKey(const Key('onboarding_login_button')));
      await tester.pumpAndSettle();

      expect(find.text('Masuk ke Vista.'), findsOneWidget);
    });

    testWidgets('OnboardingPage meets accessibility guidelines', (tester) async {
      final handle = tester.ensureSemantics();
      await tester.pumpWidget(
        const VistaApp(initialRoute: OnboardingPage.routeName),
      );
      await tester.pumpAndSettle();

      await expectLater(tester, meetsGuideline(textContrastGuideline));
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));

      handle.dispose();
    });
  });

  group('Auth: Login, Register & Verification (Sheet 1)', () {
    testWidgets('LoginPage validates form and navigates to HomePage',
        (tester) async {
      await tester.pumpWidget(const VistaApp(initialRoute: LoginPage.routeName));
      await tester.pumpAndSettle();

      expect(find.text('Masuk ke Vista.'), findsOneWidget);
      expect(find.text('Lanjutkan dengan Google'), findsOneWidget);
      expect(find.text('Buat akun baru'), findsOneWidget);

      await tester.enterText(find.byKey(const Key('login_email_field')), '');
      await tester.ensureVisible(find.byKey(const Key('login_submit_button')));
      await tester.tap(find.byKey(const Key('login_submit_button')));
      await tester.pumpAndSettle();
      expect(find.text('Alamat email wajib diisi'), findsOneWidget);

      await tester.enterText(
        find.byKey(const Key('login_email_field')),
        'raka@vista.id',
      );
      await tester.ensureVisible(find.byKey(const Key('login_submit_button')));
      await tester.tap(find.byKey(const Key('login_submit_button')));
      await tester.pumpAndSettle();

      expect(find.text('Gear Populer'), findsOneWidget);
      expect(find.text('Studio Terverifikasi'), findsWidgets);
    });

    testWidgets('LoginPage, RegisterPage, VerificationPage meet a11y guidelines',
        (tester) async {
      final handle = tester.ensureSemantics();

      for (final route in [
        LoginPage.routeName,
        RegisterPage.routeName,
        VerificationPage.routeName,
      ]) {
        await tester.pumpWidget(VistaApp(initialRoute: route));
        await tester.pumpAndSettle();
        await expectLater(tester, meetsGuideline(textContrastGuideline));
        await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
        await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      }

      handle.dispose();
    });
  });

  group('Core App: Beranda, Pencarian, Jelajah, Sewaan, Profil (Sheets 2–4)',
      () {
    testWidgets('End-to-end flow across all 4 tabs and subpages',
        (tester) async {
      await tester.pumpWidget(const VistaApp(initialRoute: HomePage.routeName));
      await tester.pumpAndSettle();

      // Beranda
      expect(find.text('Gear siap pakai\nlintas studio.'), findsOneWidget);
      expect(find.text('Sony Alpha 7R V'), findsOneWidget);
      expect(find.text('FE 24-70mm GM II'), findsOneWidget);

      // Filter kategori Lensa
      await tester.tap(find.text('Lensa'));
      await tester.pumpAndSettle();
      expect(find.text('FE 24-70mm GM II'), findsOneWidget);
      expect(find.text('Sony Alpha 7R V'), findsNothing);

      // SearchPage
      await tester.tap(find.byKey(const Key('home_search_field')));
      await tester.pumpAndSettle();
      expect(find.text('Pencarian'), findsOneWidget);
      expect(find.text('Fujifilm X-H2'), findsOneWidget);
      expect(find.text('GN60 Flash LED'), findsOneWidget);

      await tester.tap(find.byKey(const Key('search_cancel_button')));
      await tester.pumpAndSettle();

      // Jelajah Studio -> Peta Studio (Yogyakarta)
      await tester.tap(find.byKey(const Key('nav_tab_jelajah')));
      await tester.pumpAndSettle();
      expect(find.text('Jelajah Studio.'), findsOneWidget);
      expect(find.text('ApertureLab Jogja'), findsOneWidget);

      await tester.tap(find.byKey(const Key('explore_mode_peta')));
      await tester.pumpAndSettle();
      expect(find.text('Peta Studio'), findsOneWidget);
      expect(find.text('Arah Lokasi'), findsOneWidget);

      // Sewaan Saya -> Pass QR -> Perpanjang Sewa
      await tester.tap(find.byKey(const Key('nav_tab_sewaan')));
      await tester.pumpAndSettle();
      expect(find.text('Sewaan Saya.'), findsOneWidget);
      expect(find.text('2 Aktif'), findsOneWidget);

      await tester.tap(find.byKey(const Key('rental_primary_vst-2409')));
      await tester.pumpAndSettle();
      expect(find.text('Siap Diambil.'), findsOneWidget);
      expect(find.text('Pass QR Sewa'), findsOneWidget);

      await tester.ensureVisible(find.byKey(const Key('qr_extend_button')));
      await tester.tap(find.byKey(const Key('qr_extend_button')));
      await tester.pumpAndSettle();
      expect(find.text('Perpanjang sewa.'), findsOneWidget);
      expect(find.text('Rp 900.000'), findsOneWidget);

      await tester.tap(find.byKey(const Key('extend_days_3')));
      await tester.pumpAndSettle();
      expect(find.text('Rp 1.350.000'), findsOneWidget);

      await tester.tap(find.byKey(const Key('submit_extend_button')));
      await tester.pumpAndSettle();
      // Wait for floating snackbar to dismiss before navigating further
      await tester.pump(const Duration(seconds: 4));
      await tester.pumpAndSettle();
      // Back from QR Pass to Sewaan
      await tester.tap(find.byKey(const Key('vista_back_button')));
      await tester.pumpAndSettle();

      // Profil -> Edit Profil
      await tester.tap(find.byKey(const Key('nav_tab_profil')));
      await tester.pumpAndSettle();
      expect(find.text('Profil.'), findsOneWidget);
      expect(find.text('Raka Adriansyah'), findsOneWidget);

      await tester.tap(find.byKey(const Key('profile_menu_Edit Profil Pengguna')));
      await tester.pumpAndSettle();
      expect(find.text('Edit Profil'), findsOneWidget);
      await tester.enterText(
        find.byKey(const Key('edit_profile_name')),
        'Raka Pratama',
      );
      await tester.tap(find.byKey(const Key('save_profile_button')));
      await tester.pumpAndSettle();
      expect(find.text('Raka Pratama'), findsOneWidget);
    });

    testWidgets('HomePage and SearchPage meet accessibility guidelines',
        (tester) async {
      final handle = tester.ensureSemantics();

      await tester.pumpWidget(const VistaApp(initialRoute: HomePage.routeName));
      await tester.pumpAndSettle();
      await expectLater(tester, meetsGuideline(textContrastGuideline));
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));

      await tester.pumpWidget(
        const VistaApp(initialRoute: SearchPage.routeName),
      );
      await tester.pumpAndSettle();
      await expectLater(tester, meetsGuideline(textContrastGuideline));
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));

      handle.dispose();
    });

    testWidgets('No layout overflow at 2.0x text scale on LoginPage & HomePage',
        (tester) async {
      tester.view.physicalSize = const Size(393, 852);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        const MediaQuery(
          data: MediaQueryData(textScaler: TextScaler.linear(2.0)),
          child: VistaApp(initialRoute: LoginPage.routeName),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);

      await tester.pumpWidget(
        const MediaQuery(
          data: MediaQueryData(textScaler: TextScaler.linear(2.0)),
          child: VistaApp(initialRoute: HomePage.routeName),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  });
}
