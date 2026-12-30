import 'package:flutter/material.dart';
import 'palettes/expanded_optical_palette.dart';
import 'palettes/vista_palette.dart';

export 'palettes/expanded_optical_palette.dart';
export 'palettes/fujifilm_chrome_palette.dart';
export 'palettes/kodak_portra_palette.dart';
export 'palettes/leica_darkroom_palette.dart';
export 'palettes/vista_palette.dart';

/// Strict 8-point spatial grid tokens (4pt micro sub-step where needed).
abstract final class VistaSpace {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double base = 16;
  static const double lg = 24;
  static const double xl = 32;
  static const double xxl = 48;
}

/// Deliberate border-radius hierarchy (never uniform pills everywhere).
abstract final class VistaRadius {
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double pill = 999;
}

/// Core palette: 3 neutrals (#FFFFFF, #F4F5F6, #111315) + 1 deliberate accent (#0B7A75)
/// + semantic warning/danger strictly for real operational states.
/// All foreground/background pairs verified >= 4.5:1 WCAG AA.
abstract final class VistaColors {
  static const Color canvas = Color(0xFFFFFFFF);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color subtle = Color(0xFFF4F5F6);
  static const Color cardFill = Color(0xFFF4F5F6);
  static const Color inputFill = Color(0xFFF4F5F6);
  static const Color dark = Color(0xFF111315);
  static const Color darkElevated = Color(0xFF1E1F22);

  static const Color inkPrimary = Color(0xFF111315);
  static const Color inkSecondary = Color(0xFF525860);
  static const Color inkMuted = Color(0xFF5E656E);
  static const Color inkOnDark = Color(0xFFFFFFFF);
  static const Color inkOnDarkMuted = Color(0xFFC4CBD4);

  static const Color borderHairline = Color(0xFFE8EBEE);

  static const Color accentTeal = Color(0xFF0B7A75);
  static const Color accentTealDeep = Color(0xFF085E5A);
  static const Color accentTealTint = Color(0xFFE6F4F3);
  static const Color accentTealBright = Color(0xFF5EEAD4);
  static const Color accentOnDarkSoft = Color(0x660B7A75);

  static const Color warningBg = Color(0xFFFEF3C7);
  static const Color warningInk = Color(0xFF92400E);
  static const Color dangerBg = Color(0xFFFEE2E2);
  static const Color dangerInk = Color(0xFF991B1B);
}

/// Strict 6-step modular integer type scale: 28 / 24 / 20 / 16 / 14 / 12 (+ 11 micro).
abstract final class VistaTextStyles {
  static const List<FontFeature> tabular = <FontFeature>[
    FontFeature.tabularFigures(),
  ];

  static const TextStyle wordmark = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w800,
    letterSpacing: 3.2,
    color: VistaColors.inkPrimary,
    height: 1.1,
  );

  static const TextStyle heroMetric = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.w800,
    letterSpacing: -0.6,
    color: VistaColors.inkPrimary,
    fontFeatures: tabular,
    height: 1.15,
  );

  static const TextStyle displayTitle = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w800,
    letterSpacing: -0.5,
    color: VistaColors.inkPrimary,
    height: 1.2,
  );

  static const TextStyle pageTitle = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w800,
    letterSpacing: -0.35,
    color: VistaColors.inkPrimary,
    height: 1.25,
  );

  static const TextStyle sectionTitle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.2,
    color: VistaColors.inkPrimary,
    height: 1.3,
  );

  static const TextStyle cardTitle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w700,
    color: VistaColors.inkPrimary,
    height: 1.3,
  );

  static const TextStyle price = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w800,
    color: VistaColors.accentTeal,
    fontFeatures: tabular,
    height: 1.25,
  );

  static const TextStyle body = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: VistaColors.inkSecondary,
    height: 1.45,
  );

  static const TextStyle label = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    color: VistaColors.inkPrimary,
    height: 1.33,
  );

  static const TextStyle caption = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: VistaColors.inkSecondary,
    fontFeatures: tabular,
    height: 1.33,
  );

  static const TextStyle link = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w700,
    color: VistaColors.accentTeal,
    height: 1.33,
  );

  static const TextStyle micro = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w700,
    color: VistaColors.inkSecondary,
    height: 1.2,
  );
}

