import 'package:flutter/material.dart';
import '../../../core/l10n/bargin_strings.dart';
import '../../../core/theme/bargin_theme.dart';
import '../../../shared/widgets/eyebrow_pill.dart';
import '../../../shared/widgets/sanctuary_cards.dart';

/// Dark literary quote banner displayed at the bottom of Favorites shelf.
class QuoteBannerCard extends StatelessWidget {
  final BarginStrings strings;

  const QuoteBannerCard({super.key, required this.strings});

  @override
  Widget build(BuildContext context) {
    final isFa = strings.isFa;
    return DarkSanctuaryCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          EyebrowPill(text: strings.quoteEyebrow, darkVariant: true),
          const SizedBox(height: 14),
          Text(
            strings.quoteText,
            style: BarginTheme.editorialStyle(
              isFa,
              fontSize: 18.5,
              fontWeight: FontWeight.w700,
              fontStyle: FontStyle.italic,
              color: Colors.white,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            '— ${strings.quoteAuthor} • ${strings.quoteSource}',
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: BarginColors.mintGlow,
            ),
          ),
        ],
      ),
    );
  }
}
