import 'package:flutter/material.dart';
import '../../../core/l10n/bargin_strings.dart';
import '../../../core/theme/bargin_theme.dart';
import '../../../data/models/book_item.dart';
import '../../../shared/widgets/book_cover_art.dart';

/// Horizontal carousel of related archival volumes shown on Book Detail.
class RelatedBooksStrip extends StatelessWidget {
  final List<BookItem> relatedBooks;
  final BarginStrings strings;
  final ValueChanged<BookItem> onSelectBook;

  const RelatedBooksStrip({
    super.key,
    required this.relatedBooks,
    required this.strings,
    required this.onSelectBook,
  });

  @override
  Widget build(BuildContext context) {
    final isFa = strings.isFa;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          strings.relatedTitle,
          style: BarginTheme.editorialStyle(
            isFa,
            fontSize: 19,
            fontWeight: FontWeight.w800,
            color: BarginColors.primary,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          strings.relatedSubtitle,
          style: const TextStyle(
            fontSize: 12.5,
            color: BarginColors.textSecondary,
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 196,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: relatedBooks.length,
            separatorBuilder: (_, _) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final rel = relatedBooks[index];
              return GestureDetector(
                onTap: () => onSelectBook(rel),
                child: Container(
                  width: 124,
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: BarginColors.borderColor),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: BookCoverArt(
                          book: rel,
                          isFa: isFa,
                          borderRadius: 10,
                          compactFallback: true,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        rel.title.get(isFa),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                          color: BarginColors.textPrimary,
                        ),
                      ),
                      Text(
                        rel.author.get(isFa),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 10.5,
                          color: BarginColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
