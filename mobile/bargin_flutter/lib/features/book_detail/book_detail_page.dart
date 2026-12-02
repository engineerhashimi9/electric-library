import 'package:flutter/material.dart';
import '../../core/l10n/bargin_strings.dart';
import '../../core/theme/bargin_theme.dart';
import '../../data/models/book_item.dart';
import '../../data/sample/bargin_sample_data.dart';
import 'widgets/book_detail_hero.dart';
import 'widgets/book_excerpt_dialog.dart';
import 'widgets/book_tabs_section.dart';
import 'widgets/related_books_strip.dart';

/// Folio detail page presenting full archival metadata, inline excerpt reading,
/// borrowing actions, and companion volumes.
class BookDetailPage extends StatefulWidget {
  final BookItem book;
  final BarginStrings strings;
  final bool Function(String id) isFavorite;
  final ValueChanged<BookItem> onToggleFavorite;
  final ValueChanged<BookItem> onDownloadBook;

  const BookDetailPage({
    super.key,
    required this.book,
    required this.strings,
    required this.isFavorite,
    required this.onToggleFavorite,
    required this.onDownloadBook,
  });

  @override
  State<BookDetailPage> createState() => _BookDetailPageState();
}

class _BookDetailPageState extends State<BookDetailPage> {
  int _activeTab = 0; // 0: Overview, 1: Specifications, 2: Reflections
  bool _isBorrowed = false;

  @override
  Widget build(BuildContext context) {
    final s = widget.strings;
    final isFa = s.isFa;
    final book = widget.book;
    final fav = widget.isFavorite(book.id);
    final related = BarginSampleData.allCatalogBooks
        .where((b) => b.id != book.id)
        .take(4)
        .toList();

    return Scaffold(
      backgroundColor: BarginColors.bgPrimary,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: BarginColors.primary),
          onPressed: () => Navigator.of(context).pop(),
          tooltip: s.backToBooks,
        ),
        title: Text(
          book.title.get(isFa),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: BarginTheme.editorialStyle(
            isFa,
            fontSize: 17,
            fontWeight: FontWeight.w800,
            color: BarginColors.primary,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              widget.onToggleFavorite(book);
              setState(() {});
            },
            icon: Icon(
              fav ? Icons.favorite_rounded : Icons.favorite_border_rounded,
              color: fav ? BarginColors.primaryLight : BarginColors.textSecondary,
            ),
            tooltip: fav ? s.inFavorites : s.addToFavorites,
          ),
          IconButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    s.pick(
                      'Book link copied to clipboard',
                      'پیوند کتاب کپی شد',
                    ),
                  ),
                ),
              );
            },
            icon: const Icon(
              Icons.share_outlined,
              color: BarginColors.primary,
            ),
            tooltip: s.shareLabel,
          ),
        ],
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1, color: BarginColors.borderLight),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _BreadcrumbsRow(
              homeLabel: s.breadcrumbHome,
              exploreLabel: s.breadcrumbExplore,
              title: book.title.get(isFa),
            ),
            const SizedBox(height: 14),
            BookDetailHero(
              book: book,
              strings: s,
              isBorrowed: _isBorrowed,
              onBorrow: () {
                setState(() => _isBorrowed = true);
                widget.onDownloadBook(book);
              },
              onReadExcerpt: () => showBookExcerptDialog(
                context,
                book: book,
                strings: s,
              ),
            ),
            const SizedBox(height: 18),
            BookTabsSection(
              book: book,
              strings: s,
              activeTab: _activeTab,
              onTabChanged: (idx) => setState(() => _activeTab = idx),
            ),
            const SizedBox(height: 24),
            RelatedBooksStrip(
              relatedBooks: related,
              strings: s,
              onSelectBook: (rel) {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute<void>(
                    builder: (_) => BookDetailPage(
                      book: rel,
                      strings: s,
                      isFavorite: widget.isFavorite,
                      onToggleFavorite: widget.onToggleFavorite,
                      onDownloadBook: widget.onDownloadBook,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _BreadcrumbsRow extends StatelessWidget {
  final String homeLabel;
  final String exploreLabel;
  final String title;

  const _BreadcrumbsRow({
    required this.homeLabel,
    required this.exploreLabel,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 6,
      children: [
        Text(
          homeLabel,
          style: const TextStyle(
            fontSize: 12,
            color: BarginColors.textSecondary,
            fontWeight: FontWeight.w600,
          ),
        ),
        const Text('/', style: TextStyle(color: BarginColors.textMuted)),
        Text(
          exploreLabel,
          style: const TextStyle(
            fontSize: 12,
            color: BarginColors.textSecondary,
            fontWeight: FontWeight.w600,
          ),
        ),
        const Text('/', style: TextStyle(color: BarginColors.textMuted)),
        Text(
          title,
          style: const TextStyle(
            fontSize: 12,
            color: BarginColors.primary,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }
}
