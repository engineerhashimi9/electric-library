import 'package:flutter/material.dart';
import '../../../core/l10n/bargin_strings.dart';
import '../../../core/theme/bargin_theme.dart';
import '../../../data/models/scholar_benefit.dart';
import '../../../shared/widgets/sanctuary_cards.dart';

/// Dark emerald banner showcasing Endowed Scholar privileges.
class ScholarAdvantageBanner extends StatelessWidget {
  final BarginStrings strings;
  final List<ScholarBenefit> benefits;

  const ScholarAdvantageBanner({
    super.key,
    required this.strings,
    required this.benefits,
  });

  @override
  Widget build(BuildContext context) {
    final isFa = strings.isFa;

    return DarkSanctuaryCard(
      borderRadius: 26,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: BarginColors.primaryLight,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  strings.benefitsEyebrow,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.0,
                    color: BarginColors.mintGlow,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...benefits.asMap().entries.map((entry) {
            final index = entry.key;
            final benefit = entry.value;
            return Padding(
              padding: EdgeInsets.only(
                bottom: index == benefits.length - 1 ? 0 : 12,
              ),
              child: _BenefitRow(benefit: benefit, isFa: isFa),
            );
          }),
        ],
      ),
    );
  }
}

class _BenefitRow extends StatelessWidget {
  final ScholarBenefit benefit;
  final bool isFa;

  const _BenefitRow({required this.benefit, required this.isFa});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: BarginColors.bgDarkSurface.withValues(alpha: 0.65),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: BarginColors.primaryLight.withValues(alpha: 0.25),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: BarginColors.bgDarkAccent,
              borderRadius: BorderRadius.circular(13),
              border: Border.all(
                color: BarginColors.primaryLight.withValues(alpha: 0.35),
              ),
            ),
            child: Icon(
              benefit.icon,
              size: 20,
              color: BarginColors.mintGlow,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  benefit.title.get(isFa),
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    height: 1.25,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  benefit.description.get(isFa),
                  style: const TextStyle(
                    fontSize: 12.5,
                    color: BarginColors.textInverseMuted,
                    height: 1.45,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
