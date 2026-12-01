import 'package:flutter/material.dart';
import '../../l10n/bargin_strings.dart';
import '../../models/library_models.dart';
import '../../theme/bargin_theme.dart';
import '../book_cover_art.dart';
import '../eyebrow_pill.dart';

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
        EyebrowPill(text: strings.popularEyebrow),
        const SizedBox(height: 10),
        Text(
          strings.popularTitle,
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
                strings.popularSubtitle,
                style: const TextStyle(
                  fontSize: 13,
                  color: BarginColors.textSecondary,
                  height: 1.4,
                ),
              ),
            ),
            const SizedBox(width: 12),
            GestureDetector(
              onTap: onViewCatalog,
              child: Text(
                strings.viewFullCatalog,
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
          itemCount: books.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 14,
            childAspectRatio: 0.56,
          ),
          itemBuilder: (context, index) {
            final book = books[index];
            final isFav = favoriteIds.contains(book.id);
            return _BookEditionCard(
              book: book,
              strings: strings,
              isFavorite: isFav,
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

class _BookEditionCard extends StatelessWidget {
  final BookItem book;
  final BarginStrings strings;
  final bool isFavorite;
  final VoidCallback onTapDetail;
  final VoidCallback onTapDownload;
  final VoidCallback onToggleFavorite;

  const _BookEditionCard({
    required this.book,
    required this.strings,
    required this.isFavorite,
    required this.onTapDetail,
    required this.onTapDownload,
    required this.onToggleFavorite,
  });

  @override
  Widget build(BuildContext context) {
    final isFa = strings.isFa;

    return Container(
      decoration: BoxDecoration(
        color: BarginColors.bgCard,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: BarginColors.borderColor),
        boxShadow: BarginTheme.softShadow,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(17),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Cover image area with tag pill & favorite heart button
            SizedBox(
              height: 152,
              width: double.infinity,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  GestureDetector(
                    onTap: onTapDetail,
                    child: BookCoverArt(
                      book: book,
                      isFa: isFa,
                      borderRadius: 0,
                    ),
                  ),
                  Positioned.directional(
                    textDirection: Directionality.of(context),
                    top: 9,
                    start: 9,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3.5,
                      ),
                      decoration: BoxDecoration(
                        color: BarginColors.primary.withValues(alpha: 0.90),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        book.tag.get(isFa).toUpperCase(),
                        style: const TextStyle(
                          fontSize: 9.5,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.4,
                          color: BarginColors.mintGlow,
                        ),
                      ),
                    ),
                  ),
                  Positioned.directional(
                    textDirection: Directionality.of(context),
                    top: 8,
                    end: 8,
                    child: Material(
                      color: Colors.white.withValues(alpha: 0.94),
                      shape: const CircleBorder(),
                      elevation: 1,
                      child: InkWell(
                        onTap: onToggleFavorite,
                        customBorder: const CircleBorder(),
                        child: Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: isFavorite
                                  ? BarginColors.primaryLight
                                  : BarginColors.borderColor,
                            ),
                          ),
                          child: Icon(
                            isFavorite
                                ? Icons.favorite_rounded
                                : Icons.favorite_border_rounded,
                            size: 16,
                            color: isFavorite
                                ? BarginColors.primaryLight
                                : BarginColors.textSecondary,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Card body
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(11, 10, 11, 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.star_rounded,
                          size: 14,
                          color: BarginColors.accentGold,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          book.rating,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                            color: BarginColors.textPrimary,
                          ),
                        ),
                      ],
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
                          fontSize: 13.5,
                          fontWeight: FontWeight.w800,
                          color: BarginColors.textPrimary,
                          height: 1.25,
                        ),
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      book.author.get(isFa),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 11.5,
                        color: BarginColors.textSecondary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.only(top: 8),
                      decoration: const BoxDecoration(
                        border: Border(
                          top: BorderSide(color: BarginColors.borderLight),
                        ),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: _MiniCardButton(
                              label: strings.detailBtn,
                              icon: Icons.info_outline_rounded,
                              filled: false,
                              onTap: onTapDetail,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: _MiniCardButton(
                              label: strings.downloadBtn,
                              icon: Icons.menu_book_rounded,
                              filled: true,
                              onTap: onTapDownload,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MiniCardButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool filled;
  final VoidCallback onTap;

  const _MiniCardButton({
    required this.label,
    required this.icon,
    required this.filled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: filled ? BarginColors.primary : BarginColors.bgSecondary,
      borderRadius: BorderRadius.circular(8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 7),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 12,
                color: filled ? Colors.white : BarginColors.primary,
              ),
              const SizedBox(width: 4),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w700,
                    color: filled ? Colors.white : BarginColors.primary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
