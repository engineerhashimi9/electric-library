import 'package:flutter/material.dart';
import '../../core/theme/bargin_theme.dart';

/// Custom dual-folio brand mark matching the Bargin web identity.
class BarginBrandLogo extends StatelessWidget {
  final double size;
  final String? label;

  const BarginBrandLogo({
    super.key,
    this.size = 36,
    this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: size,
          height: size,
          padding: EdgeInsets.all(size * 0.16),
          decoration: BoxDecoration(
            color: BarginColors.primary,
            borderRadius: BorderRadius.circular(size * 0.30),
            boxShadow: [
              BoxShadow(
                color: BarginColors.primary.withValues(alpha: 0.22),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            children: [
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: BarginColors.primaryLight,
                    borderRadius: BorderRadius.circular(size * 0.09),
                  ),
                ),
              ),
              SizedBox(width: size * 0.10),
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: BarginColors.bgSecondary,
                    borderRadius: BorderRadius.circular(size * 0.09),
                  ),
                ),
              ),
            ],
          ),
        ),
        if (label != null) ...[
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              label!,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 17.5,
                fontWeight: FontWeight.w800,
                color: BarginColors.primary,
                letterSpacing: -0.4,
              ),
            ),
          ),
        ],
      ],
    );
  }
}
