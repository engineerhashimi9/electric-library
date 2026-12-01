import 'package:flutter/material.dart';
import 'l10n/bargin_strings.dart';
import 'models/library_models.dart';
import 'pages/auth_pages.dart';
import 'pages/authors_page.dart';
import 'pages/book_detail_page.dart';
import 'pages/explore_page.dart';
import 'pages/favorites_page.dart';
import 'pages/home_page.dart';
import 'theme/bargin_theme.dart';
import 'widgets/bargin_bottom_nav.dart';
import 'widgets/home/bargin_app_bar.dart';
import 'widgets/home/home_sheets.dart';

void main() {
  runApp(const BarginApp());
}

class BarginApp extends StatefulWidget {
  const BarginApp({super.key});

  @override
  State<BarginApp> createState() => _BarginAppState();
}

class _BarginAppState extends State<BarginApp> {
  bool _isFa = false;
  int _tabIndex = 0;
  String? _signedInName;
  String _exploreGenre = 'All Genres';

  // Archived shelf base + 5 active catalog items = 16 initially (matches PDF badge).
  static const int _archivedShelfCount = 11;
  final Set<String> _favoriteIds = {
    'meditations',
    'secret-history',
    'normal-people',
    'invisible-cities',
    'the-bell-jar',
  };

  final Set<String> _followedAuthorIds = {
    'virginia-woolf',
    'jalal-ad-din-rumi',
    'gabriel-garcia-marquez',
  };

  void _toggleLanguage() {
    setState(() => _isFa = !_isFa);
  }

  void _toggleFavorite(BookItem book, ScaffoldMessengerState messenger) {
    final strings = BarginStrings(isFa: _isFa);
    final added = !_favoriteIds.contains(book.id);
    setState(() {
      if (added) {
        _favoriteIds.add(book.id);
      } else {
        _favoriteIds.remove(book.id);
      }
    });
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          added ? strings.bookmarkAdded : strings.bookmarkRemoved,
        ),
        action: !added
            ? SnackBarAction(
                label: strings.undo,
                textColor: BarginColors.mintGlow,
                onPressed: () {
                  setState(() => _favoriteIds.add(book.id));
                },
              )
            : null,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _toggleFollowAuthor(CuratorAuthor author, ScaffoldMessengerState messenger) {
    final strings = BarginStrings(isFa: _isFa);
    final nowFollowing = !_followedAuthorIds.contains(author.id);
    setState(() {
      if (nowFollowing) {
        _followedAuthorIds.add(author.id);
      } else {
        _followedAuthorIds.remove(author.id);
      }
    });
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          nowFollowing
              ? strings.pick(
                  'Following ${author.name.en}',
                  '${author.name.fa} دنبال شد',
                )
              : strings.pick(
                  'Unfollowed ${author.name.en}',
                  'لغو دنبال کردن ${author.name.fa}',
                ),
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final strings = BarginStrings(isFa: _isFa);

    return MaterialApp(
      title: strings.brand,
      debugShowCheckedModeBanner: false,
      theme: BarginTheme.light(isRtl: _isFa),
      builder: (context, child) {
        return Directionality(
          textDirection: _isFa ? TextDirection.rtl : TextDirection.ltr,
          child: child ?? const SizedBox.shrink(),
        );
      },
      home: _BarginShell(
        strings: strings,
        tabIndex: _tabIndex,
        exploreGenre: _exploreGenre,
        signedInName: _signedInName,
        favoriteIds: _favoriteIds,
        followedAuthorIds: _followedAuthorIds,
        favoritesBadgeCount: _archivedShelfCount + _favoriteIds.length,
        onChangeTab: (idx) => setState(() => _tabIndex = idx),
        onSelectDiscipline: (genre) {
          setState(() {
            _exploreGenre = genre;
            _tabIndex = 1;
          });
        },
        onToggleLanguage: _toggleLanguage,
        onSignedInChanged: (val) => setState(() => _signedInName = val),
        onToggleFavorite: _toggleFavorite,
        onToggleFollowAuthor: _toggleFollowAuthor,
      ),
    );
  }
}

class _BarginShell extends StatelessWidget {
  final BarginStrings strings;
  final int tabIndex;
  final String exploreGenre;
  final String? signedInName;
  final Set<String> favoriteIds;
  final Set<String> followedAuthorIds;
  final int favoritesBadgeCount;
  final ValueChanged<int> onChangeTab;
  final ValueChanged<String> onSelectDiscipline;
  final VoidCallback onToggleLanguage;
  final ValueChanged<String?> onSignedInChanged;
  final void Function(BookItem book, ScaffoldMessengerState messenger)
      onToggleFavorite;
  final void Function(CuratorAuthor author, ScaffoldMessengerState messenger)
      onToggleFollowAuthor;

