import 'package:flutter/material.dart';
import '../../core/l10n/bargin_strings.dart';
import '../../core/theme/bargin_theme.dart';
import '../../data/models/curator_author.dart';
import '../../data/sample/bargin_sample_data.dart';
import '../../shared/widgets/bargin_dropdown.dart';
import '../../shared/widgets/bargin_search_field.dart';
import '../../shared/widgets/empty_state_card.dart';
import '../../shared/widgets/eyebrow_pill.dart';
import '../../shared/widgets/filter_chip_strip.dart';
import '../../shared/widgets/sanctuary_cards.dart';
import 'widgets/author_card.dart';
import 'widgets/featured_author_card.dart';

/// Authors & curators directory screen with search, category chips,
/// regional filter, sorting, and featured curator spotlight.
class AuthorsDirectoryPage extends StatefulWidget {
  final BarginStrings strings;
  final Set<String> followedAuthorIds;
  final ValueChanged<CuratorAuthor> onToggleFollow;

  const AuthorsDirectoryPage({
    super.key,
    required this.strings,
    required this.followedAuthorIds,
    required this.onToggleFollow,
  });

  @override
  State<AuthorsDirectoryPage> createState() => _AuthorsDirectoryPageState();
}

class _AuthorsDirectoryPageState extends State<AuthorsDirectoryPage> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedCategory = 'All Authors';
  String _selectedRegion = 'All Regions';
  String _sortBy = 'works'; // 'works' | 'name' | 'born'

  static const List<FilterChipOption> _categories = [
    (key: 'All Authors', en: 'All Authors', fa: 'همه نویسندگان'),
    (key: 'Modernist', en: 'Modernist', fa: 'مدرنیسم'),
    (key: 'Magical Realism', en: 'Magical Realism', fa: 'رئالیسم جادویی'),
    (key: 'Philosophy', en: 'Philosophy', fa: 'فلسفه'),
    (key: 'Contemporary', en: 'Contemporary', fa: 'معاصر'),
    (key: 'Poetry & Drama', en: 'Poetry & Drama', fa: 'شعر و نمایشنامه'),
  ];

  static const List<FilterChipOption> _regions = [
    (key: 'All Regions', en: 'All Regions', fa: 'همه مناطق'),
    (key: 'Europe', en: 'Europe', fa: 'اروپا'),
    (key: 'Latin America', en: 'Latin America', fa: 'آمریکای لاتین'),
    (key: 'Persian & Afghan', en: 'Persian & Afghan', fa: 'پارسی و افغانستان'),
    (key: 'Asia', en: 'Asia', fa: 'آسیا'),
    (key: 'North America', en: 'North America', fa: 'آمریکای شمالی'),
    (key: 'Classical World', en: 'Classical World', fa: 'جهان باستان'),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<CuratorAuthor> get _filteredAuthors {
    final isFa = widget.strings.isFa;
    final query = _searchController.text.trim().toLowerCase();

    final list = BarginSampleData.allAuthors.where((a) {
      if (_selectedCategory != 'All Authors' &&
          !a.categories.contains(_selectedCategory)) {
        return false;
      }
      if (_selectedRegion != 'All Regions' && a.region != _selectedRegion) {
        return false;
      }
      if (query.isEmpty) return true;
      final haystack = [
        a.name.en,
        a.name.fa,
        a.role.en,
        a.role.fa,
        a.country.en,
        a.country.fa,
      ].join(' ').toLowerCase();
      return haystack.contains(query);
    }).toList();

    if (_sortBy == 'works') {
      list.sort((a, b) => b.works.compareTo(a.works));
    } else if (_sortBy == 'name') {
      list.sort((a, b) => a.name.get(isFa).compareTo(b.name.get(isFa)));
    } else if (_sortBy == 'born') {
      list.sort((a, b) => a.born.compareTo(b.born));
    }
    return list;
  }

  void _resetFilters() {
    setState(() {
      _searchController.clear();
      _selectedCategory = 'All Authors';
      _selectedRegion = 'All Regions';
    });
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.strings;
    final isFa = s.isFa;
    final authors = _filteredAuthors;
    final featured = BarginSampleData.allAuthors.firstWhere(
      (a) => a.id == 'jalal-ad-din-rumi',
      orElse: () => BarginSampleData.allAuthors.first,
    );

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _AuthorsHero(
            strings: s,
            totalCataloged: BarginSampleData.allAuthors.length,
            followedCount: widget.followedAuthorIds.length,
          ),
          const SizedBox(height: 14),
          BarginSearchField(
            controller: _searchController,
            hintText: s.authorsSearchHint,
            onChanged: (_) => setState(() {}),
            onClear: () => setState(() => _searchController.clear()),
          ),
          const SizedBox(height: 12),
          FilterChipStrip(
            options: _categories,
            selectedKey: _selectedCategory,
            isFa: isFa,
            onSelected: (key) => setState(() => _selectedCategory = key),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: BarginDropdown<String>(
                  value: _selectedRegion,
                  isFa: isFa,
                  isExpanded: true,
                  items: _regions
                      .map(
                        (r) => DropdownMenuItem(
                          value: r.key,
                          child: Text(
                            isFa ? r.fa : r.en,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      )
                      .toList(),
                  onChanged: (v) => setState(() => _selectedRegion = v),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: BarginDropdown<String>(
                  value: _sortBy,
                  isFa: isFa,
                  isExpanded: true,
                  items: [
                    DropdownMenuItem(value: 'works', child: Text(s.sortMostWorks)),
                    DropdownMenuItem(value: 'name', child: Text(s.sortNameAz)),
                    DropdownMenuItem(value: 'born', child: Text(s.sortBirthYear)),
                  ],
                  onChanged: (v) => setState(() => _sortBy = v),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (authors.isEmpty)
            EmptyStateCard(
              icon: Icons.person_search_outlined,
              title: s.emptyCatalogTitle,
              description: s.emptyCatalogDesc,
              actionLabel: s.resetFilters,
              onAction: _resetFilters,
              isFa: isFa,
            )
          else
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: authors.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final author = authors[index];
                return AuthorCard(
                  author: author,
                  strings: s,
                  isFollowing: widget.followedAuthorIds.contains(author.id),
                  onToggleFollow: () => widget.onToggleFollow(author),
                );
              },
            ),
          const SizedBox(height: 24),
          FeaturedAuthorCard(
            author: featured,
            strings: s,
            isFollowing: widget.followedAuthorIds.contains(featured.id),
            onToggleFollow: () => widget.onToggleFollow(featured),
          ),
        ],
      ),
    );
  }
}

