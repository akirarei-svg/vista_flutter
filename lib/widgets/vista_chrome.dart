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
      padding: const EdgeInsets.symmetric(
        horizontal: VistaSpace.sm,
        vertical: VistaSpace.xs,
      ),
      child: Row(
        children: [
          if (showBack)
            IconButton(
              key: const Key('vista_back_button'),
              tooltip: 'Kembali',
              onPressed: onBack ?? () => Navigator.of(context).maybePop(),
              icon: const Icon(
                Icons.chevron_left_rounded,
                size: 24,
                color: VistaColors.inkPrimary,
              ),
            )
          else
            const SizedBox(width: VistaSpace.xxl, height: VistaSpace.xxl),
          Expanded(
            child: title == null
                ? const SizedBox.shrink()
                : Text(
                    title!,
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: VistaColors.inkSecondary,
                    ),
                  ),
          ),
          if (trailing != null)
            trailing!
          else
            const SizedBox(width: VistaSpace.xxl, height: VistaSpace.xxl),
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
                    minHeight: VistaSpace.xxl,
                    minWidth: VistaSpace.xxl,
                  ),
                  margin: EdgeInsets.only(
                    right: index < tabs.length - 1 ? VistaSpace.lg : 0,
                  ),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        color: active ? VistaColors.dark : Colors.transparent,
                        width: 2,
                      ),
                    ),
                  ),
                  child: Text(
                    label,
                    style: TextStyle(
                      fontSize: 12,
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

typedef VistaNavItem = ({String label, IconData icon, IconData activeIcon});

/// Clean white editorial bottom navigation bar with outlined -> filled active icon transition.
class VistaBottomNavBar extends StatelessWidget {
  const VistaBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onSelected,
    this.items = renterItems,
  });

  final int currentIndex;
  final ValueChanged<int> onSelected;
  final List<VistaNavItem> items;

  static const List<VistaNavItem> renterItems = [
    (
      label: 'Beranda',
      icon: Icons.home_outlined,
      activeIcon: Icons.home_rounded,
    ),
    (
      label: 'Jelajah',
      icon: Icons.explore_outlined,
      activeIcon: Icons.explore_rounded,
    ),
    (
      label: 'Sewaan',
      icon: Icons.shopping_bag_outlined,
      activeIcon: Icons.shopping_bag_rounded,
    ),
    (
      label: 'Profil',
      icon: Icons.person_outline_rounded,
      activeIcon: Icons.person_rounded,
    ),
  ];

  static const List<VistaNavItem> ownerItems = [
    (
      label: 'Ringkasan',
      icon: Icons.grid_view_outlined,
      activeIcon: Icons.grid_view_rounded,
    ),
    (
      label: 'Alat',
      icon: Icons.camera_alt_outlined,
      activeIcon: Icons.camera_alt_rounded,
    ),
    (
      label: 'Pesanan',
      icon: Icons.calendar_today_outlined,
      activeIcon: Icons.calendar_today_rounded,
    ),
    (
      label: 'Toko',
      icon: Icons.storefront_outlined,
      activeIcon: Icons.storefront_rounded,
    ),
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
          padding: const EdgeInsets.symmetric(
            horizontal: VistaSpace.sm,
            vertical: VistaSpace.xs,
          ),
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
                    borderRadius: BorderRadius.circular(VistaRadius.md),
                    onTap: () => onSelected(index),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(minHeight: 52),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 180),
                            curve: Curves.easeOutCubic,
                            padding: const EdgeInsets.symmetric(
                              horizontal: VistaSpace.base,
                              vertical: VistaSpace.xs,
                            ),
                            decoration: BoxDecoration(
                              color: active
                                  ? VistaColors.accentTealTint
                                  : Colors.transparent,
                              borderRadius:
                                  BorderRadius.circular(VistaRadius.pill),
                            ),
                            child: ExcludeSemantics(
                              child: Icon(
                                active ? item.activeIcon : item.icon,
                                size: 20,
                                color: active
                                    ? VistaColors.accentTeal
                                    : VistaColors.inkSecondary,
                              ),
                            ),
                          ),
                          const SizedBox(height: VistaSpace.xs),
                          Text(
                            item.label,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 11,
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

/// Subtle Swiss optical dot-matrix motif used sparingly on brand surfaces.
class VistaDotGrid extends StatelessWidget {
  const VistaDotGrid({
    super.key,
    this.width = 112,
    this.height = 96,
    this.step = 16,
    this.dotColor = const Color(0x4D8A9199),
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
        canvas.drawCircle(Offset(x, y), 1.0, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _VistaDotGridPainter oldDelegate) {
    return oldDelegate.step != step || oldDelegate.dotColor != dotColor;
  }
}

/// Functional status badge (only for real operational states).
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
      padding: const EdgeInsets.symmetric(
        horizontal: VistaSpace.sm,
        vertical: VistaSpace.xs,
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(VistaRadius.sm - 2),
      ),
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: textColor,
          height: 1.15,
        ),
      ),
    );
  }
}
