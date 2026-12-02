import 'package:flutter/material.dart';
import '../../core/l10n/bargin_strings.dart';
import '../../core/theme/bargin_theme.dart';
import '../../data/models/book_item.dart';
import '../../data/sample/bargin_sample_data.dart';
import '../../shared/widgets/bargin_dropdown.dart';
import '../../shared/widgets/empty_state_card.dart';
import '../../shared/widgets/eyebrow_pill.dart';
import '../../shared/widgets/filter_chip_strip.dart';
import '../../shared/widgets/sanctuary_cards.dart';
import 'widgets/favorite_book_card.dart';
import 'widgets/quote_banner_card.dart';

/// Personal curated favorites shelf with category filters, sorting,
/// BibTeX export, and quote showcase.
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

  static const List<FilterChipOption> _categories = [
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
          _FavoritesHero(strings: s, allSavedCount: allSavedCount),
          const SizedBox(height: 14),
          FilterChipStrip(
            options: _categories,
            selectedKey: _selectedCategory,
            isFa: isFa,
            onSelected: (key) => setState(() => _selectedCategory = key),
          ),
          const SizedBox(height: 14),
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
              BarginDropdown<String>(
                value: _sortBy,
                isFa: isFa,
                items: [
                  DropdownMenuItem(value: 'recent', child: Text(s.sortPopular)),
                  DropdownMenuItem(value: 'rating', child: Text(s.sortRating)),
                  DropdownMenuItem(value: 'title', child: Text(s.sortTitle)),
                ],
                onChanged: (v) => setState(() => _sortBy = v),
              ),
            ],
          ),
          const SizedBox(height: 14),
          if (visible.isEmpty)
            EmptyStateCard(
              icon: Icons.bookmark_border_rounded,
              title: s.emptyShelfTitle,
              description: s.emptyShelfDesc,
              actionLabel: s.exploreLibrary,
              onAction: widget.onExploreBooks,
              isFa: isFa,
            )
          else
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: visible.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final book = visible[index];
                return FavoriteBookCard(
                  book: book,
                  strings: s,
                  onTap: () => widget.onOpenBookDetail(book),
                  onDownload: () => widget.onDownloadBook(book),
                  onRemoveFavorite: () => widget.onToggleFavorite(book),
                );
              },
            ),
          const SizedBox(height: 24),
          QuoteBannerCard(strings: s),
        ],
      ),
    );
  }
}

class _FavoritesHero extends StatelessWidget {
  final BarginStrings strings;
  final int allSavedCount;

  const _FavoritesHero({
    required this.strings,
    required this.allSavedCount,
  });

  @override
  Widget build(BuildContext context) {
    final isFa = strings.isFa;
    return SanctuaryHeroCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          EyebrowPill(text: strings.favoritesEyebrow),
          const SizedBox(height: 12),
          Text(
            strings.favoritesTitle,
            style: BarginTheme.editorialStyle(
              isFa,
              fontSize: 23,
              fontWeight: FontWeight.w800,
              color: BarginColors.primary,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            strings.favoritesDesc(allSavedCount),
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
              _HeroActionButton(
                icon: Icons.share_outlined,
                label: strings.shareShelf,
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        strings.pick(
                          'Shelf link copied to clipboard',
                          'پیوند قفسه کپی شد',
                        ),
                      ),
                    ),
                  );
                },
              ),
              _HeroActionButton(
                icon: Icons.file_download_outlined,
                label: strings.exportCitations,
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        strings.pick(
                          'Exported BibTeX citations for $allSavedCount works',
                          'خروجی ارجاعات برای $allSavedCount اثر آماده شد',
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _HeroActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onPressed;

  const _HeroActionButton({
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: 15),
      label: Text(label),
      style: OutlinedButton.styleFrom(
        foregroundColor: BarginColors.primary,
        backgroundColor: Colors.white,
        side: const BorderSide(color: BarginColors.borderColor),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }
}
