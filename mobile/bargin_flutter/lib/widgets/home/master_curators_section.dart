import 'package:flutter/material.dart';
import '../../l10n/bargin_strings.dart';
import '../../models/library_models.dart';
import '../../theme/bargin_theme.dart';
import '../eyebrow_pill.dart';

class MasterCuratorsSection extends StatelessWidget {
  final BarginStrings strings;
  final List<CuratorAuthor> curators;
  final VoidCallback onViewAll;
  final ValueChanged<CuratorAuthor> onTapAuthor;

  const MasterCuratorsSection({
    super.key,
    required this.strings,
    required this.curators,
    required this.onViewAll,
    required this.onTapAuthor,
  });

  @override
  Widget build(BuildContext context) {
    final isFa = strings.isFa;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        EyebrowPill(text: strings.curatorsEyebrow),
        const SizedBox(height: 10),
        Text(
          strings.curatorsTitle,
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
                strings.curatorsSubtitle,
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
                strings.allAuthors,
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
          itemCount: curators.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.66,
          ),
          itemBuilder: (context, index) {
            final author = curators[index];
            return _CuratorCard(
              author: author,
              strings: strings,
              isFa: isFa,
              onTap: () => onTapAuthor(author),
            );
          },
        ),
      ],
    );
  }
}

class _CuratorCard extends StatelessWidget {
  final CuratorAuthor author;
  final BarginStrings strings;
  final bool isFa;
  final VoidCallback onTap;

  const _CuratorCard({
    required this.author,
    required this.strings,
    required this.isFa,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: BarginColors.bgCard,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: BarginColors.borderColor),
            boxShadow: BarginTheme.softShadow,
          ),
          child: Column(
            children: [
              // Circular portrait with teal ring
              Container(
                width: 68,
                height: 68,
                padding: const EdgeInsets.all(2.5),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: BarginColors.primaryLight.withValues(alpha: 0.45),
                    width: 1.5,
                  ),
                ),
                child: ClipOval(
                  child: author.assetImage != null
                      ? Image.asset(
                          author.assetImage!,
                          fit: BoxFit.cover,
                          errorBuilder: (_, _, _) => Container(
                            color: BarginColors.bgSecondary,
                            child: const Icon(
                              Icons.person_outline_rounded,
                              size: 32,
                              color: BarginColors.primary,
                            ),
                          ),
                        )
                      : Container(
                          color: BarginColors.bgSecondary,
                          child: const Icon(
                            Icons.person_outline_rounded,
                            size: 32,
                            color: BarginColors.primary,
                          ),
                        ),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                author.name.get(isFa),
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w800,
                  color: BarginColors.primary,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                author.role.get(isFa),
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: BarginColors.primaryLight,
                ),
              ),
              const SizedBox(height: 6),
              Expanded(
                child: Text(
                  author.description.get(isFa),
                  textAlign: TextAlign.center,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 11,
                    color: BarginColors.textSecondary,
                    height: 1.38,
                  ),
                ),
              ),
              Text(
                author.worksCount.get(isFa),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: BarginColors.textMuted,
                ),
              ),
              const SizedBox(height: 6),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.only(top: 7),
                decoration: const BoxDecoration(
                  border: Border(
                    top: BorderSide(color: BarginColors.borderLight),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Flexible(
                      child: Text(
                        strings.exploreCanon,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w800,
                          color: BarginColors.primary,
                        ),
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Icon(
                      Icons.arrow_forward_rounded,
                      size: 13,
                      color: BarginColors.primary,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
