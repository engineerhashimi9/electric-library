import 'package:flutter/material.dart';
import '../../core/theme/bargin_theme.dart';
import 'eyebrow_pill.dart';

/// Standardized section header with an eyebrow pill, title, subtitle,
/// and optional underlined action link.
class SectionHeader extends StatelessWidget {
  final String eyebrow;
  final String title;
  final String subtitle;
  final String? actionLabel;
  final VoidCallback? onActionTap;

  const SectionHeader({
    super.key,
    required this.eyebrow,
    required this.title,
    required this.subtitle,
    this.actionLabel,
    this.onActionTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        EyebrowPill(text: eyebrow),
        const SizedBox(height: 10),
        Text(
          title,
          style: const TextStyle(
            fontSize: 21,
            fontWeight: FontWeight.w800,
            color: BarginColors.primary,
            letterSpacing: -0.4,
            height: 1.2,
          ),
        ),
        const SizedBox(height: 6),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: Text(
                subtitle,
                style: const TextStyle(
                  fontSize: 13,
                  color: BarginColors.textSecondary,
                  height: 1.4,
                ),
              ),
            ),
            if (actionLabel != null && onActionTap != null) ...[
              const SizedBox(width: 12),
              GestureDetector(
                onTap: onActionTap,
                child: Text(
                  actionLabel!,
                  style: const TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: BarginColors.primary,
                    decoration: TextDecoration.underline,
                    decorationColor: BarginColors.primary,
                  ),
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }
}
