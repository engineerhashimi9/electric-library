import 'package:flutter/material.dart';
import '../../core/l10n/bargin_strings.dart';
import '../../core/theme/bargin_theme.dart';
import '../../data/models/book_item.dart';
import '../../data/sample/bargin_sample_data.dart';
import '../../shared/widgets/bargin_dropdown.dart';
import '../../shared/widgets/bargin_search_field.dart';
import '../../shared/widgets/book_cards.dart';
import '../../shared/widgets/empty_state_card.dart';
import '../../shared/widgets/eyebrow_pill.dart';
import '../../shared/widgets/filter_chip_strip.dart';
import '../../shared/widgets/sanctuary_cards.dart';

/// Archival catalog screen supporting live search, genre filtering, sorting,
/// and switching between grid and list views.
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

  static const List<FilterChipOption> _genres = [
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
      list.sort((a, b) => a.title.get(isFa).compareTo(b.title.get(isFa)));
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
          _ExploreHero(strings: s),
          const SizedBox(height: 16),
          BarginSearchField(
            controller: _searchController,
            hintText: s.exploreSearchHint,
            onChanged: (_) => setState(() {}),
            onClear: () => setState(() => _searchController.clear()),
          ),
          const SizedBox(height: 12),
          FilterChipStrip(
            options: _genres,
            selectedKey: _selectedGenre,
            isFa: isFa,
            onSelected: (key) => setState(() => _selectedGenre = key),
          ),
          const SizedBox(height: 14),
          _CatalogToolbar(
            countLabel: s.showingTitles(books.length),
            sortBy: _sortBy,
            isGrid: _isGrid,
            strings: s,
            onSortChanged: (val) => setState(() => _sortBy = val),
            onViewChanged: (grid) => setState(() => _isGrid = grid),
          ),
          const SizedBox(height: 16),
          if (books.isEmpty)
            EmptyStateCard(
              icon: Icons.menu_book_outlined,
              title: s.emptyCatalogTitle,
              description: s.emptyCatalogDesc,
              actionLabel: s.resetFilters,
              onAction: _resetAll,
              isFa: isFa,
            )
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
                return BookGridCard(
                  book: book,
                  strings: s,
                  isFavorite: widget.favoriteIds.contains(book.id),
                  showFormatBadge: true,
                  showAvailability: true,
                  onTapDetail: () => widget.onOpenBookDetail(book),
                  onToggleFavorite: () => widget.onToggleFavorite(book),
                  onTapDownload: () => widget.onDownloadBook(book),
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
                return BookListCard(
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
          _FallCollectionBanner(
            strings: s,
            onExploreCollection: () {
              setState(() => _selectedGenre = 'Literary Fiction');
            },
          ),
        ],
      ),
    );
  }
}

class _ExploreHero extends StatelessWidget {
  final BarginStrings strings;

  const _ExploreHero({required this.strings});

  @override
  Widget build(BuildContext context) {
    final isFa = strings.isFa;
    return SanctuaryHeroCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          EyebrowPill(text: strings.exploreEyebrow),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Text(
                  strings.exploreTitle,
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
            strings.exploreDesc,
            style: const TextStyle(
              fontSize: 13,
              color: BarginColors.textSecondary,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

class _CatalogToolbar extends StatelessWidget {
  final String countLabel;
  final String sortBy;
  final bool isGrid;
  final BarginStrings strings;
  final ValueChanged<String> onSortChanged;
  final ValueChanged<bool> onViewChanged;

  const _CatalogToolbar({
    required this.countLabel,
    required this.sortBy,
    required this.isGrid,
    required this.strings,
    required this.onSortChanged,
    required this.onViewChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            countLabel,
            style: const TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
              color: BarginColors.textSecondary,
            ),
          ),
        ),
        BarginDropdown<String>(
          value: sortBy,
          isFa: strings.isFa,
          items: [
            DropdownMenuItem(value: 'popular', child: Text(strings.sortPopular)),
            DropdownMenuItem(value: 'rating', child: Text(strings.sortRating)),
            DropdownMenuItem(value: 'title', child: Text(strings.sortTitle)),
          ],
          onChanged: onSortChanged,
        ),
        const SizedBox(width: 8),
        _ViewToggleButtons(isGrid: isGrid, onChanged: onViewChanged),
      ],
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
          _toggleItem(Icons.view_list_rounded, !isGrid, () => onChanged(false)),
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

class _FallCollectionBanner extends StatelessWidget {
  final BarginStrings strings;
  final VoidCallback onExploreCollection;

  const _FallCollectionBanner({
    required this.strings,
    required this.onExploreCollection,
  });

  @override
  Widget build(BuildContext context) {
    final isFa = strings.isFa;
    return DarkSanctuaryCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          EyebrowPill(text: strings.fallEyebrow, darkVariant: true),
          const SizedBox(height: 12),
          Text(
            strings.fallTitle,
            style: BarginTheme.editorialStyle(
              isFa,
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            strings.fallDesc,
            style: const TextStyle(
              fontSize: 13,
              color: BarginColors.textInverseMuted,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 14),
          ElevatedButton.icon(
            onPressed: onExploreCollection,
            icon: const Icon(Icons.arrow_forward_rounded, size: 16),
            label: Text(strings.exploreCollection),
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
    );
  }
}
