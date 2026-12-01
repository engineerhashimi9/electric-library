import 'package:flutter/material.dart';
import '../l10n/bargin_strings.dart';
import '../models/library_models.dart';
import '../theme/bargin_theme.dart';
import '../widgets/book_cover_art.dart';
import '../widgets/eyebrow_pill.dart';

class ExploreLibraryPage extends StatefulWidget {
  final BarginStrings strings;
  final Set<String> favoriteIds;
  final String initialGenre;
  final ValueChanged<BookItem> onOpenBookDetail;
  final ValueChanged<BookItem> onToggleFavorite;
  final ValueChanged<BookItem> onDownloadBook;

  const ExploreLibraryPage({
    super.key,
    required this.strings,
    required this.favoriteIds,
    this.initialGenre = 'All Genres',
    required this.onOpenBookDetail,
    required this.onToggleFavorite,
    required this.onDownloadBook,
  });

  @override
  State<ExploreLibraryPage> createState() => _ExploreLibraryPageState();
}

class _ExploreLibraryPageState extends State<ExploreLibraryPage> {
  final TextEditingController _searchController = TextEditingController();
  late String _selectedGenre;
  String _sortBy = 'popular'; // 'popular' | 'rating' | 'title'
  bool _isGrid = true;

  static const List<({String key, String en, String fa})> _genres = [
    (key: 'All Genres', en: 'All Genres', fa: 'همه ژانرها'),
    (key: 'Literary Fiction', en: 'Literary Fiction', fa: 'ادبیات داستانی'),
    (key: 'Dark Academia', en: 'Dark Academia', fa: 'آکادمی تاریک'),
    (key: 'Philosophy', en: 'Philosophy', fa: 'فلسفه'),
    (key: 'Gothic Mystery', en: 'Gothic Mystery', fa: 'معمایی و گوتیک'),
    (key: 'Sci-Fi & Speculative', en: 'Classics & Spec.', fa: 'کلاسیک مدرن'),
  ];

  @override
  void initState() {
    super.initState();
    _selectedGenre = widget.initialGenre;
  }

