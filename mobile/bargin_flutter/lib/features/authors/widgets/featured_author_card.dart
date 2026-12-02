import 'package:flutter/material.dart';
import '../../../core/l10n/bargin_strings.dart';
import '../../../core/theme/bargin_theme.dart';
import '../../../data/models/curator_author.dart';
import '../../../shared/widgets/eyebrow_pill.dart';
import '../../../shared/widgets/sanctuary_cards.dart';
import 'author_avatar.dart';
import 'follow_pill_button.dart';

/// Dark emerald spotlight banner highlighting the featured author of the season.
class FeaturedAuthorCard extends StatelessWidget {
  final CuratorAuthor author;
  final BarginStrings strings;
  final bool isFollowing;
  final VoidCallback onToggleFollow;

  const FeaturedAuthorCard({
    super.key,
    required this.author,
    required this.strings,
    required this.isFollowing,
    required this.onToggleFollow,
  });

  @override
  Widget build(BuildContext context) {
    final isFa = strings.isFa;
    return DarkSanctuaryCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          EyebrowPill(text: strings.featuredAuthorEyebrow, darkVariant: true),
          const SizedBox(height: 14),
          Row(
            children: [
              AuthorAvatar(
                author: author,
                size: 64,
                isFa: isFa,
                onDark: true,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      author.name.get(isFa),
                      style: BarginTheme.editorialStyle(
                        isFa,
                        fontSize: 19,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      '${author.role.get(isFa)} • ${author.lifeSpan(isFa)}',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: BarginColors.mintGlow,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            author.description.get(isFa),
            style: const TextStyle(
              fontSize: 13,
              color: BarginColors.textInverseMuted,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 14),
          FollowPillButton(
            following: isFollowing,
            label: isFollowing ? strings.followingBtn : strings.followBtn,
            onDark: true,
            onTap: onToggleFollow,
          ),
        ],
      ),
    );
  }
}
