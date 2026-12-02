import 'package:flutter/material.dart';
import '../../core/theme/bargin_theme.dart';

/// Mint-tinted pill badge with a subtle indicator dot for section headings.
class EyebrowPill extends StatelessWidget {
  final String text;
  final bool darkVariant;

  const EyebrowPill({
    super.key,
    required this.text,
    this.darkVariant = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
      decoration: BoxDecoration(
        color: darkVariant
            ? BarginColors.bgDarkAccent.withValues(alpha: 0.72)
            : BarginColors.bgSecondary,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: darkVariant
              ? BarginColors.primaryLight.withValues(alpha: 0.35)
              : BarginColors.borderColor,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              color: darkVariant
                  ? BarginColors.mintGlow
                  : BarginColors.primaryLight,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 7),
          Flexible(
            child: Text(
              text,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.7,
                color:
                    darkVariant ? BarginColors.mintGlow : BarginColors.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
