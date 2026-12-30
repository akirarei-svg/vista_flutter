import 'package:flutter/material.dart';
import '../theme/vista_theme.dart';

/// Reusable minimalist top app bar: left back chevron, centered muted title, optional right widget.
class VistaTopBar extends StatelessWidget {
  const VistaTopBar({
    super.key,
    this.title,
    this.onBack,
    this.trailing,
    this.showBack = true,
  });

  final String? title;
  final VoidCallback? onBack;
  final Widget? trailing;
  final bool showBack;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Row(
        children: [
          if (showBack)
            IconButton(
              key: const Key('vista_back_button'),
              tooltip: 'Kembali',
              onPressed: onBack ?? () => Navigator.of(context).maybePop(),
              icon: const Icon(
                Icons.chevron_left_rounded,
                size: 26,
                color: VistaColors.inkPrimary,
              ),
            )
          else
            const SizedBox(width: 48, height: 48),
          Expanded(
            child: title == null
                ? const SizedBox.shrink()
                : Text(
                    title!,
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                      color: VistaColors.inkSecondary,
                    ),
                  ),
          ),
          if (trailing != null)
            trailing!
          else
            const SizedBox(width: 48, height: 48),
        ],
      ),
    );
  }
}

/// Editorial horizontal underline tab bar (solid obsidian active underline).
class VistaUnderlineTabBar extends StatelessWidget {
  const VistaUnderlineTabBar({
    super.key,
    required this.tabs,
    required this.selectedIndex,
    required this.onSelected,
    this.padding = EdgeInsets.zero,
  });

  final List<String> tabs;
  final int selectedIndex;
  final ValueChanged<int> onSelected;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: VistaColors.borderHairline, width: 1),
        ),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: padding,
        child: Row(
          children: List.generate(tabs.length, (index) {
            final label = tabs[index];
            final active = index == selectedIndex;
            return Semantics(
              button: true,
              selected: active,
              label: label,
              child: InkWell(
                onTap: () => onSelected(index),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  constraints: const BoxConstraints(
                    minHeight: 48,
                    minWidth: 48,
                  ),
                  margin: EdgeInsets.only(right: index < tabs.length - 1 ? 20 : 0),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        color: active ? VistaColors.dark : Colors.transparent,
                        width: 2.0,
                      ),
                    ),
                  ),
                  child: Text(
                    label,
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                      color: active
                          ? VistaColors.inkPrimary
                          : VistaColors.inkSecondary,
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}

/// Clean white editorial bottom navigation bar with mint active pill.
class VistaBottomNavBar extends StatelessWidget {
  const VistaBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onSelected,
    this.items = renterItems,
  });

  final int currentIndex;
  final ValueChanged<int> onSelected;
  final List<({String label, IconData icon})> items;

  static const List<({String label, IconData icon})> renterItems = [
    (label: 'Beranda', icon: Icons.home_outlined),
    (label: 'Jelajah', icon: Icons.explore_outlined),
    (label: 'Sewaan', icon: Icons.shopping_bag_outlined),
    (label: 'Profil', icon: Icons.person_outline_rounded),
  ];

  static const List<({String label, IconData icon})> ownerItems = [
    (label: 'Ringkasan', icon: Icons.grid_view_outlined),
    (label: 'Alat', icon: Icons.camera_alt_outlined),
    (label: 'Pesanan', icon: Icons.calendar_today_outlined),
    (label: 'Toko', icon: Icons.storefront_outlined),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: VistaColors.surface,
        border: Border(
          top: BorderSide(color: VistaColors.borderHairline, width: 1),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: Row(
            children: List.generate(items.length, (index) {
              final item = items[index];
              final active = index == currentIndex;
              return Expanded(
                child: Semantics(
                  button: true,
                  selected: active,
                  label: item.label,
                  child: InkWell(
                    key: Key('nav_tab_${item.label.toLowerCase()}'),
                    borderRadius: BorderRadius.circular(14),
                    onTap: () => onSelected(index),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(minHeight: 50),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 180),
                            curve: Curves.easeOutCubic,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: active
                                  ? VistaColors.accentTealTint
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Icon(
                              item.icon,
                              size: 20,
                              color: active
                                  ? VistaColors.accentTeal
                                  : VistaColors.inkSecondary,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            item.label,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 10.5,
                              fontWeight:
                                  active ? FontWeight.w700 : FontWeight.w500,
                              color: active
                                  ? VistaColors.inkPrimary
                                  : VistaColors.inkSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

/// Subtle Swiss dot-grid background accent used on Onboarding, Login, Promo, and QR Pass.
class VistaDotGrid extends StatelessWidget {
  const VistaDotGrid({
    super.key,
    this.width = 112,
    this.height = 92,
    this.step = 14,
    this.dotColor = const Color(0x558A9199),
  });

  final double width;
  final double height;
  final double step;
  final Color dotColor;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: CustomPaint(
        size: Size(width, height),
        painter: _VistaDotGridPainter(step: step, dotColor: dotColor),
      ),
    );
  }
}

class _VistaDotGridPainter extends CustomPainter {
  _VistaDotGridPainter({required this.step, required this.dotColor});

  final double step;
  final Color dotColor;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = dotColor;
    for (var x = step / 2; x < size.width; x += step) {
      for (var y = step / 2; y < size.height; y += step) {
        canvas.drawCircle(Offset(x, y), 1.05, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _VistaDotGridPainter oldDelegate) {
    return oldDelegate.step != step || oldDelegate.dotColor != dotColor;
  }
}

/// Soft editorial status pill badge (e.g., Tersedia, Studio Terverifikasi, Kembali Hari Ini).
class VistaStatusBadge extends StatelessWidget {
  const VistaStatusBadge({
    super.key,
    required this.label,
    this.backgroundColor = VistaColors.accentTealTint,
    this.textColor = VistaColors.accentTealDeep,
  });

  final String label;
  final Color backgroundColor;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3.5),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w700,
          color: textColor,
        ),
      ),
    );
  }
}
