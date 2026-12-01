import 'package:flutter/material.dart';
import '../../l10n/bargin_strings.dart';
import '../../models/library_models.dart';
import '../../theme/bargin_theme.dart';
import '../eyebrow_pill.dart';

class DisciplinesSection extends StatelessWidget {
  final BarginStrings strings;
  final List<DisciplineItem> disciplines;
  final VoidCallback onViewAll;
  final ValueChanged<DisciplineItem> onTapDiscipline;

  const DisciplinesSection({
    super.key,
    required this.strings,
    required this.disciplines,
    required this.onViewAll,
    required this.onTapDiscipline,
  });

  @override
  Widget build(BuildContext context) {
    final isFa = strings.isFa;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        EyebrowPill(text: strings.themesEyebrow),
        const SizedBox(height: 10),
        Text(
          strings.themesTitle,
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
                strings.themesSubtitle,
                style: const TextStyle(
                  fontSize: 13,
                  color: BarginColors.textSecondary,
                ),
              ),
            ),
            const SizedBox(width: 12),
            GestureDetector(
              onTap: onViewAll,
              child: Text(
                strings.allDisciplines,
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
        ),
        const SizedBox(height: 16),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: disciplines.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.38,
          ),
          itemBuilder: (context, index) {
            final item = disciplines[index];
            return Material(
              color: BarginColors.bgCard,
              borderRadius: BorderRadius.circular(18),
              child: InkWell(
                onTap: () => onTapDiscipline(item),
                borderRadius: BorderRadius.circular(18),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 14,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: BarginColors.borderColor),
                    boxShadow: BarginTheme.softShadow,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: BarginColors.bgSecondary,
                          borderRadius: BorderRadius.circular(13),
                          border: Border.all(color: BarginColors.borderLight),
                        ),
                        padding: const EdgeInsets.all(10),
                        child: Image.asset(
                          item.assetIcon,
                          fit: BoxFit.contain,
                          errorBuilder: (_, _, _) => Icon(
                            item.fallbackIcon,
                            size: 22,
                            color: BarginColors.primary,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        item.name.get(isFa),
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                          color: BarginColors.primary,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        item.works.get(isFa),
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: BarginColors.textMuted,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
