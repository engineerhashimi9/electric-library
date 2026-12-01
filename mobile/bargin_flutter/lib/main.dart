import 'package:flutter/material.dart';
import 'l10n/bargin_strings.dart';
import 'models/library_models.dart';
import 'pages/home_page.dart';
import 'theme/bargin_theme.dart';
import 'widgets/bargin_bottom_nav.dart';
import 'widgets/home/home_sheets.dart';
import 'widgets/home/bargin_app_bar.dart';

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
  bool _isSignedIn = false;

  // Base shelf count + currently toggled featured items = 16 initially (matches PDF badge).
  static const int _archivedShelfCount = 15;
  final Set<String> _favoriteIds = {'meditations'};

  void _toggleLanguage() {
    setState(() => _isFa = !_isFa);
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
        isSignedIn: _isSignedIn,
        favoriteIds: _favoriteIds,
        favoritesBadgeCount: _archivedShelfCount + _favoriteIds.length,
        onChangeTab: (idx) => setState(() => _tabIndex = idx),
        onToggleLanguage: _toggleLanguage,
        onSignedInChanged: (val) => setState(() => _isSignedIn = val),
        onToggleFavorite: (book, messenger) {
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
              duration: const Duration(seconds: 2),
            ),
          );
        },
      ),
    );
  }
}

class _BarginShell extends StatelessWidget {
  final BarginStrings strings;
  final int tabIndex;
  final bool isSignedIn;
  final Set<String> favoriteIds;
  final int favoritesBadgeCount;
  final ValueChanged<int> onChangeTab;
  final VoidCallback onToggleLanguage;
  final ValueChanged<bool> onSignedInChanged;
  final void Function(BookItem book, ScaffoldMessengerState messenger)
      onToggleFavorite;

  const _BarginShell({
    required this.strings,
    required this.tabIndex,
    required this.isSignedIn,
    required this.favoriteIds,
    required this.favoritesBadgeCount,
    required this.onChangeTab,
    required this.onToggleLanguage,
    required this.onSignedInChanged,
    required this.onToggleFavorite,
  });

  List<BookItem> get _allBooks => [
        BarginSampleData.spotlightBook,
        ...BarginSampleData.popularBooks,
      ];

  void _openBookDetail(BuildContext context, BookItem book) {
    final messenger = ScaffoldMessenger.of(context);
    showBookDetailSheet(
      context,
      book: book,
      strings: strings,
      isFavorite: favoriteIds.contains(book.id),
      onToggleFavorite: () => onToggleFavorite(book, messenger),
      onDownload: () => _handleDownload(context, book),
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
            isSignedIn: isSignedIn,
            onToggleLanguage: onToggleLanguage,
            onOpenSearch: () {
              showQuickSearchSheet(
                context,
                strings: strings,
                allBooks: _allBooks,
                onSelectBook: (book) => _openBookDetail(context, book),
              );
            },
            onOpenFavorites: () => onChangeTab(2),
            onTapSignIn: () {
              if (isSignedIn) {
                onSignedInChanged(false);
                messenger.showSnackBar(
                  SnackBar(
                    content: Text(
                      strings.pick('Signed out of sanctuary', 'از حساب خارج شدید'),
                    ),
                  ),
                );
              } else {
                showSignInSheet(
                  context,
                  strings: strings,
                  onSuccess: () {
                    onSignedInChanged(true);
                    messenger.showSnackBar(
                      SnackBar(
                        content: Text(
                          strings.pick(
                            'Welcome back, Clara!',
                            'خوش آمدید کلارا!',
                          ),
                        ),
                      ),
                    );
                  },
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
                  onSelectDiscipline: (discipline) {
                    messenger.showSnackBar(
                      SnackBar(
                        content: Text(discipline.name.get(strings.isFa)),
                      ),
                    );
                    onChangeTab(1);
                  },
                  onSelectAuthor: (author) {
                    messenger.showSnackBar(
                      SnackBar(
                        content: Text(author.name.get(strings.isFa)),
                      ),
                    );
                    onChangeTab(3);
                  },
                ),
                _SecondaryTabView(
                  icon: Icons.explore_outlined,
                  title: strings.navExplore,
                  subtitle: strings.popularSubtitle,
                  onReturnHome: () => onChangeTab(0),
                  returnLabel: strings.navHome,
                ),
                _SecondaryTabView(
                  icon: Icons.favorite_outline_rounded,
                  title: strings.navFavorites,
                  subtitle: strings.pick(
                    '$favoritesBadgeCount bookmarked editions in your sanctuary',
                    '$favoritesBadgeCount اثر نشان‌شده در خلوتگاه شما',
                  ),
                  onReturnHome: () => onChangeTab(0),
                  returnLabel: strings.navHome,
                ),
                _SecondaryTabView(
                  icon: Icons.people_outline_rounded,
                  title: strings.navAuthors,
                  subtitle: strings.curatorsSubtitle,
                  onReturnHome: () => onChangeTab(0),
                  returnLabel: strings.navHome,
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

class _SecondaryTabView extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onReturnHome;
  final String returnLabel;

  const _SecondaryTabView({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onReturnHome,
    required this.returnLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: BarginColors.borderColor),
            boxShadow: BarginTheme.softShadow,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: BarginColors.bgSecondary,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(icon, size: 28, color: BarginColors.primary),
              ),
              const SizedBox(height: 16),
              Text(
                title,
                style: const TextStyle(
                  fontFamily: 'Georgia',
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: BarginColors.primary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 13.5,
                  color: BarginColors.textSecondary,
                  height: 1.45,
                ),
              ),
              const SizedBox(height: 18),
              ElevatedButton(
                onPressed: onReturnHome,
                style: ElevatedButton.styleFrom(
                  backgroundColor: BarginColors.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(returnLabel),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
