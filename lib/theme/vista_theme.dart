import 'package:flutter/material.dart';

abstract final class VistaColors {
  static const Color canvas = Color(0xFFFFFFFF);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color subtle = Color(0xFFF4F5F6);
  static const Color cardFill = Color(0xFFF6F7F6);
  static const Color inputFill = Color(0xFFF4F5F6);
  static const Color dark = Color(0xFF111315);
  static const Color darkElevated = Color(0xFF1E1F22);

  static const Color inkPrimary = Color(0xFF111315);
  static const Color inkSecondary = Color(0xFF525860);
  // WCAG AA compliant muted ink on both #FFFFFF and #F4F5F6
  static const Color inkMuted = Color(0xFF5E656E);
  static const Color inkOnDark = Color(0xFFFFFFFF);

  static const Color borderHairline = Color(0xFFE8EBEE);

  static const Color accentTeal = Color(0xFF0B7A75);
  static const Color accentTealDeep = Color(0xFF085E5A);
  static const Color accentTealTint = Color(0xFFE6F4F3);
  static const Color accentTealBright = Color(0xFF2DD4BF);

  static const Color warningBg = Color(0xFFFEF3C7);
  static const Color warningInk = Color(0xFF92400E);
  static const Color dangerBg = Color(0xFFFEE2E2);
  static const Color dangerInk = Color(0xFF991B1B);
}

abstract final class VistaTextStyles {
  static const List<FontFeature> tabular = <FontFeature>[
    FontFeature.tabularFigures(),
  ];

  static const TextStyle wordmark = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w800,
    letterSpacing: 3.4,
    color: VistaColors.inkPrimary,
    height: 1.1,
  );

  static const TextStyle displayTitle = TextStyle(
    fontSize: 23,
    fontWeight: FontWeight.w800,
    letterSpacing: -0.45,
    color: VistaColors.inkPrimary,
    height: 1.2,
  );

  static const TextStyle pageTitle = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w800,
    letterSpacing: -0.35,
    color: VistaColors.inkPrimary,
    height: 1.22,
  );

  static const TextStyle heroMetric = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.w800,
    letterSpacing: -0.6,
    color: VistaColors.inkPrimary,
    fontFeatures: tabular,
    height: 1.15,
  );

  static const TextStyle sectionTitle = TextStyle(
    fontSize: 15.5,
    fontWeight: FontWeight.w800,
    letterSpacing: -0.2,
    color: VistaColors.inkPrimary,
    height: 1.28,
  );

  static const TextStyle cardTitle = TextStyle(
    fontSize: 13.5,
    fontWeight: FontWeight.w700,
    color: VistaColors.inkPrimary,
    height: 1.3,
  );

  static const TextStyle price = TextStyle(
    fontSize: 13.5,
    fontWeight: FontWeight.w800,
    color: VistaColors.accentTeal,
    fontFeatures: tabular,
    height: 1.25,
  );

  static const TextStyle body = TextStyle(
    fontSize: 12.5,
    fontWeight: FontWeight.w400,
    color: VistaColors.inkSecondary,
    height: 1.48,
  );

  static const TextStyle label = TextStyle(
    fontSize: 11.5,
    fontWeight: FontWeight.w600,
    color: VistaColors.inkPrimary,
    height: 1.3,
  );

  static const TextStyle caption = TextStyle(
    fontSize: 11.5,
    fontWeight: FontWeight.w400,
    color: VistaColors.inkSecondary,
    fontFeatures: tabular,
    height: 1.35,
  );

  static const TextStyle link = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w700,
    color: VistaColors.accentTeal,
    height: 1.3,
  );
}

abstract final class VistaTheme {
  /// Compact visual button (38px tall visually, padded to 48dp hit target for WCAG).
  static ButtonStyle compactElevated({
    Color backgroundColor = VistaColors.dark,
    Color foregroundColor = VistaColors.inkOnDark,
    double minWidth = 72,
    double height = 38,
    EdgeInsetsGeometry padding = const EdgeInsets.symmetric(horizontal: 14),
    double letterSpacing = 0.9,
  }) {
    return ElevatedButton.styleFrom(
      backgroundColor: backgroundColor,
      foregroundColor: foregroundColor,
      elevation: 0,
      minimumSize: Size(minWidth, height),
      padding: padding,
      tapTargetSize: MaterialTapTargetSize.padded,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      textStyle: TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w800,
        letterSpacing: letterSpacing,
      ),
    );
  }

  /// Compact outlined button (38px tall visually, padded to 48dp hit target for WCAG).
  static ButtonStyle compactOutlined({
    double minWidth = 72,
    double height = 38,
    EdgeInsetsGeometry padding = const EdgeInsets.symmetric(horizontal: 14),
  }) {
    return OutlinedButton.styleFrom(
      backgroundColor: VistaColors.surface,
      foregroundColor: VistaColors.inkPrimary,
      minimumSize: Size(minWidth, height),
      padding: padding,
      tapTargetSize: MaterialTapTargetSize.padded,
      side: const BorderSide(color: VistaColors.borderHairline, width: 1.1),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      textStyle: const TextStyle(
        fontSize: 11.5,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.2,
      ),
    );
  }

  static ThemeData light() {
    const colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary: VistaColors.dark,
      onPrimary: VistaColors.inkOnDark,
      secondary: VistaColors.accentTeal,
      onSecondary: VistaColors.inkOnDark,
      error: VistaColors.dangerInk,
      onError: VistaColors.inkOnDark,
      surface: VistaColors.surface,
      onSurface: VistaColors.inkPrimary,
      surfaceContainerHighest: VistaColors.subtle,
      onSurfaceVariant: VistaColors.inkSecondary,
      outline: VistaColors.borderHairline,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: VistaColors.canvas,
      dividerColor: VistaColors.borderHairline,
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: VistaColors.inputFill,
        hintStyle: const TextStyle(
          fontSize: 12.5,
          color: VistaColors.inkMuted,
          fontWeight: FontWeight.w400,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 12,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(
            color: VistaColors.dark,
            width: 1.3,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(
            color: VistaColors.dangerInk,
            width: 1.3,
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(
            color: VistaColors.dangerInk,
            width: 1.5,
          ),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: VistaColors.dark,
          foregroundColor: VistaColors.inkOnDark,
          minimumSize: const Size(double.infinity, 46),
          tapTargetSize: MaterialTapTargetSize.padded,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          textStyle: const TextStyle(
            fontSize: 11.5,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.1,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          backgroundColor: VistaColors.surface,
          foregroundColor: VistaColors.inkPrimary,
          minimumSize: const Size(double.infinity, 44),
          tapTargetSize: MaterialTapTargetSize.padded,
          side: const BorderSide(color: VistaColors.borderHairline, width: 1.1),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          textStyle: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.3,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: VistaColors.accentTeal,
          minimumSize: const Size(48, 48),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          textStyle: VistaTextStyles.link,
        ),
      ),
    );
  }
}
