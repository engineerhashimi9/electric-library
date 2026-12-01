import 'package:flutter/material.dart';
import '../../l10n/bargin_strings.dart';
import '../../models/library_models.dart';
import '../../theme/bargin_theme.dart';
import '../book_cover_art.dart';

class SpotlightBookCard extends StatelessWidget {
  final BookItem book;
  final BarginStrings strings;
  final bool isBookmarked;
  final VoidCallback onTapDetail;
  final VoidCallback onToggleBookmark;

  const SpotlightBookCard({
    super.key,
    required this.book,
    required this.strings,
    required this.isBookmarked,
    required this.onTapDetail,
    required this.onToggleBookmark,
  });

  @override
  Widget build(BuildContext context) {
    final isFa = strings.isFa;

    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            BarginColors.bgDark,
            Color(0xFF0B5852),
            BarginColors.bgDarkSurface,
          ],
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: BarginColors.borderDark, width: 1.2),
        boxShadow: BarginTheme.elevatedDarkShadow,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Stack(
          children: [
            // Ambient top-end radial highlight
            Positioned.directional(
              textDirection: Directionality.of(context),
              top: -45,
              end: -45,
              child: Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      BarginColors.primaryLight.withValues(alpha: 0.34),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header row: badge + rating pill
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4.5,
                          ),
                          decoration: BoxDecoration(
                            color: BarginColors.bgDarkAccent
                                .withValues(alpha: 0.9),
                            borderRadius: BorderRadius.circular(999),
                            border: Border.all(
                              color: BarginColors.primaryLight
                                  .withValues(alpha: 0.45),
                            ),
                          ),
                          child: Text(
                            strings.spotlightBadge,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 9.5,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.5,
                              color: BarginColors.mintGlow,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 9,
                          vertical: 4.5,
                        ),
                        decoration: BoxDecoration(
                          color:
                              BarginColors.bgDarkSurface.withValues(alpha: 0.85),
                          borderRadius: BorderRadius.circular(999),
                          border: Border.all(
                            color:
                                BarginColors.primaryLight.withValues(alpha: 0.30),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.star_rounded,
                              size: 14,
                              color: BarginColors.accentGold,
                            ),
                            const SizedBox(width: 3),
                            Text(
                              book.rating,
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(width: 3),
                            Text(
                              '(${book.reviews})',
                              style: const TextStyle(
                                fontSize: 11,
                                color: BarginColors.textInverseMuted,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  // Book cover + editorial metadata
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      GestureDetector(
                        onTap: onTapDetail,
                        child: Container(
                          width: 84,
                          height: 122,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: BarginColors.primaryLight.withValues(alpha: 0.45),
                            ),
                            boxShadow: BarginTheme.bookShadow,
                          ),
                          child: BookCoverArt(
                            book: book,
                            isFa: isFa,
                            borderRadius: 11,
                            compactFallback: true,
                          ),
                        ),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              book.genre.get(isFa),
                              style: const TextStyle(
                                fontSize: 10.5,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 0.8,
                                color: BarginColors.mintGlow,
                              ),
                            ),
                            const SizedBox(height: 5),
                            GestureDetector(
                              onTap: onTapDetail,
                              child: Text(
                                book.title.get(isFa),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontFamily: 'Georgia',
                                  fontSize: 17.5,
                                  fontWeight: FontWeight.w800,
                                  color: Colors.white,
                                  height: 1.25,
                                ),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              book.author.get(isFa),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 13,
                                color: BarginColors.textInverseMuted,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 7),
                            Text(
                              book.description.get(isFa),
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 12,
                                color: BarginColors.textInverseMuted
                                    .withValues(alpha: 0.88),
                                height: 1.45,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  // Bottom actions: Detail + Bookmark
                  Row(
                    children: [
                      Expanded(
                        child: Material(
                          color: BarginColors.primaryLight,
                          borderRadius: BorderRadius.circular(12),
                          child: InkWell(
                            onTap: onTapDetail,
                            borderRadius: BorderRadius.circular(12),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 11),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(
                                    Icons.info_outline_rounded,
                                    size: 16,
                                    color: Colors.white,
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    strings.detailBtn,
                                    style: const TextStyle(
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Material(
                        color: isBookmarked
                            ? Colors.white
                            : BarginColors.bgDarkSurface,
                        borderRadius: BorderRadius.circular(12),
                        child: InkWell(
                          onTap: onToggleBookmark,
                          borderRadius: BorderRadius.circular(12),
                          child: Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: isBookmarked
                                    ? Colors.white
                                    : BarginColors.primaryLight
                                        .withValues(alpha: 0.35),
                              ),
                            ),
                            child: Icon(
                              isBookmarked
                                  ? Icons.bookmark_rounded
                                  : Icons.bookmark_outline_rounded,
                              size: 20,
                              color: isBookmarked
                                  ? BarginColors.primary
                                  : Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
