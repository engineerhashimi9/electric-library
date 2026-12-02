import 'package:flutter/material.dart';
import '../../../core/l10n/bargin_strings.dart';
import '../../../core/theme/bargin_theme.dart';
import '../../../data/models/book_item.dart';
import '../../../shared/widgets/book_cards.dart';
import '../../../shared/widgets/book_cover_art.dart';

/// Top folio presentation card with 3D cover, availability indicator,
/// borrow button, and online excerpt trigger.
class BookDetailHero extends StatelessWidget {
  final BookItem book;
  final BarginStrings strings;
  final bool isBorrowed;
  final VoidCallback onBorrow;
  final VoidCallback onReadExcerpt;

  const BookDetailHero({
    super.key,
    required this.book,
    required this.strings,
    required this.isBorrowed,
    required this.onBorrow,
    required this.onReadExcerpt,
  });

  @override
  Widget build(BuildContext context) {
    final isFa = strings.isFa;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: BarginColors.borderColor),
        boxShadow: BarginTheme.softShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _DetailCoverFrame(book: book, isFa: isFa),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 9,
                        vertical: 3.5,
                      ),
                      decoration: BoxDecoration(
                        color: BarginColors.bgSecondary,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        book.genre.get(isFa),
                        style: const TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w800,
                          color: BarginColors.primary,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      book.title.get(isFa),
                      style: BarginTheme.editorialStyle(
                        isFa,
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: BarginColors.primary,
                        height: 1.22,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      book.author.get(isFa),
                      style: const TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                        color: BarginColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        const Icon(
                          Icons.star_rounded,
                          size: 16,
                          color: BarginColors.accentGold,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          book.rating,
                          style: const TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '(${book.reviews})',
                          style: const TextStyle(
                            fontSize: 12,
                            color: BarginColors.textMuted,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Container(
                          width: 7,
                          height: 7,
                          decoration: const BoxDecoration(
                            color: BarginColors.primaryLight,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Flexible(
                          child: Text(
                            strings.availableInVault,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              color: BarginColors.primary,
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
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: onBorrow,
                  icon: Icon(
                    isBorrowed
                        ? Icons.check_circle_outline_rounded
                        : Icons.download_rounded,
                    size: 18,
                  ),
                  label: Text(
                    isBorrowed ? strings.borrowedLabel : strings.borrowBook,
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isBorrowed
                        ? BarginColors.primaryLight
                        : BarginColors.primary,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              OutlinedButton.icon(
                onPressed: onReadExcerpt,
                icon: const Icon(Icons.menu_book_rounded, size: 17),
                label: Text(strings.readExcerpt),
                style: OutlinedButton.styleFrom(
                  foregroundColor: BarginColors.primary,
                  side: const BorderSide(color: BarginColors.borderColor),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DetailCoverFrame extends StatelessWidget {
  final BookItem book;
  final bool isFa;

  const _DetailCoverFrame({required this.book, required this.isFa});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 112,
      height: 162,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        boxShadow: BarginTheme.bookShadow,
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          BookCoverArt(
            book: book,
            isFa: isFa,
            borderRadius: 14,
            compactFallback: true,
          ),
          Positioned.directional(
            textDirection: Directionality.of(context),
            top: 8,
            start: 8,
            child: BookCoverTagPill(label: book.format),
          ),
        ],
      ),
    );
  }
}
