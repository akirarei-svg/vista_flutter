import 'package:flutter/material.dart';
import '../theme/vista_theme.dart';

enum AccountRole {
  penyewa('Penyewa'),
  pemilikToko('Pemilik Toko');

  const AccountRole(this.label);
  final String label;
}

class RoleSegmentedControl extends StatelessWidget {
  const RoleSegmentedControl({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  final AccountRole selected;
  final ValueChanged<AccountRole> onChanged;

  @override
  Widget build(BuildContext context) {
    final isOwner = selected == AccountRole.pemilikToko;
    final duration = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : const Duration(milliseconds: 220);

    return Container(
      decoration: BoxDecoration(
        color: VistaColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: VistaColors.borderHairline),
      ),
      padding: const EdgeInsets.all(4),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final pillWidth = constraints.maxWidth / AccountRole.values.length;
          return Stack(
            children: [
              Positioned.fill(
                child: AnimatedAlign(
                  alignment:
                      isOwner ? Alignment.centerRight : Alignment.centerLeft,
                  duration: duration,
                  curve: Curves.easeOutCubic,
                  child: Container(
                    width: pillWidth,
                    decoration: BoxDecoration(
                      color: VistaColors.dark,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
              Row(
                children: AccountRole.values.map((role) {
                  final isSelected = role == selected;
                  return Expanded(
                    child: Semantics(
                      button: true,
                      selected: isSelected,
                      label: 'Jenis akun ${role.label}',
                      child: Material(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(10),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(10),
                          onTap: () => onChanged(role),
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(minHeight: 48),
                            child: Center(
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 10,
                                ),
                                child: AnimatedDefaultTextStyle(
                                  duration: duration,
                                  curve: Curves.easeOutCubic,
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                    color: isSelected
                                        ? VistaColors.inkOnDark
                                        : VistaColors.inkSecondary,
                                  ),
                                  child: Text(
                                    role.label,
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          );
        },
      ),
    );
  }
}
