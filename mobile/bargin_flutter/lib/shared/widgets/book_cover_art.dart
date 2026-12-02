import 'package:flutter/material.dart';
import '../../core/theme/bargin_theme.dart';
import '../../data/models/book_item.dart';

/// Renders a book cover with realistic spine depth and an editorial fallback
/// when network images are unavailable or loading.
class BookCoverArt extends StatelessWidget {
  final BookItem book;
  final bool isFa;
  final double borderRadius;
  final bool compactFallback;

  const BookCoverArt({
    super.key,
    required this.book,
    required this.isFa,
    this.borderRadius = 12,
    this.compactFallback = false,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: Stack(
        fit: StackFit.expand,
        children: [
          _buildEditorialFallback(),
          Image.network(
            book.coverUrl,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => const SizedBox.shrink(),
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return const SizedBox.shrink();
            },
          ),
          // Realistic 3D book spine shadow on leading edge
          Positioned.directional(
            textDirection: Directionality.of(context),
            top: 0,
            bottom: 0,
            start: 0,
            width: 10,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: AlignmentDirectional.centerStart,
                  end: AlignmentDirectional.centerEnd,
                  colors: [
                    Colors.black.withValues(alpha: 0.34),
                    Colors.black.withValues(alpha: 0.10),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEditorialFallback() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: book.fallbackGradient,
        ),
      ),
      padding: EdgeInsets.all(compactFallback ? 8 : 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(
                Icons.menu_book_rounded,
                size: compactFallback ? 14 : 18,
                color: BarginColors.mintGlow.withValues(alpha: 0.85),
              ),
              Container(
                width: compactFallback ? 14 : 20,
                height: 2,
                color: BarginColors.accentGold.withValues(alpha: 0.75),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                book.title.get(isFa),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: BarginTheme.editorialStyle(
                  isFa,
                  fontSize: compactFallback ? 10.5 : 13,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                book.author.get(isFa),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: compactFallback ? 8.5 : 10,
                  color: BarginColors.textInverseMuted,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
