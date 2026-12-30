import 'package:flutter/material.dart';
import '../theme/vista_theme.dart';

/// Interactive 4-palette selector wired to VistaPaletteController.
class VistaPalettePicker extends StatelessWidget {
  const VistaPalettePicker({super.key});

  @override
  Widget build(BuildContext context) {
    final active = context.vistaPalette;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          header: true,
          child: const Text(
            'Tema Palet Warna',
            style: VistaTextStyles.sectionTitle,
          ),
        ),
        const SizedBox(height: VistaSpace.xs),
        Text(
          'Pilih karakter warna optik VISTA secara real-time.',
          style: VistaTextStyles.caption.copyWith(color: active.inkSecondary),
        ),
        const SizedBox(height: VistaSpace.md),
        for (final palette in VistaPaletteController.all) ...[
          _PaletteOptionTile(
            palette: palette,
            selected: palette.id == active.id,
            onTap: () => VistaPaletteController.instance.select(palette),
          ),
          const SizedBox(height: VistaSpace.sm),
        ],
      ],
    );
  }
}

class _PaletteOptionTile extends StatelessWidget {
  const _PaletteOptionTile({
    required this.palette,
    required this.selected,
    required this.onTap,
  });

  final VistaPalette palette;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final current = context.vistaPalette;

    return Semantics(
      button: true,
      selected: selected,
      label: 'Palet ${palette.name}, ${palette.tagline}',
      child: Material(
        color: selected ? current.subtle : current.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(VistaRadius.md),
          side: BorderSide(
            color: selected ? current.accentPrimary : current.borderHairline,
            width: selected ? 1.5 : 1,
          ),
        ),
        child: InkWell(
          key: Key('palette_option_${palette.id}'),
          borderRadius: BorderRadius.circular(VistaRadius.md),
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 64),
            child: Padding(
              padding: const EdgeInsets.all(VistaSpace.md),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Flexible(
                              child: Text(
                                palette.name,
                                style: VistaTextStyles.cardTitle.copyWith(
                                  color: current.inkPrimary,
                                ),
                              ),
                            ),
                            if (selected) ...[
                              const SizedBox(width: VistaSpace.sm),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: VistaSpace.sm,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: current.accentPrimary,
                                  borderRadius:
                                      BorderRadius.circular(VistaRadius.sm - 2),
                                ),
                                child: Text(
                                  'Aktif',
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                    color: current.inkOnDark,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                        const SizedBox(height: VistaSpace.xs),
                        Text(
                          palette.tagline,
                          style: VistaTextStyles.caption.copyWith(
                            color: current.inkSecondary,
                          ),
                        ),
                        const SizedBox(height: VistaSpace.sm),
                        ExcludeSemantics(
                          child: Row(
                            children: [
                              for (final swatch in palette.previewSwatches)
                                Container(
                                  width: 20,
                                  height: 20,
                                  margin:
                                      const EdgeInsets.only(right: VistaSpace.xs),
                                  decoration: BoxDecoration(
                                    color: swatch,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: current.borderHairline,
                                      width: 1,
                                    ),
                                  ),
                                ),
                            ],
                          ),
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
    );
  }
}
