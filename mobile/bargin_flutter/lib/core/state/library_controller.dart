import 'package:flutter/foundation.dart';
import '../../data/models/book_item.dart';
import '../../data/models/curator_author.dart';
import '../l10n/bargin_strings.dart';

/// Centralized reactive state for language, navigation tabs, favorites,
/// followed curators, and patron sign-in state.
class LibraryController extends ChangeNotifier {
  bool _isFa = false;
  int _tabIndex = 0;
  String? _signedInName;
  String _exploreGenre = 'All Genres';

  // Archived shelf base + 5 active catalog items = 16 initially.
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

  bool get isFa => _isFa;
  int get tabIndex => _tabIndex;
  String? get signedInName => _signedInName;
  String get exploreGenre => _exploreGenre;
  BarginStrings get strings => BarginStrings(isFa: _isFa);

  Set<String> get favoriteIds => Set.unmodifiable(_favoriteIds);
  Set<String> get followedAuthorIds => Set.unmodifiable(_followedAuthorIds);
  int get favoritesBadgeCount => _archivedShelfCount + _favoriteIds.length;

  bool isFavorite(String id) => _favoriteIds.contains(id);
  bool isFollowingAuthor(String id) => _followedAuthorIds.contains(id);

  void toggleLanguage() {
    _isFa = !_isFa;
    notifyListeners();
  }

  void setTab(int index) {
    if (_tabIndex == index) return;
    _tabIndex = index;
    notifyListeners();
  }

  void openDiscipline(String genre) {
    _exploreGenre = genre;
    _tabIndex = 1;
    notifyListeners();
  }

  void setSignedInName(String? name) {
    _signedInName = name;
    notifyListeners();
  }

  /// Toggles bookmark state for [book] and returns `true` if added.
  bool toggleFavorite(BookItem book) {
    final added = !_favoriteIds.contains(book.id);
    if (added) {
      _favoriteIds.add(book.id);
    } else {
      _favoriteIds.remove(book.id);
    }
    notifyListeners();
    return added;
  }

  void restoreFavorite(String bookId) {
    if (_favoriteIds.add(bookId)) {
      notifyListeners();
    }
  }

  /// Toggles follow state for [author] and returns `true` if now following.
  bool toggleFollowAuthor(CuratorAuthor author) {
    final nowFollowing = !_followedAuthorIds.contains(author.id);
    if (nowFollowing) {
      _followedAuthorIds.add(author.id);
    } else {
      _followedAuthorIds.remove(author.id);
    }
    notifyListeners();
    return nowFollowing;
  }
}