abstract final class VistaTheme {
  /// Compact editorial button (40px visual height, 48dp padded WCAG tap target).
  static ButtonStyle compactElevated({
    Color backgroundColor = VistaColors.dark,
    Color foregroundColor = VistaColors.inkOnDark,
    double minWidth = 72,
    double height = 40,
    EdgeInsetsGeometry padding =
        const EdgeInsets.symmetric(horizontal: VistaSpace.base),
    double letterSpacing = 0.8,
  }) {
    return ElevatedButton.styleFrom(
      backgroundColor: backgroundColor,
      foregroundColor: foregroundColor,
      elevation: 0,
      minimumSize: Size(minWidth, height),
      padding: padding,
      tapTargetSize: MaterialTapTargetSize.padded,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(VistaRadius.sm),
      ),
      textStyle: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w700,
        letterSpacing: letterSpacing,
      ),
    );
  }

  /// Compact outlined button (40px visual height, 48dp padded WCAG tap target).
  static ButtonStyle compactOutlined({
    double minWidth = 72,
    double height = 40,
    EdgeInsetsGeometry padding =
        const EdgeInsets.symmetric(horizontal: VistaSpace.base),
  }) {
    return OutlinedButton.styleFrom(
      backgroundColor: VistaColors.surface,
      foregroundColor: VistaColors.inkPrimary,
      minimumSize: Size(minWidth, height),
      padding: padding,
      tapTargetSize: MaterialTapTargetSize.padded,
      side: const BorderSide(color: VistaColors.borderHairline, width: 1.1),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(VistaRadius.sm),
      ),
      textStyle: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.2,
      ),
    );
  }

  static ThemeData light() => fromPalette(expandedOpticalPalette);

  static ThemeData fromPalette(VistaPalette p) {
    final colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary: p.dark,
      onPrimary: p.inkOnDark,
      secondary: p.accentPrimary,
      onSecondary: p.inkOnDark,
      tertiary: p.accentSecondary,
      onTertiary: p.inkOnDark,
      error: p.dangerInk,
      onError: p.inkOnDark,
      surface: p.surface,
      onSurface: p.inkPrimary,
      surfaceContainerHighest: p.subtle,
      onSurfaceVariant: p.inkSecondary,
      outline: p.borderHairline,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: p.canvas,
      dividerColor: p.borderHairline,
      extensions: <ThemeExtension<dynamic>>[p],
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: p.subtle,
        hintStyle: TextStyle(
          fontSize: 14,
          color: p.inkMuted,
          fontWeight: FontWeight.w400,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: VistaSpace.base,
          vertical: VistaSpace.md,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(VistaRadius.sm),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(VistaRadius.sm),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(VistaRadius.sm),
          borderSide: BorderSide(
            color: p.dark,
            width: 1.5,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(VistaRadius.sm),
          borderSide: BorderSide(
            color: p.dangerInk,
            width: 1.5,
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(VistaRadius.sm),
          borderSide: BorderSide(
            color: p.dangerInk,
            width: 1.5,
          ),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: p.dark,
          foregroundColor: p.inkOnDark,
          minimumSize: const Size(double.infinity, VistaSpace.xxl),
          tapTargetSize: MaterialTapTargetSize.padded,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(VistaRadius.sm),
          ),
          textStyle: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.0,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          backgroundColor: p.surface,
          foregroundColor: p.inkPrimary,
          minimumSize: const Size(double.infinity, VistaSpace.xxl),
          tapTargetSize: MaterialTapTargetSize.padded,
          side: BorderSide(color: p.borderHairline, width: 1.1),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(VistaRadius.sm),
          ),
          textStyle: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.2,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: p.accentPrimary,
          minimumSize: const Size(VistaSpace.xxl, VistaSpace.xxl),
          padding: const EdgeInsets.symmetric(
            horizontal: VistaSpace.sm,
            vertical: VistaSpace.sm,
          ),
          textStyle: VistaTextStyles.link.copyWith(color: p.accentPrimary),
        ),
      ),
    );
  }
}
