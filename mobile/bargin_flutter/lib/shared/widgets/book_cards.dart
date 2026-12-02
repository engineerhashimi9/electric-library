import 'package:flutter/material.dart';
import '../../core/l10n/bargin_strings.dart';
import '../../core/theme/bargin_theme.dart';
import '../../data/models/book_item.dart';
import 'book_cover_art.dart';

/// Circular favorite toggle button overlaid on book covers.
class FavoriteIconButton extends StatelessWidget {
  final bool isFavorite;
  final VoidCallback onTap;

  const FavoriteIconButton({
    super.key,
    required this.isFavorite,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white.withValues(alpha: 0.94),
      shape: const CircleBorder(),
      elevation: 1,
      child: InkWell(
        onTap: onTap,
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
            isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
            size: 16,
            color: isFavorite
                ? BarginColors.primaryLight
                : BarginColors.textSecondary,
          ),
        ),
      ),
    );
  }
}

/// Overlay badge shown on the leading top corner of a book cover.
class BookCoverTagPill extends StatelessWidget {
  final String label;

  const BookCoverTagPill({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3.5),
      decoration: BoxDecoration(
        color: BarginColors.primary.withValues(alpha: 0.90),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label.toUpperCase(),
        style: const TextStyle(
          fontSize: 9.5,
          fontWeight: FontWeight.w800,
          letterSpacing: 0.4,
          color: BarginColors.mintGlow,
        ),
      ),
    );
  }
}

/// Unified 2-column grid book card used in Home and Explore pages.
class BookGridCard extends StatelessWidget {
  final BookItem book;
  final BarginStrings strings;
  final bool isFavorite;
  final VoidCallback onTapDetail;
  final VoidCallback onTapDownload;
  final VoidCallback onToggleFavorite;
  final bool showFormatBadge;
  final bool showAvailability;

  const BookGridCard({
    super.key,
    required this.book,
    required this.strings,
    required this.isFavorite,
    required this.onTapDetail,
    required this.onTapDownload,
    required this.onToggleFavorite,
    this.showFormatBadge = false,
    this.showAvailability = false,
  });

  @override
  Widget build(BuildContext context) {
    final isFa = strings.isFa;
    final badgeLabel =
        showFormatBadge ? book.format : book.tag.get(isFa);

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
            SizedBox(
              height: 150,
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
                    top: 8,
                    start: 8,
                    child: BookCoverTagPill(label: badgeLabel),
                  ),
                  Positioned.directional(
                    textDirection: Directionality.of(context),
                    top: 8,
                    end: 8,
                    child: FavoriteIconButton(
                      isFavorite: isFavorite,
                      onTap: onToggleFavorite,
                    ),
                  ),
                ],
              ),
            ),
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
                        if (showAvailability) ...[
                          const Spacer(),
                          Text(
                            book.available ? strings.availableLabel : 'Hold',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: book.available
                                  ? BarginColors.primaryLight
                                  : BarginColors.accentGoldText,
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 5),
                    GestureDetector(
                      onTap: onTapDetail,
                      child: Text(
                        book.title.get(isFa),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: BarginTheme.editorialStyle(
                          isFa,
                          fontSize: 13.5,
                          fontWeight: FontWeight.w800,
                          color: BarginColors.textPrimary,
                          height: 1.24,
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

/// Horizontal book card used when Explore catalog is toggled to list view.
class BookListCard extends StatelessWidget {
  final BookItem book;
  final BarginStrings strings;
  final bool isFavorite;
  final VoidCallback onTap;
  final VoidCallback onToggleFavorite;
  final VoidCallback onDownload;

  const BookListCard({
    super.key,
    required this.book,
    required this.strings,
    required this.isFavorite,
    required this.onTap,
    required this.onToggleFavorite,
    required this.onDownload,
  });

  @override
  Widget build(BuildContext context) {
    final isFa = strings.isFa;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: BarginColors.borderColor),
          boxShadow: BarginTheme.softShadow,
        ),
        child: Row(
          children: [
            SizedBox(
              width: 72,
              height: 102,
              child: BookCoverArt(
                book: book,
                isFa: isFa,
                borderRadius: 10,
                compactFallback: true,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 7,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: BarginColors.bgSecondary,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          book.genre.get(isFa),
                          style: const TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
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
                    maxLines: 1,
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
                    '${book.author.get(isFa)} • ${book.pages} pp',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12,
                      color: BarginColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      TextButton.icon(
                        onPressed: onDownload,
                        icon: const Icon(Icons.download_rounded, size: 15),
                        label: Text(strings.downloadBtn),
                        style: TextButton.styleFrom(
                          foregroundColor: BarginColors.primary,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          minimumSize: Size.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                      ),
                      const Spacer(),
                      IconButton(
                        onPressed: onToggleFavorite,
                        icon: Icon(
                          isFavorite
                              ? Icons.favorite_rounded
                              : Icons.favorite_border_rounded,
                          size: 19,
                          color: isFavorite
                              ? BarginColors.primaryLight
                              : BarginColors.textSecondary,
                        ),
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
