import 'package:flutter/material.dart';
import '../../core/l10n/bargin_strings.dart';
import '../../core/theme/bargin_theme.dart';

/// Persistent bottom navigation bar with active dot indicator.
class BarginBottomNav extends StatelessWidget {
  final int currentIndex;
  final BarginStrings strings;
  final ValueChanged<int> onTap;

  const BarginBottomNav({
    super.key,
    required this.currentIndex,
    required this.strings,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final items = [
      (icon: Icons.menu_book_rounded, label: strings.navHome),
      (icon: Icons.search_rounded, label: strings.navExplore),
      (icon: Icons.favorite_border_rounded, label: strings.navFavorites),
      (icon: Icons.people_outline_rounded, label: strings.navAuthors),
    ];

    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.98),
        border: const Border(
          top: BorderSide(color: BarginColors.borderColor, width: 1),
        ),
        boxShadow: [
          BoxShadow(
            color: BarginColors.primary.withValues(alpha: 0.06),
            blurRadius: 16,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 64,
          child: Row(
            children: items.asMap().entries.map((entry) {
              final index = entry.key;
              final item = entry.value;
              final isActive = index == currentIndex;

              return Expanded(
                child: InkWell(
                  onTap: () => onTap(index),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        index == 2 && isActive
                            ? Icons.favorite_rounded
                            : item.icon,
                        size: 21,
                        color: isActive
                            ? BarginColors.primary
                            : BarginColors.textSecondary,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item.label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight:
                              isActive ? FontWeight.w800 : FontWeight.w600,
                          color: isActive
                              ? BarginColors.primary
                              : BarginColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 3),
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        width: isActive ? 5 : 0,
                        height: isActive ? 5 : 0,
                        decoration: const BoxDecoration(
                          color: BarginColors.primaryLight,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}
