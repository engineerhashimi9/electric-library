import 'package:flutter/material.dart';
import '../l10n/bargin_strings.dart';
import '../models/library_models.dart';
import '../theme/bargin_theme.dart';
import '../widgets/book_cover_art.dart';
import '../widgets/eyebrow_pill.dart';

class FavoritesPage extends StatefulWidget {
  final BarginStrings strings;
  final Set<String> favoriteIds;
  final ValueChanged<BookItem> onOpenBookDetail;
  final ValueChanged<BookItem> onToggleFavorite;
  final ValueChanged<BookItem> onDownloadBook;
  final VoidCallback onExploreBooks;

  const FavoritesPage({
    super.key,
    required this.strings,
    required this.favoriteIds,
    required this.onOpenBookDetail,
    required this.onToggleFavorite,
    required this.onDownloadBook,
    required this.onExploreBooks,
  });

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  String _selectedCategory = 'All Favorites';
  String _sortBy = 'recent'; // 'recent' | 'rating' | 'title'

  static const List<({String key, String en, String fa})> _categories = [
    (key: 'All Favorites', en: 'All Favorites', fa: 'همه علاقه‌مندی‌ها'),
    (key: 'Dark Academia', en: 'Dark Academia', fa: 'آکادمی تاریک'),
    (key: 'Contemporary Fiction', en: 'Contemporary', fa: 'ادبیات معاصر'),
    (key: 'Philosophy & Stoicism', en: 'Philosophy', fa: 'فلسفه و رواقی‌گری'),
    (key: 'Rare First Editions', en: 'First Editions', fa: 'نسخه‌های نایاب'),
  ];

