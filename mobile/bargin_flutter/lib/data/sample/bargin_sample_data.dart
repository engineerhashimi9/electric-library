import '../models/models.dart';
import 'sample_authors.dart';
import 'sample_books.dart';
import 'sample_disciplines.dart';

/// Unified curated sample repository for offline-first Bargin browsing.
class BarginSampleData {
  BarginSampleData._();

  static const BookItem spotlightBook = spotlightBookData;
  static const List<BookItem> popularBooks = popularBooksData;
  static const List<DisciplineItem> disciplines = disciplinesData;
  static const List<CuratorAuthor> homeCurators = homeCuratorsData;
  static const List<ScholarBenefit> benefits = scholarBenefitsData;

  static final List<BookItem> allCatalogBooks = [
    spotlightBookData,
    ...popularBooksData,
    ...extraCatalogBooksData,
  ];

  static final List<CuratorAuthor> allAuthors = [
    ...homeCuratorsData,
    ...extraAuthorsData,
  ];
}