class _AuthorsHero extends StatelessWidget {
  final BarginStrings strings;
  final int totalCataloged;
  final int followedCount;

  const _AuthorsHero({
    required this.strings,
    required this.totalCataloged,
    required this.followedCount,
  });

  @override
  Widget build(BuildContext context) {
    final isFa = strings.isFa;
    return SanctuaryHeroCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          EyebrowPill(text: strings.authorsEyebrow),
          const SizedBox(height: 12),
          Text(
            strings.curatorsTitle,
            style: BarginTheme.editorialStyle(
              isFa,
              fontSize: 23,
              fontWeight: FontWeight.w800,
              color: BarginColors.primary,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            strings.curatorsSubtitle,
            style: const TextStyle(
              fontSize: 13,
              color: BarginColors.textSecondary,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _PillStat(text: strings.authorsCataloged(totalCataloged)),
              _PillStat(
                text: strings.followingCount(followedCount),
                highlight: true,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PillStat extends StatelessWidget {
  final String text;
  final bool highlight;

  const _PillStat({required this.text, this.highlight = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
      decoration: BoxDecoration(
        color: highlight ? BarginColors.primary : Colors.white,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: highlight ? BarginColors.primary : BarginColors.borderColor,
        ),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 11.5,
          fontWeight: FontWeight.w700,
          color: highlight ? Colors.white : BarginColors.primary,
        ),
      ),
    );
  }
}
