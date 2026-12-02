import 'package:flutter/material.dart';
import '../../core/l10n/bargin_strings.dart';
import '../../data/models/models.dart';
import '../../data/sample/bargin_sample_data.dart';
import 'widgets/disciplines_section.dart';
import 'widgets/greeting_hero_card.dart';
import 'widgets/master_curators_section.dart';
import 'widgets/popular_editions_section.dart';
import 'widgets/scholar_advantage_banner.dart';
import 'widgets/spotlight_book_card.dart';

/// Main Home feed presenting the sanctuary greeting, curator spotlight,
/// seasonal popular editions, disciplines, master curators, and patron benefits.
class BarginHomePage extends StatelessWidget {
  final BarginStrings strings;
  final Set<String> favoriteIds;
  final VoidCallback onNavigateExplore;
  final VoidCallback onNavigateFavorites;
  final VoidCallback onNavigateAuthors;
  final ValueChanged<BookItem> onOpenBookDetail;
  final ValueChanged<BookItem> onDownloadBook;
  final ValueChanged<BookItem> onToggleFavorite;
  final ValueChanged<DisciplineItem> onSelectDiscipline;
  final ValueChanged<CuratorAuthor> onSelectAuthor;

  const BarginHomePage({
    super.key,
    required this.strings,
    required this.favoriteIds,
    required this.onNavigateExplore,
    required this.onNavigateFavorites,
    required this.onNavigateAuthors,
    required this.onOpenBookDetail,
    required this.onDownloadBook,
    required this.onToggleFavorite,
    required this.onSelectDiscipline,
    required this.onSelectAuthor,
  });

  @override
  Widget build(BuildContext context) {
    const spotlight = BarginSampleData.spotlightBook;

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          GreetingHeroCard(
            strings: strings,
            streakDays: 14,
            onExplorePressed: onNavigateExplore,
            onReadingListPressed: onNavigateFavorites,
          ),
          const SizedBox(height: 20),
          SpotlightBookCard(
            book: spotlight,
            strings: strings,
            isBookmarked: favoriteIds.contains(spotlight.id),
            onTapDetail: () => onOpenBookDetail(spotlight),
            onToggleBookmark: () => onToggleFavorite(spotlight),
          ),
          const SizedBox(height: 28),
          PopularEditionsSection(
            strings: strings,
            books: BarginSampleData.popularBooks,
            favoriteIds: favoriteIds,
            onViewCatalog: onNavigateExplore,
            onTapDetail: onOpenBookDetail,
            onTapDownload: onDownloadBook,
            onToggleFavorite: onToggleFavorite,
          ),
          const SizedBox(height: 28),
          DisciplinesSection(
            strings: strings,
            disciplines: BarginSampleData.disciplines,
            onViewAll: onNavigateExplore,
            onTapDiscipline: onSelectDiscipline,
          ),
          const SizedBox(height: 28),
          MasterCuratorsSection(
            strings: strings,
            curators: BarginSampleData.homeCurators,
            onViewAll: onNavigateAuthors,
            onTapAuthor: onSelectAuthor,
          ),
          const SizedBox(height: 28),
          ScholarAdvantageBanner(
            strings: strings,
            benefits: BarginSampleData.benefits,
          ),
        ],
      ),
    );
  }
}
