import 'package:flutter/material.dart';
import '../../../core/theme/bargin_theme.dart';

/// Pill-shaped toggle button for following or unfollowing an author.
class FollowPillButton extends StatelessWidget {
  final bool following;
  final String label;
  final VoidCallback onTap;
  final bool onDark;

  const FollowPillButton({
    super.key,
    required this.following,
    required this.label,
    required this.onTap,
    this.onDark = false,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: following
          ? (onDark ? BarginColors.mintGlow : BarginColors.bgSecondary)
          : (onDark ? BarginColors.primaryLight : BarginColors.primary),
      borderRadius: BorderRadius.circular(999),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(999),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 7),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(999),
            border: following
                ? Border.all(color: BarginColors.borderColor)
                : null,
          ),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
              color: following ? BarginColors.primary : Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
