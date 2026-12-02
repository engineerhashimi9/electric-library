import 'package:flutter/material.dart';
import '../../../core/l10n/bargin_strings.dart';
import '../../../data/models/book_item.dart';
import '../../../shared/widgets/book_cards.dart';
import '../../../shared/widgets/section_header.dart';

/// Seasonal grid of popular books on the Home feed.
class PopularEditionsSection extends StatelessWidget {
  final BarginStrings strings;
  final List<BookItem> books;
  final Set<String> favoriteIds;
  final VoidCallback onViewCatalog;
  final ValueChanged<BookItem> onTapDetail;
  final ValueChanged<BookItem> onTapDownload;
  final ValueChanged<BookItem> onToggleFavorite;

  const PopularEditionsSection({
    super.key,
    required this.strings,
    required this.books,
    required this.favoriteIds,
    required this.onViewCatalog,
    required this.onTapDetail,
    required this.onTapDownload,
    required this.onToggleFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          eyebrow: strings.popularEyebrow,
          title: strings.popularTitle,
          subtitle: strings.popularSubtitle,
          actionLabel: strings.viewFullCatalog,
          onActionTap: onViewCatalog,
        ),
        const SizedBox(height: 16),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: books.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 14,
            childAspectRatio: 0.56,
          ),
          itemBuilder: (context, index) {
            final book = books[index];
            return BookGridCard(
              book: book,
              strings: strings,
              isFavorite: favoriteIds.contains(book.id),
              onTapDetail: () => onTapDetail(book),
              onTapDownload: () => onTapDownload(book),
              onToggleFavorite: () => onToggleFavorite(book),
            );
          },
        ),
      ],
    );
  }
}
