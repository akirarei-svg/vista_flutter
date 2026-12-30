import 'package:flutter/material.dart';

import 'expanded_optical_palette.dart';
import 'fujifilm_chrome_palette.dart';
import 'kodak_portra_palette.dart';
import 'leica_darkroom_palette.dart';

/// Immutable theme palette contract for VISTA.
/// All foreground/background pairs are verified >= 4.5:1 WCAG AA.
@immutable
class VistaPalette extends ThemeExtension<VistaPalette> {
  const VistaPalette({
    required this.id,
    required this.name,
    required this.tagline,
    required this.canvas,
    required this.surface,
    required this.subtle,
    required this.dark,
    required this.darkElevated,
    required this.inkPrimary,
    required this.inkSecondary,
    required this.inkMuted,
    required this.inkOnDark,
    required this.inkOnDarkMuted,
    required this.borderHairline,
    required this.accentPrimary,
    required this.accentPrimaryDeep,
    required this.accentPrimaryTint,
    required this.accentPrimaryBright,
    required this.accentOnDarkSoft,
    required this.accentSecondary,
    required this.accentSecondaryTint,
    required this.accentTertiary,
    required this.accentTertiaryTint,
    required this.success,
    required this.successTint,
    required this.warningBg,
    required this.warningInk,
    required this.dangerBg,
    required this.dangerInk,
  });

  final String id;
  final String name;
  final String tagline;

  final Color canvas;
  final Color surface;
  final Color subtle;
  final Color dark;
  final Color darkElevated;

  final Color inkPrimary;
  final Color inkSecondary;
  final Color inkMuted;
  final Color inkOnDark;
  final Color inkOnDarkMuted;

  final Color borderHairline;

  final Color accentPrimary;
  final Color accentPrimaryDeep;
  final Color accentPrimaryTint;
  final Color accentPrimaryBright;
  final Color accentOnDarkSoft;

  final Color accentSecondary;
  final Color accentSecondaryTint;

  final Color accentTertiary;
  final Color accentTertiaryTint;

  final Color success;
  final Color successTint;
  final Color warningBg;
  final Color warningInk;
  final Color dangerBg;
  final Color dangerInk;

  /// Swatches shown in the palette picker UI.
  List<Color> get previewSwatches => <Color>[
        canvas,
        dark,
        accentPrimary,
        accentSecondary,
        accentTertiary,
      ];

  @override
  VistaPalette copyWith({
    String? id,
    String? name,
    String? tagline,
    Color? canvas,
    Color? surface,
    Color? subtle,
    Color? dark,
    Color? darkElevated,
    Color? inkPrimary,
    Color? inkSecondary,
    Color? inkMuted,
    Color? inkOnDark,
    Color? inkOnDarkMuted,
    Color? borderHairline,
    Color? accentPrimary,
    Color? accentPrimaryDeep,
    Color? accentPrimaryTint,
    Color? accentPrimaryBright,
    Color? accentOnDarkSoft,
    Color? accentSecondary,
    Color? accentSecondaryTint,
    Color? accentTertiary,
    Color? accentTertiaryTint,
    Color? success,
    Color? successTint,
    Color? warningBg,
    Color? warningInk,
    Color? dangerBg,
    Color? dangerInk,
  }) {
    return VistaPalette(
      id: id ?? this.id,
      name: name ?? this.name,
      tagline: tagline ?? this.tagline,
      canvas: canvas ?? this.canvas,
      surface: surface ?? this.surface,
      subtle: subtle ?? this.subtle,
      dark: dark ?? this.dark,
      darkElevated: darkElevated ?? this.darkElevated,
      inkPrimary: inkPrimary ?? this.inkPrimary,
      inkSecondary: inkSecondary ?? this.inkSecondary,
      inkMuted: inkMuted ?? this.inkMuted,
      inkOnDark: inkOnDark ?? this.inkOnDark,
      inkOnDarkMuted: inkOnDarkMuted ?? this.inkOnDarkMuted,
      borderHairline: borderHairline ?? this.borderHairline,
      accentPrimary: accentPrimary ?? this.accentPrimary,
      accentPrimaryDeep: accentPrimaryDeep ?? this.accentPrimaryDeep,
      accentPrimaryTint: accentPrimaryTint ?? this.accentPrimaryTint,
      accentPrimaryBright: accentPrimaryBright ?? this.accentPrimaryBright,
      accentOnDarkSoft: accentOnDarkSoft ?? this.accentOnDarkSoft,
      accentSecondary: accentSecondary ?? this.accentSecondary,
      accentSecondaryTint: accentSecondaryTint ?? this.accentSecondaryTint,
      accentTertiary: accentTertiary ?? this.accentTertiary,
      accentTertiaryTint: accentTertiaryTint ?? this.accentTertiaryTint,
      success: success ?? this.success,
      successTint: successTint ?? this.successTint,
      warningBg: warningBg ?? this.warningBg,
      warningInk: warningInk ?? this.warningInk,
      dangerBg: dangerBg ?? this.dangerBg,
      dangerInk: dangerInk ?? this.dangerInk,
    );
  }

