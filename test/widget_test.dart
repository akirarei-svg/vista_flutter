import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vista_flutter/data/mock_catalog.dart';
import 'package:vista_flutter/data/vista_app_state.dart';
import 'package:vista_flutter/main.dart';
import 'package:vista_flutter/pages/booking_flow_pages.dart';
import 'package:vista_flutter/pages/home_page.dart';
import 'package:vista_flutter/pages/login_page.dart';
import 'package:vista_flutter/pages/onboarding_page.dart';
import 'package:vista_flutter/pages/owner_shell_page.dart';
import 'package:vista_flutter/pages/owner_subpages.dart';
import 'package:vista_flutter/pages/product_detail_page.dart';
import 'package:vista_flutter/pages/register_page.dart';
import 'package:vista_flutter/pages/search_page.dart';
import 'package:vista_flutter/pages/splash_page.dart';
import 'package:vista_flutter/pages/verification_page.dart';
import 'package:vista_flutter/theme/vista_theme.dart';

void main() {
  group('Splash & Onboarding (Sheet 1)', () {
    testWidgets('SplashPage auto-navigates to OnboardingPage', (tester) async {
      await tester.pumpWidget(
        const VistaApp(initialRoute: SplashPage.routeName),
      );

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

  group('Auth: Penyewa & Pemilik Toko Login, Register, Verification', () {
    testWidgets('LoginPage rejects wrong credentials and logs in Penyewa',
        (tester) async {
      await tester.pumpWidget(
        const VistaApp(initialRoute: LoginPage.routeName),
      );
      await tester.pumpAndSettle();

      expect(find.text('Masuk ke Vista.'), findsOneWidget);
      expect(find.text('Lanjutkan dengan Google'), findsOneWidget);
      expect(find.text('Buat akun baru'), findsOneWidget);

      // Empty validation
      await tester.enterText(find.byKey(const Key('login_email_field')), '');
      await tester.ensureVisible(find.byKey(const Key('login_submit_button')));
      await tester.tap(find.byKey(const Key('login_submit_button')));
      await tester.pumpAndSettle();
      expect(find.text('Alamat email wajib diisi'), findsOneWidget);

      // Wrong password error
      await tester.enterText(
        find.byKey(const Key('login_email_field')),
        VistaAppState.renterDemoEmail,
      );
      await tester.enterText(
        find.byKey(const Key('login_password_field')),
        'salahpassword',
      );
      await tester.ensureVisible(find.byKey(const Key('login_submit_button')));
      await tester.tap(find.byKey(const Key('login_submit_button')));
      await tester.pumpAndSettle();
      expect(find.textContaining('tidak cocok'), findsOneWidget);

      // Valid Penyewa login via quick-fill chip
      await tester.ensureVisible(find.byKey(const Key('demo_fill_renter')));
      await tester.tap(find.byKey(const Key('demo_fill_renter')));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.byKey(const Key('login_submit_button')));
      await tester.tap(find.byKey(const Key('login_submit_button')));
      await tester.pumpAndSettle();

      expect(find.text('Gear Populer'), findsOneWidget);
      expect(find.text('Studio Terverifikasi'), findsWidgets);
    });

    testWidgets('LoginPage routes Pemilik Toko directly to OwnerShellPage',
        (tester) async {
      await tester.pumpWidget(
        const VistaApp(initialRoute: LoginPage.routeName),
      );
      await tester.pumpAndSettle();

      await tester.ensureVisible(find.byKey(const Key('demo_fill_owner')));
      await tester.tap(find.byKey(const Key('demo_fill_owner')));
      await tester.pumpAndSettle();

      await tester.ensureVisible(find.byKey(const Key('login_submit_button')));
      await tester.tap(find.byKey(const Key('login_submit_button')));
      await tester.pumpAndSettle();

      expect(find.text('KinoLens Studio'), findsOneWidget);
      expect(find.text('Tren 7 Hari'), findsOneWidget);
      expect(find.text('Antrean Counter'), findsOneWidget);

      // Navigate all 4 Owner tabs
      await tester.tap(find.byKey(const Key('nav_tab_alat')));
      await tester.pumpAndSettle();
      expect(find.text('Kelola Alat.'), findsOneWidget);

      await tester.tap(find.byKey(const Key('nav_tab_pesanan')));
      await tester.pumpAndSettle();
      expect(find.text('Pesanan.'), findsOneWidget);

      await tester.tap(find.byKey(const Key('nav_tab_toko')));
      await tester.pumpAndSettle();
      expect(find.text('Profil Studio.'), findsOneWidget);

      // Back to Ringkasan -> Open Counter QR
      await tester.tap(find.byKey(const Key('nav_tab_ringkasan')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('owner_scan_qr_button')));
      await tester.pumpAndSettle();
      expect(find.text('Counter Staf QR'), findsOneWidget);
      expect(find.text('Unit Cocok ✓'), findsOneWidget);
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

  group('Renter End-to-End Flow: Catalog, Detail, Cart, Checkout, Tabs', () {
    testWidgets('End-to-end flow across all 4 tabs and new subpages',
        (tester) async {
      await tester.pumpWidget(
        const VistaApp(initialRoute: HomePage.routeName),
      );
      await tester.pumpAndSettle();

      // Beranda -> NotificationsPage & CartPage
      expect(find.text('Gear siap pakai\nlintas studio.'), findsOneWidget);
      expect(find.text('Sony Alpha 7R V'), findsOneWidget);
      await tester.tap(find.byKey(const Key('home_notifications_button')));
      await tester.pumpAndSettle();
      expect(find.text('Notifikasi'), findsOneWidget);
      await tester.tap(find.byKey(const Key('vista_back_button')));
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('home_cart_button')));
      await tester.pumpAndSettle();
      expect(find.text('Keranjang · 1 Toko'), findsOneWidget);
      await tester.tap(find.byKey(const Key('vista_back_button')));
      await tester.pumpAndSettle();

      // Product Detail -> Booking Step 1 -> Step 2 -> Step 3 -> Status -> QR Pass
      await tester.ensureVisible(find.text('Sony Alpha 7R V').first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Sony Alpha 7R V').first);
      await tester.pumpAndSettle();
      expect(find.text('Detail Peralatan'), findsOneWidget);

      await tester.ensureVisible(find.text('SEWA'));
      await tester.tap(find.text('SEWA'));
      await tester.pumpAndSettle();
      expect(find.text('Pilih tanggal sewa.'), findsOneWidget);

      await tester.ensureVisible(find.byKey(const Key('booking_step1_next')));
      await tester.tap(find.byKey(const Key('booking_step1_next')));
      await tester.pumpAndSettle();
      expect(find.text('Step 2/3 · Ringkasan'), findsOneWidget);

      await tester.ensureVisible(find.byKey(const Key('booking_step2_next')));
      await tester.tap(find.byKey(const Key('booking_step2_next')));
      await tester.pumpAndSettle();
      expect(find.text('Step 3/3 · Bayar'), findsOneWidget);

      await tester.ensureVisible(find.byKey(const Key('pay_now_button')));
      await tester.tap(find.byKey(const Key('pay_now_button')));
      await tester.pumpAndSettle();
      expect(find.text('Pembayaran\nBerhasil.'), findsOneWidget);

      await tester.tap(find.byKey(const Key('payment_success_qr')));
      await tester.pumpAndSettle();
      expect(find.text('Siap Diambil.'), findsOneWidget);

      // Return to HomePage for tab tests
      await tester.pumpWidget(
        VistaApp(key: UniqueKey(), initialRoute: HomePage.routeName),
      );
      await tester.pumpAndSettle();

      // Filter kategori Lensa
      await tester.tap(find.text('Lensa'));
      await tester.pumpAndSettle();
      expect(find.text('FE 24-70mm GM II'), findsOneWidget);
      expect(find.text('Sony Alpha 7R V'), findsNothing);

      // SearchPage -> CompareGearPage
      await tester.tap(find.byKey(const Key('home_search_field')));
      await tester.pumpAndSettle();
      expect(find.text('Pencarian'), findsOneWidget);
      await tester.tap(find.byKey(const Key('search_compare_button')));
      await tester.pumpAndSettle();
      expect(find.text('Perbandingan Gear.'), findsOneWidget);
      await tester.tap(find.byKey(const Key('vista_back_button')));
      await tester.pumpAndSettle();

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

      await tester.ensureVisible(find.byKey(const Key('qr_extend_button')));
      await tester.tap(find.byKey(const Key('qr_extend_button')));
      await tester.pumpAndSettle();
      expect(find.text('Perpanjang sewa.'), findsOneWidget);

      await tester.tap(find.byKey(const Key('extend_days_3')));
      await tester.pumpAndSettle();
      expect(find.text('Rp 1.350.000'), findsOneWidget);

      await tester.tap(find.byKey(const Key('submit_extend_button')));
      await tester.pumpAndSettle();
      await tester.pump(const Duration(seconds: 4));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('vista_back_button')));
      await tester.pumpAndSettle();

      // Profil -> KYC -> Edit Profil
      await tester.tap(find.byKey(const Key('nav_tab_profil')));
      await tester.pumpAndSettle();
      expect(find.text('Profil.'), findsOneWidget);

      await tester.tap(
        find.byKey(const Key('profile_menu_Verifikasi KYC (1x Semua Toko)')),
      );
      await tester.pumpAndSettle();
      expect(find.text('Step 1/2 · KYC'), findsOneWidget);
      await tester.tap(find.byKey(const Key('vista_back_button')));
      await tester.pumpAndSettle();

      await tester.tap(
        find.byKey(const Key('profile_menu_Edit Profil Pengguna')),
      );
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

    testWidgets(
        'HomePage, SearchPage, OwnerShellPage, Detail, Cart & Counter QR meet a11y guidelines',
        (tester) async {
      final handle = tester.ensureSemantics();

      final pages = <Widget>[
        const VistaApp(initialRoute: HomePage.routeName),
        const VistaApp(initialRoute: SearchPage.routeName),
        const VistaApp(initialRoute: OwnerShellPage.routeName),
        MaterialApp(
          theme: ThemeData(useMaterial3: true),
          home: ProductDetailPage(gear: VistaMockCatalog.gears.first),
        ),
        const MaterialApp(home: CartPage()),
        const MaterialApp(home: OwnerCounterQrPage()),
        const MaterialApp(home: OwnerFinancePage()),
        const MaterialApp(home: OwnerTransactionsPage()),
        const MaterialApp(home: OwnerAddEquipmentPage()),
      ];

      for (final page in pages) {
        await tester.pumpWidget(page);
        await tester.pumpAndSettle();
        await expectLater(tester, meetsGuideline(textContrastGuideline));
        await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
        await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      }

      handle.dispose();
    });

    testWidgets(
        'No layout overflow at 2.0x text scale on LoginPage, HomePage & OwnerShellPage',
        (tester) async {
      tester.view.physicalSize = const Size(393, 852);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      for (final route in [
        LoginPage.routeName,
        HomePage.routeName,
        OwnerShellPage.routeName,
      ]) {
        await tester.pumpWidget(
          MediaQuery(
            data: const MediaQueryData(textScaler: TextScaler.linear(2.0)),
            child: VistaApp(initialRoute: route),
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      }
    });

    testWidgets(
        'All 4 color palettes switch live and satisfy WCAG contrast & tap targets',
        (tester) async {
      final handle = tester.ensureSemantics();
      addTearDown(
        () => VistaPaletteController.instance.select(expandedOpticalPalette),
      );

      await tester.pumpWidget(
        VistaApp(key: UniqueKey(), initialRoute: HomePage.routeName),
      );
      await tester.pumpAndSettle();

      for (final palette in VistaPaletteController.all) {
        VistaPaletteController.instance.select(palette);
        await tester.pumpAndSettle();
        expect(VistaPaletteController.instance.value.id, palette.id);
        await expectLater(tester, meetsGuideline(textContrastGuideline));
        await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      }

      // Verify live switching via AccountSettingsPage palette picker UI
      await tester.tap(find.byKey(const Key('nav_tab_profil')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('profile_menu_Pengaturan Akun')));
      await tester.pumpAndSettle();
      expect(find.text('Tema Palet Warna'), findsOneWidget);

      await tester.tap(find.byKey(const Key('palette_option_leica_darkroom')));
      await tester.pumpAndSettle();
      expect(VistaPaletteController.instance.value.id, 'leica_darkroom');

      handle.dispose();
    });
  });
}