  const _BarginShell({
    required this.strings,
    required this.tabIndex,
    required this.exploreGenre,
    required this.signedInName,
    required this.favoriteIds,
    required this.followedAuthorIds,
    required this.favoritesBadgeCount,
    required this.onChangeTab,
    required this.onSelectDiscipline,
    required this.onToggleLanguage,
    required this.onSignedInChanged,
    required this.onToggleFavorite,
    required this.onToggleFollowAuthor,
  });

  void _openBookDetail(BuildContext context, BookItem book) {
    final messenger = ScaffoldMessenger.of(context);
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => BookDetailPage(
          book: book,
          strings: strings,
          isFavorite: (id) => favoriteIds.contains(id),
          onToggleFavorite: (b) => onToggleFavorite(b, messenger),
          onDownloadBook: (b) => _handleDownload(context, b),
        ),
      ),
    );
  }

  void _handleDownload(BuildContext context, BookItem book) {
    final isFa = strings.isFa;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            isFa
                ? 'دانلود «${book.title.get(true)}» آغاز شد'
                : 'Downloading "${book.title.get(false)}" to offline shelf',
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final messenger = ScaffoldMessenger.of(context);

    return Scaffold(
      backgroundColor: BarginColors.bgPrimary,
      body: Column(
        children: [
          BarginAppBar(
            strings: strings,
            favoritesCount: favoritesBadgeCount,
            signedInName: signedInName,
            onToggleLanguage: onToggleLanguage,
            onOpenSearch: () {
              showQuickSearchSheet(
                context,
                strings: strings,
                allBooks: BarginSampleData.allCatalogBooks,
                onSelectBook: (book) => _openBookDetail(context, book),
              );
            },
            onOpenFavorites: () => onChangeTab(2),
            onTapSignIn: () {
              if (signedInName != null) {
                onSignedInChanged(null);
                messenger.showSnackBar(
                  SnackBar(
                    content: Text(
                      strings.pick(
                        'Signed out of sanctuary',
                        'از حساب خارج شدید',
                      ),
                    ),
                  ),
                );
              } else {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => SignInPage(
                      strings: strings,
                      onToggleLanguage: onToggleLanguage,
                      onSignInSuccess: (name) {
                        onSignedInChanged(name);
                        messenger.showSnackBar(
                          SnackBar(
                            content: Text(
                              strings.pick(
                                'Welcome back, $name!',
                                'خوش آمدید $name!',
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                );
              }
            },
          ),
          Expanded(
            child: IndexedStack(
              index: tabIndex,
              children: [
                BarginHomePage(
                  strings: strings,
                  favoriteIds: favoriteIds,
                  onNavigateExplore: () => onChangeTab(1),
                  onNavigateFavorites: () => onChangeTab(2),
                  onNavigateAuthors: () => onChangeTab(3),
                  onOpenBookDetail: (book) => _openBookDetail(context, book),
                  onDownloadBook: (book) => _handleDownload(context, book),
                  onToggleFavorite: (book) =>
                      onToggleFavorite(book, messenger),
                  onSelectDiscipline: (discipline) =>
                      onSelectDiscipline(discipline.filterGenre),
                  onSelectAuthor: (_) => onChangeTab(3),
                ),
                ExploreLibraryPage(
                  strings: strings,
                  favoriteIds: favoriteIds,
                  initialGenre: exploreGenre,
                  onOpenBookDetail: (book) => _openBookDetail(context, book),
                  onToggleFavorite: (book) =>
                      onToggleFavorite(book, messenger),
                  onDownloadBook: (book) => _handleDownload(context, book),
                ),
                FavoritesPage(
                  strings: strings,
                  favoriteIds: favoriteIds,
                  onOpenBookDetail: (book) => _openBookDetail(context, book),
                  onToggleFavorite: (book) =>
                      onToggleFavorite(book, messenger),
                  onDownloadBook: (book) => _handleDownload(context, book),
                  onExploreBooks: () => onChangeTab(1),
                ),
                AuthorsDirectoryPage(
                  strings: strings,
                  followedAuthorIds: followedAuthorIds,
                  onToggleFollow: (author) =>
                      onToggleFollowAuthor(author, messenger),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: BarginBottomNav(
        currentIndex: tabIndex,
        strings: strings,
        onTap: onChangeTab,
      ),
    );
  }
}
