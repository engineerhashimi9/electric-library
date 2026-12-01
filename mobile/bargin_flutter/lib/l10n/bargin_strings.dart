/// Bilingual localized strings (English & Dari/Persian) for Bargin.
class BarginStrings {
  final bool isFa;

  const BarginStrings({required this.isFa});

  String pick(String en, String fa) => isFa ? fa : en;

  // Brand & Top Bar
  String get brand => pick('Bargin', 'برگین');
  String get switchLangLabel => pick('دری', 'EN');
  String get signIn => pick('Sign In', 'ورود');

  // Greeting / Hero Card
  String get greetingEyebrow =>
      pick('CLARA • CURATED DIGITAL SANCTUARY', 'کلارا • خلوتگاه دیجیتال برگزیده');
  String get heroTitle => pick(
        'A Sanctuary for Discerning Readers & Scholarly Minds',
        'پناهگاهی برای خوانندگان اهل ادب و اندیشمندان',
      );
  String get heroDesc => pick(
        'Immerse yourself in rare manuscripts, scholarly monographs, and illuminated editions preserved with archival fidelity.',
        'در میان نسخه‌های خطی نادر، رساله‌های پژوهشی و آثار برجسته با اصالت بایگانی غوطه‌ور شوید.',
      );
  String get exploreLibrary => pick('Explore Library', 'کاوش کتابخانه');
  String get readingList => pick('Reading List', 'فهرست مطالعه');
  String get statVolumes => pick('Curated Volumes', 'آثار برگزیده');
  String get statAuthors => pick('Master Authors', 'استادان قلم');
  String get statAccess => pick('Open Access', 'دسترسی آزاد');

  // Curator's Spotlight
  String get spotlightBadge => pick("CURATOR'S SPOTLIGHT", 'ویژه گزینش‌گران');
  String get detailBtn => pick('Detail', 'جزئیات');
  String get downloadBtn => pick('Download', 'دانلود');
  String get bookmarkAdded =>
      pick('Saved to your personal sanctuary', 'در خلوتگاه شخصی شما ذخیره شد');
  String get bookmarkRemoved =>
      pick('Removed from saved shelf', 'از قفسه ذخیره‌شده حذف شد');

  // Popular Editions
  String get popularEyebrow => pick('CURATED CIRCULATION', 'گردش کتب برگزیده');
  String get popularTitle =>
      pick('Popular Editions This Season', 'کتاب‌های پرطرفدار این فصل');
  String get popularSubtitle => pick(
        'Most requested volumes across our research federation.',
        'محبوب‌ترین مجلدات در سرتاسر مجمع پژوهشی ما.',
      );
  String get viewFullCatalog => pick('View full catalog', 'مشاهده کل کاتالوگ');

  // Scholarly Disciplines
  String get themesEyebrow => pick('THEMATIC CODEX', 'رده‌بندی موضوعی');
  String get themesTitle =>
      pick('Browse by Scholarly Discipline', 'کاوش بر اساس شاخه‌های علمی');
  String get themesSubtitle => pick(
        'Discover interconnected domains of thought.',
        'کشف قلمروهای پیوسته اندیشه و دانش.',
      );
  String get allDisciplines => pick('All Disciplines', 'تمام شاخه‌ها');

  // Master Authors & Curators
  String get curatorsEyebrow => pick('CANON FELLOWSHIP', 'حلقه استادان قلم');
  String get curatorsTitle =>
      pick('Master Authors & Curators', 'استادان برجسته و گزینش‌گران');
  String get curatorsSubtitle => pick(
        'Voices that shaped modern and classical thought.',
        'صداهایی که اندیشه کلاسیک و معاصر را شکل دادند.',
      );
  String get allAuthors => pick('All Authors', 'همه نویسندگان');
  String get exploreCanon => pick('Explore Canon', 'کاوش آثار');

  // Endowed Scholar Advantage
  String get benefitsEyebrow =>
      pick('ENDOWED SCHOLAR ADVANTAGE', 'امتیازات پژوهشگر پیوسته');

  // Bottom Nav
  String get navHome => pick('Home', 'خانه');
  String get navExplore => pick('Explore', 'جستجو');
  String get navFavorites => pick('Favorites', 'علاقه‌مندی‌ها');
  String get navAuthors => pick('Authors', 'نویسندگان');

  // Modals & Interactive Sheets
  String get searchHint => pick(
        'Search titles, authors, or disciplines...',
        'جستجوی عنوان، نویسنده یا شاخه علمی...',
      );
  String get searchEmpty => pick(
        'No matching editions found in the archive.',
        'هیچ اثر مشابهی در بایگانی یافت نشد.',
      );
  String get curatorNoteLabel => pick("CURATOR'S NOTE", 'یادداشت گزینش‌گر');
  String get readExcerpt => pick('Read Archival Excerpt', 'مطالعه گزیده اثر');
  String get welcomeBack =>
      pick('Welcome back to your sanctuary', 'به خلوتگاه مطالعاتی خود خوش آمدید');
  String get emailLabel => pick('Email Address', 'آدرس ایمیل');
  String get passwordLabel => pick('Password', 'گذرواژه');
  String get enterLibrary => pick('Enter Library', 'ورود به کتابخانه');
}