  List<BookItem> get _savedBooks {
    final isFa = widget.strings.isFa;
    final items = BarginSampleData.allCatalogBooks.where((book) {
      if (!widget.favoriteIds.contains(book.id)) return false;
      if (_selectedCategory == 'All Favorites') return true;
      return book.favoriteCategory == _selectedCategory;
    }).toList();

    if (_sortBy == 'rating') {
      items.sort((a, b) => b.numericRating.compareTo(a.numericRating));
    } else if (_sortBy == 'title') {
      items.sort((a, b) => a.title.get(isFa).compareTo(b.title.get(isFa)));
    }
    return items;
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.strings;
    final isFa = s.isFa;
    final allSavedCount = BarginSampleData.allCatalogBooks
        .where((b) => widget.favoriteIds.contains(b.id))
        .length;
    final visible = _savedBooks;

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Favorites Hero Banner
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
                EyebrowPill(text: s.favoritesEyebrow),
                const SizedBox(height: 12),
                Text(
                  s.favoritesTitle,
                  style: BarginTheme.editorialStyle(
                    isFa,
                    fontSize: 23,
                    fontWeight: FontWeight.w800,
                    color: BarginColors.primary,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  s.favoritesDesc(allSavedCount),
                  style: const TextStyle(
                    fontSize: 13,
                    color: BarginColors.textSecondary,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    OutlinedButton.icon(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              s.pick(
                                'Shelf link copied to clipboard',
                                'پیوند قفسه کپی شد',
                              ),
                            ),
                          ),
                        );
                      },
                      icon: const Icon(Icons.share_outlined, size: 15),
                      label: Text(s.shareShelf),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: BarginColors.primary,
                        backgroundColor: Colors.white,
                        side: const BorderSide(color: BarginColors.borderColor),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                    OutlinedButton.icon(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              s.pick(
                                'Exported BibTeX citations for $allSavedCount works',
                                'خروجی ارجاعات برای $allSavedCount اثر آماده شد',
                              ),
                            ),
                          ),
                        );
                      },
                      icon: const Icon(Icons.file_download_outlined, size: 15),
                      label: Text(s.exportCitations),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: BarginColors.primary,
                        backgroundColor: Colors.white,
                        side: const BorderSide(color: BarginColors.borderColor),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Category Filter Tabs
          SizedBox(
            height: 36,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _categories.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final c = _categories[index];
                final active = _selectedCategory == c.key;
                return ChoiceChip(
                  label: Text(isFa ? c.fa : c.en),
                  selected: active,
                  showCheckmark: false,
                  onSelected: (_) => setState(() => _selectedCategory = c.key),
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

          // Sort Toolbar
          Row(
            children: [
              Expanded(
                child: Text(
                  s.showingTitles(visible.length),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: BarginColors.textSecondary,
                  ),
                ),
              ),
              const SizedBox(width: 8),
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
                    style: TextStyle(
                      fontFamily: BarginTheme.uiFont(isFa),
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: BarginColors.textPrimary,
                    ),
                    items: [
                      DropdownMenuItem(value: 'recent', child: Text(s.sortPopular)),
                      DropdownMenuItem(value: 'rating', child: Text(s.sortRating)),
                      DropdownMenuItem(value: 'title', child: Text(s.sortTitle)),
                    ],
                    onChanged: (v) {
                      if (v != null) setState(() => _sortBy = v);
                    },
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          if (visible.isEmpty)
            Container(
              padding: const EdgeInsets.all(26),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: BarginColors.borderColor),
              ),
              child: Column(
                children: [
                  const Icon(
                    Icons.bookmark_border_rounded,
                    size: 42,
                    color: BarginColors.primaryLight,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    s.emptyShelfTitle,
                    style: BarginTheme.editorialStyle(
                      isFa,
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: BarginColors.primary,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    s.emptyShelfDesc,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: BarginColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 14),
                  ElevatedButton(
                    onPressed: widget.onExploreBooks,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: BarginColors.primary,
                      foregroundColor: Colors.white,
                    ),
                    child: Text(s.exploreLibrary),
                  ),
                ],
              ),
            )
          else
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: visible.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final book = visible[index];
                return InkWell(
                  onTap: () => widget.onOpenBookDetail(book),
                  borderRadius: BorderRadius.circular(18),
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: BarginColors.borderColor),
                      boxShadow: BarginTheme.softShadow,
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 72,
                          height: 104,
                          child: BookCoverArt(
                            book: book,
                            isFa: isFa,
                            borderRadius: 10,
                            compactFallback: true,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 2.5,
                                    ),
                                    decoration: BoxDecoration(
                                      color: BarginColors.bgSecondary,
                                      borderRadius: BorderRadius.circular(999),
                                    ),
                                    child: Text(
                                      book.tag.get(isFa),
                                      style: const TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.w800,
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
                                maxLines: 2,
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
                                book.author.get(isFa),
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: BarginColors.textSecondary,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                '“${book.quote.get(isFa)}”',
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 11.5,
                                  fontStyle: FontStyle.italic,
                                  color: BarginColors.textMuted,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  ElevatedButton.icon(
                                    onPressed: () =>
                                        widget.onDownloadBook(book),
                                    icon: const Icon(
                                      Icons.download_rounded,
                                      size: 14,
                                    ),
                                    label: Text(s.downloadBtn),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: BarginColors.primary,
                                      foregroundColor: Colors.white,
                                      elevation: 0,
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 6,
                                      ),
                                      minimumSize: Size.zero,
                                      textStyle: const TextStyle(
                                        fontSize: 11.5,
                                        fontWeight: FontWeight.w700,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                    ),
                                  ),
                                  const Spacer(),
                                  IconButton(
                                    onPressed: () =>
                                        widget.onToggleFavorite(book),
                                    icon: const Icon(
                                      Icons.favorite_rounded,
                                      color: BarginColors.primaryLight,
                                      size: 20,
                                    ),
                                    tooltip: s.inFavorites,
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
              },
            ),

          const SizedBox(height: 24),

          // QuoteBanner (matching Favorites/QuoteBanner.jsx)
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
                EyebrowPill(text: s.quoteEyebrow, darkVariant: true),
                const SizedBox(height: 14),
                Text(
                  s.quoteText,
                  style: BarginTheme.editorialStyle(
                    isFa,
                    fontSize: 18.5,
                    fontWeight: FontWeight.w700,
                    fontStyle: FontStyle.italic,
                    color: Colors.white,
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  '— ${s.quoteAuthor} • ${s.quoteSource}',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: BarginColors.mintGlow,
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
