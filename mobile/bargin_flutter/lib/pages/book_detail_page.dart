import 'package:flutter/material.dart';
import '../l10n/bargin_strings.dart';
import '../models/library_models.dart';
import '../theme/bargin_theme.dart';
import '../widgets/book_cover_art.dart';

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

  void _showExcerptDialog() {
    final s = widget.strings;
    final isFa = s.isFa;
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: BarginColors.bgPrimary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
        title: Text(
          widget.book.title.get(isFa),
          style: BarginTheme.editorialStyle(
            isFa,
            fontSize: 19,
            fontWeight: FontWeight.w800,
            color: BarginColors.primary,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: BarginColors.bgSecondary,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: BarginColors.borderColor),
              ),
              child: Text(
                '“${widget.book.quote.get(isFa)}”',
                style: BarginTheme.editorialStyle(
                  isFa,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  fontStyle: FontStyle.italic,
                  color: BarginColors.textPrimary,
                  height: 1.5,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              widget.book.description.get(isFa),
              style: const TextStyle(
                fontSize: 13,
                color: BarginColors.textSecondary,
                height: 1.55,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(s.pick('Close', 'بستن')),
          ),
        ],
      ),
    );
  }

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
            // Breadcrumbs
            Wrap(
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 6,
              children: [
                Text(
                  s.breadcrumbHome,
                  style: const TextStyle(
                    fontSize: 12,
                    color: BarginColors.textSecondary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Text('/', style: TextStyle(color: BarginColors.textMuted)),
                Text(
                  s.breadcrumbExplore,
                  style: const TextStyle(
                    fontSize: 12,
                    color: BarginColors.textSecondary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Text('/', style: TextStyle(color: BarginColors.textMuted)),
                Text(
                  book.title.get(isFa),
                  style: const TextStyle(
                    fontSize: 12,
                    color: BarginColors.primary,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),

            // Hero Card
            Container(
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
                      // 3D Cover
                      Container(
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
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 7,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color: BarginColors.primary
                                      .withValues(alpha: 0.92),
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: Text(
                                  book.format.toUpperCase(),
                                  style: const TextStyle(
                                    fontSize: 9,
                                    fontWeight: FontWeight.w800,
                                    color: BarginColors.mintGlow,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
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
                                    s.availableInVault,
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
                          onPressed: () {
                            setState(() => _isBorrowed = true);
                            widget.onDownloadBook(book);
                          },
                          icon: Icon(
                            _isBorrowed
                                ? Icons.check_circle_outline_rounded
                                : Icons.download_rounded,
                            size: 18,
                          ),
                          label: Text(
                            _isBorrowed ? s.borrowedLabel : s.borrowBook,
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _isBorrowed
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
                        onPressed: _showExcerptDialog,
                        icon: const Icon(Icons.menu_book_rounded, size: 17),
                        label: Text(s.readExcerpt),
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
            ),
            const SizedBox(height: 18),

            // Segmented Tabs
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: BarginColors.bgSecondary,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: BarginColors.borderColor),
              ),
              child: Row(
                children: [
                  _TabPill(
                    label: s.overviewTab,
                    active: _activeTab == 0,
                    onTap: () => setState(() => _activeTab = 0),
                  ),
                  _TabPill(
                    label: s.specsTab,
                    active: _activeTab == 1,
                    onTap: () => setState(() => _activeTab = 1),
                  ),
                  _TabPill(
                    label: s.reviewsTab,
                    active: _activeTab == 2,
                    onTap: () => setState(() => _activeTab = 2),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            // Active Tab Content
            if (_activeTab == 0) ...[
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: BarginColors.borderColor),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      book.description.get(isFa),
                      style: const TextStyle(
                        fontSize: 13.8,
                        color: BarginColors.textPrimary,
                        height: 1.65,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [BarginColors.bgDark, BarginColors.bgDarkSurface],
                        ),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            s.notableExcerptLabel,
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.9,
                              color: BarginColors.mintGlow,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '“${book.quote.get(isFa)}”',
                            style: BarginTheme.editorialStyle(
                              isFa,
                              fontSize: 15.5,
                              fontWeight: FontWeight.w600,
                              fontStyle: FontStyle.italic,
                              color: Colors.white,
                              height: 1.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: BarginColors.bgSecondary,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: BarginColors.borderColor),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            s.curatorNoteLabel,
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.8,
                              color: BarginColors.primary,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            book.curatorNote.get(isFa),
                            style: const TextStyle(
                              fontSize: 13,
                              color: BarginColors.textSecondary,
                              height: 1.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ] else if (_activeTab == 1) ...[
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: BarginColors.borderColor),
                ),
                child: Column(
                  children: [
                    _SpecRow(label: s.isbnLabel, value: book.isbn),
                    _SpecRow(label: s.publishedLabel, value: book.year),
                    _SpecRow(label: s.pagesLabel, value: '${book.pages} pp'),
                    _SpecRow(
                      label: s.formatLabel,
                      value: book.format.toUpperCase(),
                    ),
                    _SpecRow(
                      label: s.languageLabel,
                      value: book.language.get(isFa),
                    ),
                    _SpecRow(
                      label: s.publisherLabel,
                      value: book.publisher.get(isFa),
                    ),
                    _SpecRow(label: s.shelfLabel, value: book.shelf),
                    _SpecRow(
                      label: s.fileSizeLabel,
                      value: book.fileSize,
                      isLast: true,
                    ),
                  ],
                ),
              ),
            ] else ...[
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: BarginColors.borderColor),
                ),
                child: Column(
                  children: [
                    _ReflectionTile(
                      scholar: isFa ? 'دکتر سارا احمدی' : 'Dr. Sara Ahmadi',
                      note: isFa
                          ? 'نسخه بایگانی با حاشیه‌نویسی‌های دقیق و خوانایی بسیار عالی برای پژوهش‌های دانشگاهی.'
                          : 'Impeccable archival fidelity with deeply thoughtful marginalia and crisp typography.',
                      rating: '5.0',
                    ),
                    const Divider(height: 22, color: BarginColors.borderLight),
                    _ReflectionTile(
                      scholar: isFa ? 'الیاس رحیمی' : 'Elias Rahimi',
                      note: isFa
                          ? 'ترجمه و همگام‌سازی متن بین دستگاه‌ها تجربه‌ای بی‌نظیر فراهم می‌کند.'
                          : 'Seamless translation apparatus and synchronized annotations across devices.',
                      rating: '4.8',
                    ),
                  ],
                ),
              ),
            ],

            const SizedBox(height: 24),

            // Related Books
            Text(
              s.relatedTitle,
              style: BarginTheme.editorialStyle(
                isFa,
                fontSize: 19,
                fontWeight: FontWeight.w800,
                color: BarginColors.primary,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              s.relatedSubtitle,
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
                itemCount: related.length,
                separatorBuilder: (_, _) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  final rel = related[index];
                  return GestureDetector(
                    onTap: () {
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
        ),
      ),
    );
  }
}

class _TabPill extends StatelessWidget {
  final String label;
  final bool active;
  final VoidCallback onTap;

  const _TabPill({
    required this.label,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(vertical: 9),
          decoration: BoxDecoration(
            color: active ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
            boxShadow: active ? BarginTheme.softShadow : null,
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 12,
              fontWeight: active ? FontWeight.w800 : FontWeight.w600,
              color: active ? BarginColors.primary : BarginColors.textSecondary,
            ),
          ),
        ),
      ),
    );
  }
}

class _SpecRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isLast;

  const _SpecRow({
    required this.label,
    required this.value,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        border: isLast
            ? null
            : const Border(bottom: BorderSide(color: BarginColors.borderLight)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 4,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: BarginColors.textMuted,
              ),
            ),
          ),
          Expanded(
            flex: 6,
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
                color: BarginColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ReflectionTile extends StatelessWidget {
  final String scholar;
  final String note;
  final String rating;

  const _ReflectionTile({
    required this.scholar,
    required this.note,
    required this.rating,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              scholar,
              style: const TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w800,
                color: BarginColors.primary,
              ),
            ),
            Row(
              children: [
                const Icon(
                  Icons.star_rounded,
                  size: 14,
                  color: BarginColors.accentGold,
                ),
                const SizedBox(width: 3),
                Text(
                  rating,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          note,
          style: const TextStyle(
            fontSize: 12.5,
            color: BarginColors.textSecondary,
            height: 1.5,
          ),
        ),
      ],
    );
  }
}