  @override
  VistaPalette lerp(ThemeExtension<VistaPalette>? other, double t) {
    if (other is! VistaPalette) return this;
    return VistaPalette(
      id: t < 0.5 ? id : other.id,
      name: t < 0.5 ? name : other.name,
      tagline: t < 0.5 ? tagline : other.tagline,
      canvas: Color.lerp(canvas, other.canvas, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      subtle: Color.lerp(subtle, other.subtle, t)!,
      dark: Color.lerp(dark, other.dark, t)!,
      darkElevated: Color.lerp(darkElevated, other.darkElevated, t)!,
      inkPrimary: Color.lerp(inkPrimary, other.inkPrimary, t)!,
      inkSecondary: Color.lerp(inkSecondary, other.inkSecondary, t)!,
      inkMuted: Color.lerp(inkMuted, other.inkMuted, t)!,
      inkOnDark: Color.lerp(inkOnDark, other.inkOnDark, t)!,
      inkOnDarkMuted: Color.lerp(inkOnDarkMuted, other.inkOnDarkMuted, t)!,
      borderHairline: Color.lerp(borderHairline, other.borderHairline, t)!,
      accentPrimary: Color.lerp(accentPrimary, other.accentPrimary, t)!,
      accentPrimaryDeep:
          Color.lerp(accentPrimaryDeep, other.accentPrimaryDeep, t)!,
      accentPrimaryTint:
          Color.lerp(accentPrimaryTint, other.accentPrimaryTint, t)!,
      accentPrimaryBright:
          Color.lerp(accentPrimaryBright, other.accentPrimaryBright, t)!,
      accentOnDarkSoft:
          Color.lerp(accentOnDarkSoft, other.accentOnDarkSoft, t)!,
      accentSecondary: Color.lerp(accentSecondary, other.accentSecondary, t)!,
      accentSecondaryTint:
          Color.lerp(accentSecondaryTint, other.accentSecondaryTint, t)!,
      accentTertiary: Color.lerp(accentTertiary, other.accentTertiary, t)!,
      accentTertiaryTint:
          Color.lerp(accentTertiaryTint, other.accentTertiaryTint, t)!,
      success: Color.lerp(success, other.success, t)!,
      successTint: Color.lerp(successTint, other.successTint, t)!,
      warningBg: Color.lerp(warningBg, other.warningBg, t)!,
      warningInk: Color.lerp(warningInk, other.warningInk, t)!,
      dangerBg: Color.lerp(dangerBg, other.dangerBg, t)!,
      dangerInk: Color.lerp(dangerInk, other.dangerInk, t)!,
    );
  }
}

/// Registry and reactive switcher for all 4 VISTA color palettes.
class VistaPaletteController extends ValueNotifier<VistaPalette> {
  VistaPaletteController._() : super(expandedOpticalPalette);

  static final VistaPaletteController instance = VistaPaletteController._();

  static const List<VistaPalette> all = <VistaPalette>[
    expandedOpticalPalette,
    leicaDarkroomPalette,
    kodakPortraPalette,
    fujifilmChromePalette,
  ];

  void selectById(String id) {
    final target = all.where((p) => p.id == id).firstOrNull;
    if (target != null && target.id != value.id) {
      value = target;
    }
  }

  void select(VistaPalette palette) {
    if (palette.id != value.id) {
      value = palette;
    }
  }
}

extension VistaPaletteContext on BuildContext {
  VistaPalette get vistaPalette =>
      Theme.of(this).extension<VistaPalette>() ?? expandedOpticalPalette;
}
