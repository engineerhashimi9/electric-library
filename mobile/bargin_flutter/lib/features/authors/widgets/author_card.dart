import 'package:flutter/material.dart';
import '../../../core/l10n/bargin_strings.dart';
import '../../../core/theme/bargin_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../../data/models/curator_author.dart';
import 'author_avatar.dart';
import 'follow_pill_button.dart';

/// Directory card displaying a canonical author's biography, era, and follow toggle.
class AuthorCard extends StatelessWidget {
  final CuratorAuthor author;
  final BarginStrings strings;
  final bool isFollowing;
  final VoidCallback onToggleFollow;

  const AuthorCard({
    super.key,
    required this.author,
    required this.strings,
    required this.isFollowing,
    required this.onToggleFollow,
  });

  @override
  Widget build(BuildContext context) {
    final isFa = strings.isFa;
    final totalFollowers = author.followers + (isFollowing ? 1 : 0);

    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: BarginColors.borderColor),
        boxShadow: BarginTheme.softShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              AuthorAvatar(author: author, size: 58, isFa: isFa),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      author.name.get(isFa),
                      style: BarginTheme.editorialStyle(
                        isFa,
                        fontSize: 16.5,
                        fontWeight: FontWeight.w800,
                        color: BarginColors.primary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      author.role.get(isFa),
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: BarginColors.primaryLight,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${author.country.get(isFa)} • ${author.lifeSpan(isFa)}',
                      style: const TextStyle(
                        fontSize: 11,
                        color: BarginColors.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              FollowPillButton(
                following: isFollowing,
                label: isFollowing ? strings.followingBtn : strings.followBtn,
                onTap: onToggleFollow,
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            author.description.get(isFa),
            style: const TextStyle(
              fontSize: 12.5,
              color: BarginColors.textSecondary,
              height: 1.48,
            ),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.only(top: 9),
            decoration: const BoxDecoration(
              border: Border(top: BorderSide(color: BarginColors.borderLight)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    '${author.works} ${strings.worksWord} • ${formatCompactCount(totalFollowers)} ${strings.followersWord}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                      color: BarginColors.textMuted,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  '${strings.exploreCanon} →',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    color: BarginColors.primary,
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
