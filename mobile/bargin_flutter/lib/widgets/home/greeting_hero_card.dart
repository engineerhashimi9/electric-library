import 'package:flutter/material.dart';
import '../../l10n/bargin_strings.dart';
import '../../theme/bargin_theme.dart';

class GreetingHeroCard extends StatelessWidget {
  final BarginStrings strings;
  final int streakDays;
  final VoidCallback onExplorePressed;
  final VoidCallback onReadingListPressed;

  const GreetingHeroCard({
    super.key,
    required this.strings,
    this.streakDays = 14,
    required this.onExplorePressed,
    required this.onReadingListPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFFE6F4F3),
            Color(0xFFF3FAFA),
            Color(0xFFDFF1EF),
          ],
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: BarginColors.borderColor, width: 1.1),
        boxShadow: BarginTheme.softShadow,
      ),
      child: Stack(
        children: [
          // Subtle decorative corner glow
          Positioned.directional(
            textDirection: Directionality.of(context),
            top: -36,
            end: -30,
            child: Container(
              width: 130,
              height: 130,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: BarginColors.primaryLight.withValues(alpha: 0.08),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top badges row: Sanctuary badge + Reading streak pill
                Row(
                  children: [
                    Flexible(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 11,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: BarginColors.bgTertiary.withValues(alpha: 0.85),
                          borderRadius: BorderRadius.circular(999),
                          border: Border.all(
                            color: BarginColors.primary.withValues(alpha: 0.14),
                          ),
                        ),
                        child: Text(
                          strings.greetingEyebrow,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 10.5,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.7,
                            color: BarginColors.primary,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4.5,
                      ),
                      decoration: BoxDecoration(
                        color: BarginColors.accentGoldBg,
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(color: BarginColors.accentGoldBorder),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            '$streakDays',
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w800,
                              color: BarginColors.accentGoldText,
                            ),
                          ),
                          const SizedBox(width: 3),
                          const Text('🔥', style: TextStyle(fontSize: 12)),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                // Editorial Serif Title
                Text(
                  strings.heroTitle,
                  style: BarginTheme.editorialStyle(
                    strings.isFa,
                    fontSize: 22.5,
                    fontWeight: FontWeight.w800,
                    color: BarginColors.primary,
                    height: 1.24,
                    letterSpacing: -0.4,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  strings.heroDesc,
                  style: const TextStyle(
                    fontSize: 13.5,
                    color: BarginColors.textSecondary,
                    height: 1.55,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 16),
                // Quick CTA row (elevated polish over static mobile card)
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: onExplorePressed,
                        icon: const Icon(Icons.explore_outlined, size: 16),
                        label: Text(
                          strings.exploreLibrary,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: BarginColors.primary,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 11,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          textStyle: const TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: onReadingListPressed,
                        icon: const Icon(Icons.bookmarks_outlined, size: 15),
                        label: Text(
                          strings.readingList,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: BarginColors.primary,
                          backgroundColor: Colors.white.withValues(alpha: 0.72),
                          side: const BorderSide(
                            color: BarginColors.borderColor,
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 11,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          textStyle: const TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                // Compact archival stats divider bar
                Container(
                  padding: const EdgeInsets.only(top: 12),
                  decoration: const BoxDecoration(
                    border: Border(
                      top: BorderSide(color: BarginColors.borderColor),
                    ),
                  ),
                  child: Row(
                    children: [
                      _StatMetric(
                        value: '14,200+',
                        label: strings.statVolumes,
                      ),
                      _StatDivider(),
                      _StatMetric(
                        value: '850+',
                        label: strings.statAuthors,
                      ),
                      _StatDivider(),
                      _StatMetric(
                        value: '100%',
                        label: strings.statAccess,
                      ),
                    ],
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

class _StatMetric extends StatelessWidget {
  final String value;
  final String label;

  const _StatMetric({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 14.5,
              fontWeight: FontWeight.w800,
              color: BarginColors.primary,
            ),
          ),
          const SizedBox(height: 1),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 10.5,
              color: BarginColors.textSecondary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _StatDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      height: 26,
      margin: const EdgeInsets.symmetric(horizontal: 8),
      color: BarginColors.borderColor,
    );
  }
}
