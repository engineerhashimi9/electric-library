import 'package:flutter/material.dart';
import '../core/l10n/bargin_strings.dart';
import '../core/state/library_controller.dart';
import '../core/theme/bargin_theme.dart';
import '../data/models/models.dart';
import '../data/sample/bargin_sample_data.dart';
import '../features/auth/sign_in_page.dart';
import '../features/authors/authors_page.dart';
import '../features/book_detail/book_detail_page.dart';
import '../features/explore/explore_page.dart';
import '../features/favorites/favorites_page.dart';
import '../features/home/home_page.dart';
import '../shared/widgets/bargin_app_bar.dart';
import '../shared/widgets/bargin_bottom_nav.dart';
import '../shared/widgets/quick_search_sheet.dart';

/// Main application shell hosting the persistent top bar, indexed page stack,
/// bottom navigation bar, and snackbar feedback handlers.
class BarginShell extends StatelessWidget {
  final LibraryController controller;

  const BarginShell({super.key, required this.controller});

  void _openBookDetail(BuildContext context, BookItem book) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => BookDetailPage(
          book: book,
          strings: controller.strings,
          isFavorite: controller.isFavorite,
          onToggleFavorite: (b) => _toggleFavorite(context, b),
          onDownloadBook: (b) => _downloadBook(context, b),
        ),
      ),
    );
  }

  void _toggleFavorite(BuildContext context, BookItem book) {
    final s = controller.strings;
    final added = controller.toggleFavorite(book);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(added ? s.bookmarkAdded : s.bookmarkRemoved),
          action: !added
              ? SnackBarAction(
                  label: s.undo,
                  textColor: BarginColors.mintGlow,
                  onPressed: () => controller.restoreFavorite(book.id),
                )
              : null,
          duration: const Duration(seconds: 2),
        ),
      );
  }

  void _toggleFollowAuthor(BuildContext context, CuratorAuthor author) {
    final s = controller.strings;
    final nowFollowing = controller.toggleFollowAuthor(author);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            nowFollowing
                ? s.pick(
                    'Following ${author.name.en}',
                    '${author.name.fa} دنبال شد',
                  )
                : s.pick(
                    'Unfollowed ${author.name.en}',
                    'لغو دنبال کردن ${author.name.fa}',
                  ),
          ),
          duration: const Duration(seconds: 2),
        ),
      );
  }

  void _downloadBook(BuildContext context, BookItem book) {
    final isFa = controller.isFa;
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

  void _handleAuthAction(BuildContext context) {
    final s = controller.strings;
    final messenger = ScaffoldMessenger.of(context);
    if (controller.signedInName != null) {
      controller.setSignedInName(null);
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            s.pick('Signed out of sanctuary', 'از حساب خارج شدید'),
          ),
        ),
      );
      return;
    }

    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => SignInPage(
          strings: s,
          onToggleLanguage: controller.toggleLanguage,
          onSignInSuccess: (name) {
            controller.setSignedInName(name);
            messenger.showSnackBar(
              SnackBar(
                content: Text(
                  s.pick('Welcome back, $name!', 'خوش آمدید $name!'),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final BarginStrings s = controller.strings;

    return Scaffold(
      backgroundColor: BarginColors.bgPrimary,
      body: Column(
        children: [
          BarginAppBar(
            strings: s,
            favoritesCount: controller.favoritesBadgeCount,
            signedInName: controller.signedInName,
            onToggleLanguage: controller.toggleLanguage,
            onOpenSearch: () {
              showQuickSearchSheet(
                context,
                strings: s,
                allBooks: BarginSampleData.allCatalogBooks,
                onSelectBook: (book) => _openBookDetail(context, book),
              );
            },
            onOpenFavorites: () => controller.setTab(2),
            onTapSignIn: () => _handleAuthAction(context),
          ),
          Expanded(
            child: IndexedStack(
              index: controller.tabIndex,
              children: [
                BarginHomePage(
                  strings: s,
                  favoriteIds: controller.favoriteIds,
                  onNavigateExplore: () => controller.setTab(1),
                  onNavigateFavorites: () => controller.setTab(2),
                  onNavigateAuthors: () => controller.setTab(3),
                  onOpenBookDetail: (book) => _openBookDetail(context, book),
                  onDownloadBook: (book) => _downloadBook(context, book),
                  onToggleFavorite: (book) => _toggleFavorite(context, book),
                  onSelectDiscipline: (d) =>
                      controller.openDiscipline(d.filterGenre),
                  onSelectAuthor: (_) => controller.setTab(3),
                ),
                ExploreLibraryPage(
                  strings: s,
                  favoriteIds: controller.favoriteIds,
                  initialGenre: controller.exploreGenre,
                  onOpenBookDetail: (book) => _openBookDetail(context, book),
                  onToggleFavorite: (book) => _toggleFavorite(context, book),
                  onDownloadBook: (book) => _downloadBook(context, book),
                ),
                FavoritesPage(
                  strings: s,
                  favoriteIds: controller.favoriteIds,
                  onOpenBookDetail: (book) => _openBookDetail(context, book),
                  onToggleFavorite: (book) => _toggleFavorite(context, book),
                  onDownloadBook: (book) => _downloadBook(context, book),
                  onExploreBooks: () => controller.setTab(1),
                ),
                AuthorsDirectoryPage(
                  strings: s,
                  followedAuthorIds: controller.followedAuthorIds,
                  onToggleFollow: (author) =>
                      _toggleFollowAuthor(context, author),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: BarginBottomNav(
        currentIndex: controller.tabIndex,
        strings: s,
        onTap: controller.setTab,
      ),
    );
  }
}
