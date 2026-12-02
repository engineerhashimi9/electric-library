import 'package:flutter/material.dart';
import '../../../core/l10n/bargin_strings.dart';
import '../../../core/theme/bargin_theme.dart';
import '../../../data/models/book_item.dart';
import '../../../shared/widgets/book_cover_art.dart';

/// Saved book card in Favorites shelf showing personal quote & offline download button.
class FavoriteBookCard extends StatelessWidget {
  final BookItem book;
  final BarginStrings strings;
  final VoidCallback onTap;
  final VoidCallback onDownload;
  final VoidCallback onRemoveFavorite;

  const FavoriteBookCard({
    super.key,
    required this.book,
    required this.strings,
    required this.onTap,
    required this.onDownload,
    required this.onRemoveFavorite,
  });

  @override
  Widget build(BuildContext context) {
    final isFa = strings.isFa;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: BarginColors.borderColor),
          boxShadow: BarginTheme.softShadow,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 72,
              height: 104,
              child: BookCoverArt(
                book: book,
                isFa: isFa,
                borderRadius: 10,
                compactFallback: true,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2.5,
                        ),
                        decoration: BoxDecoration(
                          color: BarginColors.bgSecondary,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          book.tag.get(isFa),
                          style: const TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                            color: BarginColors.primary,
                          ),
                        ),
                      ),
                      const Spacer(),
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
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    book.title.get(isFa),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: BarginTheme.editorialStyle(
                      isFa,
                      fontSize: 15.5,
                      fontWeight: FontWeight.w800,
                      color: BarginColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    book.author.get(isFa),
                    style: const TextStyle(
                      fontSize: 12,
                      color: BarginColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '“${book.quote.get(isFa)}”',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 11.5,
                      fontStyle: FontStyle.italic,
                      color: BarginColors.textMuted,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      ElevatedButton.icon(
                        onPressed: onDownload,
                        icon: const Icon(Icons.download_rounded, size: 14),
                        label: Text(strings.downloadBtn),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: BarginColors.primary,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 6,
                          ),
                          minimumSize: Size.zero,
                          textStyle: const TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                      const Spacer(),
                      IconButton(
                        onPressed: onRemoveFavorite,
                        icon: const Icon(
                          Icons.favorite_rounded,
                          color: BarginColors.primaryLight,
                          size: 20,
                        ),
                        tooltip: strings.inFavorites,
                        constraints: const BoxConstraints(),
                        padding: const EdgeInsets.all(6),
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
