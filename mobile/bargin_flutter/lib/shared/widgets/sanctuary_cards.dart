import 'package:flutter/material.dart';
import '../../core/theme/bargin_theme.dart';

/// Soft mint-tinted hero container used across Explore, Favorites, and Authors pages.
class SanctuaryHeroCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;

  const SanctuaryHeroCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(18),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFE6F4F3), Color(0xFFF6FBFB)],
        ),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: BarginColors.borderColor),
        boxShadow: BarginTheme.softShadow,
      ),
      child: child,
    );
  }
}

/// Elevated dark-teal sanctuary feature card used for spotlights, quotes, and banners.
class DarkSanctuaryCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final double borderRadius;

  const DarkSanctuaryCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(20),
    this.borderRadius = 24,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [BarginColors.bgDark, BarginColors.bgDarkSurface],
        ),
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(color: BarginColors.borderDark),
        boxShadow: BarginTheme.elevatedDarkShadow,
      ),
      child: child,
    );
  }
}
