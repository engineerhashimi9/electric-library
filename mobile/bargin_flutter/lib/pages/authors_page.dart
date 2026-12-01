import 'package:flutter/material.dart';
import '../l10n/bargin_strings.dart';
import '../models/library_models.dart';
import '../theme/bargin_theme.dart';
import '../widgets/eyebrow_pill.dart';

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

  static const List<({String key, String en, String fa})> _categories = [
    (key: 'All Authors', en: 'All Authors', fa: 'همه نویسندگان'),
    (key: 'Modernist', en: 'Modernist', fa: 'مدرنیسم'),
    (key: 'Magical Realism', en: 'Magical Realism', fa: 'رئالیسم جادویی'),
    (key: 'Philosophy', en: 'Philosophy', fa: 'فلسفه'),
    (key: 'Contemporary', en: 'Contemporary', fa: 'معاصر'),
    (key: 'Poetry & Drama', en: 'Poetry & Drama', fa: 'شعر و نمایشنامه'),
  ];

  static const List<({String key, String en, String fa})> _regions = [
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
    final q = _searchController.text.trim().toLowerCase();

    final list = BarginSampleData.allAuthors.where((a) {
      if (_selectedCategory != 'All Authors' &&
          !a.categories.contains(_selectedCategory)) {
        return false;
      }
      if (_selectedRegion != 'All Regions' && a.region != _selectedRegion) {
        return false;
      }
      if (q.isEmpty) return true;
      final hay = [
        a.name.en,
        a.name.fa,
        a.role.en,
        a.role.fa,
        a.country.en,
        a.country.fa,
      ].join(' ').toLowerCase();
      return hay.contains(q);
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

  @override
  Widget build(BuildContext context) {
    final s = widget.strings;
    final isFa = s.isFa;
    final authors = _filteredAuthors;
    final featured = BarginSampleData.allAuthors.firstWhere(
      (a) => a.id == 'jalal-ad-din-rumi',
      orElse: () => BarginSampleData.allAuthors.first,
    );
    final featuredFollowed = widget.followedAuthorIds.contains(featured.id);

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Authors Hero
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
                EyebrowPill(text: s.authorsEyebrow),
                const SizedBox(height: 12),
                Text(
                  s.curatorsTitle,
                  style: BarginTheme.editorialStyle(
                    isFa,
                    fontSize: 23,
                    fontWeight: FontWeight.w800,
                    color: BarginColors.primary,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  s.curatorsSubtitle,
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
                    _PillStat(
                      text: s.authorsCataloged(BarginSampleData.allAuthors.length),
                    ),
                    _PillStat(
                      text: s.followingCount(widget.followedAuthorIds.length),
                      highlight: true,
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Search Bar
          TextField(
            controller: _searchController,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              hintText: s.authorsSearchHint,
              hintStyle: const TextStyle(
                fontSize: 13,
                color: BarginColors.textMuted,
              ),
              prefixIcon: const Icon(
                Icons.search_rounded,
                color: BarginColors.primary,
              ),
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
            ),
          ),
          const SizedBox(height: 12),

          // Category Chips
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
          const SizedBox(height: 12),

          // Region + Sort Row
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: BarginColors.borderColor),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: _selectedRegion,
                      isExpanded: true,
                      isDense: true,
                      style: TextStyle(
                        fontFamily: BarginTheme.uiFont(isFa),
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: BarginColors.textPrimary,
                      ),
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
                      onChanged: (v) {
                        if (v != null) setState(() => _selectedRegion = v);
                      },
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: BarginColors.borderColor),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: _sortBy,
                      isExpanded: true,
                      isDense: true,
                      style: TextStyle(
                        fontFamily: BarginTheme.uiFont(isFa),
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: BarginColors.textPrimary,
                      ),
                      items: [
                        DropdownMenuItem(
                          value: 'works',
                          child: Text(s.sortMostWorks),
                        ),
                        DropdownMenuItem(
                          value: 'name',
                          child: Text(s.sortNameAz),
                        ),
                        DropdownMenuItem(
                          value: 'born',
                          child: Text(s.sortBirthYear),
                        ),
                      ],
                      onChanged: (v) {
                        if (v != null) setState(() => _sortBy = v);
                      },
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Authors Cards
          if (authors.isEmpty)
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: BarginColors.borderColor),
              ),
              child: Column(
                children: [
                  Text(
                    s.emptyCatalogTitle,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: BarginColors.primary,
                    ),
                  ),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        _searchController.clear();
                        _selectedCategory = 'All Authors';
                        _selectedRegion = 'All Regions';
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: BarginColors.primary,
                      foregroundColor: Colors.white,
                    ),
                    child: Text(s.resetFilters),
                  ),
                ],
              ),
            )
          else
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: authors.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final author = authors[index];
                final isFollowing =
                    widget.followedAuthorIds.contains(author.id);
                return Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: BarginColors.borderColor),
                    boxShadow: BarginTheme.softShadow,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          _AuthorAvatar(author: author, size: 58, isFa: isFa),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  author.name.get(isFa),
                                  style: BarginTheme.editorialStyle(
                                    isFa,
                                    fontSize: 16.5,
                                    fontWeight: FontWeight.w800,
                                    color: BarginColors.primary,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  author.role.get(isFa),
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: BarginColors.primaryLight,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  '${author.country.get(isFa)} • ${author.lifeSpan(isFa)}',
                                  style: const TextStyle(
                                    fontSize: 11,
                                    color: BarginColors.textMuted,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          _FollowPillButton(
                            following: isFollowing,
                            label: isFollowing ? s.followingBtn : s.followBtn,
                            onTap: () => widget.onToggleFollow(author),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        author.description.get(isFa),
                        style: const TextStyle(
                          fontSize: 12.5,
                          color: BarginColors.textSecondary,
                          height: 1.48,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.only(top: 9),
                        decoration: const BoxDecoration(
                          border: Border(
                            top: BorderSide(color: BarginColors.borderLight),
                          ),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                '${author.works} ${s.worksWord} • ${_formatCount(author.followers + (isFollowing ? 1 : 0))} ${s.followersWord}',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w600,
                                  color: BarginColors.textMuted,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              '${s.exploreCanon} →',
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w800,
                                color: BarginColors.primary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),

          const SizedBox(height: 24),

          // Featured Author Dark Spotlight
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
                EyebrowPill(text: s.featuredAuthorEyebrow, darkVariant: true),
                const SizedBox(height: 14),
                Row(
                  children: [
                    _AuthorAvatar(
                      author: featured,
                      size: 64,
                      isFa: isFa,
                      onDark: true,
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            featured.name.get(isFa),
                            style: BarginTheme.editorialStyle(
                              isFa,
                              fontSize: 19,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            '${featured.role.get(isFa)} • ${featured.lifeSpan(isFa)}',
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: BarginColors.mintGlow,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  featured.description.get(isFa),
                  style: const TextStyle(
                    fontSize: 13,
                    color: BarginColors.textInverseMuted,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 14),
                _FollowPillButton(
                  following: featuredFollowed,
                  label: featuredFollowed ? s.followingBtn : s.followBtn,
                  onDark: true,
                  onTap: () => widget.onToggleFollow(featured),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _formatCount(int n) {
    if (n >= 1000) {
      return '${(n / 1000).toStringAsFixed(1)}k';
    }
    return '$n';
  }
}

class _AuthorAvatar extends StatelessWidget {
  final CuratorAuthor author;
  final double size;
  final bool isFa;
  final bool onDark;

  const _AuthorAvatar({
    required this.author,
    required this.size,
    required this.isFa,
    this.onDark = false,
  });

  @override
  Widget build(BuildContext context) {
    final name = author.name.get(isFa);
    final initial = name.isNotEmpty ? name.characters.first : 'A';
    return Container(
      width: size,
      height: size,
      padding: const EdgeInsets.all(2.5),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: onDark
              ? BarginColors.mintGlow
              : BarginColors.primaryLight.withValues(alpha: 0.45),
          width: 1.6,
        ),
      ),
      child: ClipOval(
        child: author.assetImage != null
            ? Image.asset(
                author.assetImage!,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => _monogram(initial),
              )
            : _monogram(initial),
      ),
    );
  }

  Widget _monogram(String initial) {
    return Container(
      color: author.avatarTint,
      alignment: Alignment.center,
      child: Text(
        initial,
        style: BarginTheme.editorialStyle(
          isFa,
          fontSize: size * 0.38,
          fontWeight: FontWeight.w800,
          color: Colors.white,
        ),
      ),
    );
  }
}

class _FollowPillButton extends StatelessWidget {
  final bool following;
  final String label;
  final VoidCallback onTap;
  final bool onDark;

  const _FollowPillButton({
    required this.following,
    required this.label,
    required this.onTap,
    this.onDark = false,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: following
          ? (onDark ? BarginColors.mintGlow : BarginColors.bgSecondary)
          : (onDark ? BarginColors.primaryLight : BarginColors.primary),
      borderRadius: BorderRadius.circular(999),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(999),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 7),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(999),
            border: following
                ? Border.all(color: BarginColors.borderColor)
                : null,
          ),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
              color: following ? BarginColors.primary : Colors.white,
            ),
          ),
        ),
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