  @override
  void didUpdateWidget(covariant ExploreLibraryPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialGenre != widget.initialGenre &&
        widget.initialGenre != _selectedGenre) {
      _selectedGenre = widget.initialGenre;
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<BookItem> get _filteredBooks {
    final isFa = widget.strings.isFa;
    final query = _searchController.text.trim().toLowerCase();

    final list = BarginSampleData.allCatalogBooks.where((book) {
      if (_selectedGenre != 'All Genres' &&
          book.genre.en.toLowerCase() != _selectedGenre.toLowerCase()) {
        return false;
      }
      if (query.isEmpty) return true;
      final haystack = [
        book.title.en,
        book.title.fa,
        book.author.en,
        book.author.fa,
        book.genre.en,
        book.genre.fa,
      ].join(' ').toLowerCase();
      return haystack.contains(query);
    }).toList();

    if (_sortBy == 'rating') {
      list.sort((a, b) => b.numericRating.compareTo(a.numericRating));
    } else if (_sortBy == 'title') {
      list.sort(
        (a, b) => a.title.get(isFa).compareTo(b.title.get(isFa)),
      );
    }
    return list;
  }

  void _resetAll() {
    setState(() {
      _searchController.clear();
      _selectedGenre = 'All Genres';
      _sortBy = 'popular';
    });
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.strings;
    final isFa = s.isFa;
    final books = _filteredBooks;

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // CatalogHero
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFFE6F4F3), Color(0xFFF6FBFB)],
              ),
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: BarginColors.borderColor),
              boxShadow: BarginTheme.softShadow,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                EyebrowPill(text: s.exploreEyebrow),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        s.exploreTitle,
                        style: BarginTheme.editorialStyle(
                          isFa,
                          fontSize: 23,
                          fontWeight: FontWeight.w800,
                          color: BarginColors.primary,
                          height: 1.22,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: BarginColors.borderColor),
                      ),
                      child: const Icon(
                        Icons.auto_stories_outlined,
                        color: BarginColors.primary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  s.exploreDesc,
                  style: const TextStyle(
                    fontSize: 13,
                    color: BarginColors.textSecondary,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Search Input
          TextField(
            controller: _searchController,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              hintText: s.exploreSearchHint,
              hintStyle: const TextStyle(
                fontSize: 13,
                color: BarginColors.textMuted,
              ),
              prefixIcon: const Icon(
                Icons.search_rounded,
                color: BarginColors.primary,
              ),
              suffixIcon: _searchController.text.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.close_rounded, size: 18),
                      onPressed: () => setState(() => _searchController.clear()),
                    )
                  : null,
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 12,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(color: BarginColors.borderColor),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(color: BarginColors.borderColor),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(
                  color: BarginColors.primaryLight,
                  width: 1.5,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Genre Filter Chips
          SizedBox(
            height: 36,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _genres.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final g = _genres[index];
                final active = _selectedGenre == g.key;
                return ChoiceChip(
                  label: Text(isFa ? g.fa : g.en),
                  selected: active,
                  onSelected: (_) => setState(() => _selectedGenre = g.key),
                  showCheckmark: false,
                  labelStyle: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: active ? Colors.white : BarginColors.textPrimary,
                  ),
                  selectedColor: BarginColors.primary,
                  backgroundColor: Colors.white,
                  side: BorderSide(
                    color:
                        active ? BarginColors.primary : BarginColors.borderColor,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(999),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 14),

          // Toolbar: count + sort + view toggle
          Row(
            children: [
              Expanded(
                child: Text(
                  s.showingTitles(books.length),
                  style: const TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: BarginColors.textSecondary,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: BarginColors.borderColor),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: _sortBy,
                    isDense: true,
                    icon: const Icon(
                      Icons.keyboard_arrow_down_rounded,
                      size: 18,
                      color: BarginColors.primary,
                    ),
                    style: TextStyle(
                      fontFamily: BarginTheme.uiFont(isFa),
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: BarginColors.textPrimary,
                    ),
                    items: [
                      DropdownMenuItem(value: 'popular', child: Text(s.sortPopular)),
                      DropdownMenuItem(value: 'rating', child: Text(s.sortRating)),
                      DropdownMenuItem(value: 'title', child: Text(s.sortTitle)),
                    ],
                    onChanged: (val) {
                      if (val != null) setState(() => _sortBy = val);
                    },
                  ),
                ),
              ),
              const SizedBox(width: 8),
              _ViewToggleButtons(
                isGrid: _isGrid,
                onChanged: (grid) => setState(() => _isGrid = grid),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Book Results or Empty State
          if (books.isEmpty)
            _EmptyCatalogCard(strings: s, onReset: _resetAll)
          else if (_isGrid)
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
                return _ExploreGridCard(
                  book: book,
                  strings: s,
                  isFavorite: widget.favoriteIds.contains(book.id),
                  onTap: () => widget.onOpenBookDetail(book),
                  onToggleFavorite: () => widget.onToggleFavorite(book),
                  onDownload: () => widget.onDownloadBook(book),
                );
              },
            )
          else
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: books.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final book = books[index];
                return _ExploreListCard(
                  book: book,
                  strings: s,
                  isFavorite: widget.favoriteIds.contains(book.id),
                  onTap: () => widget.onOpenBookDetail(book),
                  onToggleFavorite: () => widget.onToggleFavorite(book),
                  onDownload: () => widget.onDownloadBook(book),
                );
              },
            ),

          const SizedBox(height: 24),

          // CollectionSpotlight Banner
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [BarginColors.bgDark, BarginColors.bgDarkSurface],
              ),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: BarginColors.borderDark),
              boxShadow: BarginTheme.elevatedDarkShadow,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                EyebrowPill(text: s.fallEyebrow, darkVariant: true),
                const SizedBox(height: 12),
                Text(
                  s.fallTitle,
                  style: BarginTheme.editorialStyle(
                    isFa,
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  s.fallDesc,
                  style: const TextStyle(
                    fontSize: 13,
                    color: BarginColors.textInverseMuted,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 14),
                ElevatedButton.icon(
                  onPressed: () {
                    setState(() => _selectedGenre = 'Literary Fiction');
                  },
                  icon: const Icon(Icons.arrow_forward_rounded, size: 16),
                  label: Text(s.exploreCollection),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: BarginColors.primaryLight,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ExploreGridCard extends StatelessWidget {
  final BookItem book;
  final BarginStrings strings;
  final bool isFavorite;
  final VoidCallback onTap;
  final VoidCallback onToggleFavorite;
  final VoidCallback onDownload;

  const _ExploreGridCard({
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
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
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
              height: 148,
              width: double.infinity,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  GestureDetector(
                    onTap: onTap,
                    child: BookCoverArt(book: book, isFa: isFa, borderRadius: 0),
                  ),
                  Positioned.directional(
                    textDirection: Directionality.of(context),
                    top: 8,
                    start: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: BarginColors.primary.withValues(alpha: 0.90),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        book.format.toUpperCase(),
                        style: const TextStyle(
                          fontSize: 9.5,
                          fontWeight: FontWeight.w800,
                          color: BarginColors.mintGlow,
                        ),
                      ),
                    ),
                  ),
                  Positioned.directional(
                    textDirection: Directionality.of(context),
                    top: 8,
                    end: 8,
                    child: InkWell(
                      onTap: onToggleFavorite,
                      child: Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.94),
                          shape: BoxShape.circle,
                          border: Border.all(color: BarginColors.borderColor),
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
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(10),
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
                        const SizedBox(width: 3),
                        Text(
                          book.rating,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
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
                    ),
                    const SizedBox(height: 5),
                    GestureDetector(
                      onTap: onTap,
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
                      ),
                    ),
                    const Spacer(),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: onTap,
                            style: OutlinedButton.styleFrom(
                              foregroundColor: BarginColors.primary,
                              side: const BorderSide(
                                color: BarginColors.borderColor,
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 6),
                              minimumSize: Size.zero,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: Text(
                              strings.detailBtn,
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: onDownload,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: BarginColors.primary,
                              foregroundColor: Colors.white,
                              elevation: 0,
                              padding: const EdgeInsets.symmetric(vertical: 6),
                              minimumSize: Size.zero,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: Text(
                              strings.downloadBtn,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ],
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

class _ExploreListCard extends StatelessWidget {
  final BookItem book;
  final BarginStrings strings;
  final bool isFavorite;
  final VoidCallback onTap;
  final VoidCallback onToggleFavorite;
  final VoidCallback onDownload;

  const _ExploreListCard({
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

class _ViewToggleButtons extends StatelessWidget {
  final bool isGrid;
  final ValueChanged<bool> onChanged;

  const _ViewToggleButtons({required this.isGrid, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: BarginColors.borderColor),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _toggleItem(Icons.grid_view_rounded, isGrid, () => onChanged(true)),
          _toggleItem(
            Icons.view_list_rounded,
            !isGrid,
            () => onChanged(false),
          ),
        ],
      ),
    );
  }

  Widget _toggleItem(IconData icon, bool active, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: active ? BarginColors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          icon,
          size: 16,
          color: active ? Colors.white : BarginColors.textSecondary,
        ),
      ),
    );
  }
}

class _EmptyCatalogCard extends StatelessWidget {
  final BarginStrings strings;
  final VoidCallback onReset;

  const _EmptyCatalogCard({required this.strings, required this.onReset});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: BarginColors.borderColor),
      ),
      child: Column(
        children: [
          const Icon(
            Icons.menu_book_outlined,
            size: 40,
            color: BarginColors.primaryLight,
          ),
          const SizedBox(height: 10),
          Text(
            strings.emptyCatalogTitle,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: BarginColors.primary,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            strings.emptyCatalogDesc,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 12.5,
              color: BarginColors.textSecondary,
            ),
          ),
          const SizedBox(height: 14),
          ElevatedButton(
            onPressed: onReset,
            style: ElevatedButton.styleFrom(
              backgroundColor: BarginColors.primary,
              foregroundColor: Colors.white,
            ),
            child: Text(strings.resetFilters),
          ),
        ],
      ),
    );
  }
}
