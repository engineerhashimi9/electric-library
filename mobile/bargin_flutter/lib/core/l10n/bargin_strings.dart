/// Bilingual localized strings (English & Dari/Persian) for Bargin.
class BarginStrings {
  final bool isFa;

  const BarginStrings({required this.isFa});

  String pick(String en, String fa) => isFa ? fa : en;

  // Brand & Top Bar
  String get brand => pick('Bargin', 'برگین');
  String get switchLangLabel => pick('دری', 'EN');
  String get signIn => pick('Sign In', 'ورود');
  String get signUp => pick('Sign Up', 'ثبت‌نام');
  String get signOut => pick('Sign Out', 'خروج');

  // Greeting / Hero Card
  String get greetingEyebrow => pick(
        'CLARA • CURATED DIGITAL SANCTUARY',
        'کلارا • خلوتگاه دیجیتال برگزیده',
      );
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

  // Explore Library Page
  String get exploreEyebrow => pick('UNIVERSAL ARCHIVE', 'بایگانی جامع');
  String get exploreTitle =>
      pick('Curated Archival Catalog', 'کاتالوگ تخصصی آثار بایگانی');
  String get exploreDesc => pick(
        'Explore 40,000+ preserved volumes, peer-reviewed monographs, and rare translations.',
        'کاوش در بیش از ۴۰٬۰۰۰ جلد کتاب ماندگار، رساله‌های داوری‌شده و ترجمه‌های نفیس.',
      );
  String get exploreSearchHint => pick(
        'Search titles, authors, or disciplines...',
        'جستجوی عنوان، نویسنده یا شاخه علمی...',
      );
  String get sortPopular => pick('Most Popular', 'محبوب‌ترین');
  String get sortRating => pick('Highest Rated', 'بالاترین امتیاز');
  String get sortTitle => pick('Title A–Z', 'عنوان الف–ی');
  String showingTitles(int count) =>
      pick('Showing $count curated titles', 'نمایش $count عنوان برگزیده');
  String get fallEyebrow => pick("CURATOR'S SALON", 'سالن گزینش‌گران');
  String get fallTitle =>
      pick('Fall Translation Series', 'مجموعه ترجمه‌های پاییزی');
  String get fallDesc => pick(
        'Ten newly transcribed folios translated directly from medieval Catalan and High Renaissance dialects with critical apparatus.',
        'ده رساله نویافته ترجمه‌شده با حواشی انتقادی دانشمندان برای خواننده امروزی.',
      );
  String get exploreCollection => pick('Explore Collection', 'کاوش مجموعه');
  String get emptyCatalogTitle => pick('No volumes found', 'کتابی یافت نشد');
  String get emptyCatalogDesc => pick(
        'Try loosening your search terms or resetting the selected filters.',
        'لطفاً عبارت جستجو را تغییر دهید یا فیلترهای انتخابی را بازنشانی کنید.',
      );
  String get resetFilters => pick('Reset all filters', 'بازنشانی فیلترها');
  String get availableLabel => pick('Available', 'موجود');

  // Favorites Page
  String get favoritesEyebrow =>
      pick('ARCHIVE REPOSITORY • SHELF VI', 'مخزن بایگانی • قفسه ششم');
  String get favoritesTitle =>
      pick('Curated Favorites', 'علاقه‌مندی‌های برگزیده');
  String favoritesDesc(int total) => pick(
        '$total bookmarked editions and rare manuscripts saved in your private sanctuary.',
        '$total نسخه نشان‌شده و دست‌نوشته نادر ذخیره‌شده در خلوتگاه شخصی شما.',
      );
  String get shareShelf => pick('Share Shelf', 'اشتراک‌گذاری');
  String get exportCitations => pick('Export Citations', 'خروجی ارجاع');
  String get quoteEyebrow => pick('FAVORITED QUOTATION', 'گفتاورد برگزیده');
  String get quoteText => pick(
        '“We think we tell stories, but stories often tell us.”',
        '«ما گمان می‌کنیم که داستان‌ها را ما بازمی‌گوییم، اما این داستان‌ها هستند که سرنوشت ما را رقم می‌زنند.»',
      );
  String get quoteAuthor => pick('Italo Calvino', 'ایتالو کالوینو');
  String get quoteSource => pick(
        'Marginalia Entry from Invisible Cities, Vol. II',
        'بخشی از حواشی «شهرهای ناپیدا»، جلد دوم',
      );
  String get emptyShelfTitle =>
      pick('Your sanctuary is empty', 'خلوتگاه شما خالی است');
  String get emptyShelfDesc => pick(
        'Bookmark editions from the catalog and they will be preserved here across your devices.',
        'کتاب‌ها را از کاتالوگ نشان کنید تا در اینجا نگهداری و همگام شوند.',
      );
  String get undo => pick('Undo', 'بازگردانی');

  // Authors Page
  String get authorsEyebrow => pick('CANON OF AUTHORS', 'نام‌نامه نویسندگان');
  String get authorsSearchHint => pick(
        'Search authors by name, discipline, country...',
        'جستجوی نویسندگان بر اساس نام، گرایش، کشور...',
      );
  String authorsCataloged(int count) =>
      pick('$count Authors Cataloged', '$count نویسنده در کاتالوگ');
  String followingCount(int count) =>
      pick('Following $count', '$count دنبال‌شده');
  String get followBtn => pick('Follow', 'دنبال کردن');
  String get followingBtn => pick('Following', 'دنبال‌شده');
  String get featuredAuthorEyebrow =>
      pick('MOST FOLLOWED THIS SEASON', 'محبوب‌ترین نویسنده این فصل');
  String get sortMostWorks => pick('Most Works', 'بیشترین آثار');
  String get sortNameAz => pick('Name A–Z', 'نام الف–ی');
  String get sortBirthYear => pick('Birth Year', 'سال تولد');
  String get worksWord => pick('works', 'اثر');
  String get followersWord => pick('followers', 'دنبال‌کننده');

  // Book Detail Page
  String get backToBooks => pick('Back to books', 'بازگشت به کتاب‌ها');
  String get breadcrumbHome => pick('Home', 'خانه');
  String get breadcrumbExplore => pick('Explore', 'کاوش');
  String get availableInVault =>
      pick('Available in Vault', 'موجود در مخزن کتابخانه');
  String get borrowBook => pick('Borrow Book', 'امانت گرفتن کتاب');
  String get borrowedLabel => pick('Borrowed & Ready', 'امانت گرفته شد');
  String get readExcerpt => pick('Read Excerpt', 'مطالعه گزیده');
  String get addToFavorites =>
      pick('Add to Favorites', 'افزودن به علاقه‌مندی‌ها');
  String get inFavorites => pick('In Favorites', 'در علاقه‌مندی‌ها');
  String get shareLabel => pick('Share', 'اشتراک‌گذاری');
  String get overviewTab => pick('Overview', 'بررسی اجمالی');
  String get specsTab => pick('Specifications', 'مشخصات');
  String get reviewsTab => pick('Reflections', 'دیدگاه‌ها');
  String get curatorNoteLabel =>
      pick("CURATOR'S NOTE", 'یادداشت مدیر کتابخانه');
  String get notableExcerptLabel =>
      pick('NOTABLE EXCERPT', 'گزیده ماندگار از اثر');
  String get relatedTitle =>
      pick('Related in Archive', 'آثار مرتبط و هم‌پیوند');
  String get relatedSubtitle => pick(
        'Curated companion works from our digital repository',
        'کتاب‌های برگزیده از همین حوزه فکری در بایگانی',
      );
  String get isbnLabel => pick('ISBN-13', 'شابک (ISBN)');
  String get publishedLabel => pick('Publication Year', 'سال نشر');
  String get pagesLabel => pick('Pages', 'تعداد صفحات');
  String get formatLabel => pick('Edition Format', 'قالب نسخه');
  String get languageLabel => pick('Original Language', 'زبان اثر');
  String get publisherLabel => pick('Publisher', 'ناشر');
  String get shelfLabel => pick('Stack Location', 'محل در مخزن');
  String get fileSizeLabel => pick('Digital Size', 'حجم فایل');

  // Auth Pages
  String get memberDesk => pick('MEMBER ACCESS DESK', 'میز پذیرش اعضا');
  String get welcomeBack => pick(
        'Welcome back to your sanctuary',
        'به خلوتگاه مطالعاتی خود خوش آمدید',
      );
  String get authDesc => pick(
        'Sign in to access your synchronized library, personal marginalia, and curated reading shelves.',
        'برای دسترسی به کتابخانه همگام‌شده، حواشی شخصی و قفسه‌های برگزیده خود وارد شوید.',
      );
  String get cloudActive =>
      pick('Archival Cloud Active', 'سرویس ابری بایگانی فعال است');
  String get cloudDesc => pick(
        'Last session marginalia saved from your Cambridge folio.',
        'یادداشت‌های نشست پیشین شما با موفقیت ذخیره شد.',
      );
  String get emailLabel => pick('Email Address', 'آدرس ایمیل');
  String get passwordLabel => pick('Password', 'گذرواژه');
  String get confirmPasswordLabel => pick('Confirm Password', 'تکرار گذرواژه');
  String get keepActive =>
      pick('Keep reading session active', 'نشست مطالعه فعال بماند');
  String get enterLibrary => pick('Enter Library', 'ورود به کتابخانه');
  String get newToFellowship =>
      pick('New to the fellowship?', 'هنوز عضو انجمن نشده‌اید؟');
  String get requestMembership => pick('Request Membership', 'درخواست عضویت');
  String get registerDesk =>
      pick('FELLOWSHIP REGISTRATION', 'ثبت‌نام اعضای جدید');
  String get registerTitle =>
      pick('Join the Bargin Sanctuary', 'به خلوتگاه برگین بپیوندید');
  String get registerDesc => pick(
        'Create your patron account to curate shelves, synchronize marginalia, and borrow rare digital folios.',
        'حساب پژوهشی خود را بسازید تا قفسه‌های شخصی، یادداشت‌های همگام و نسخه‌های نادر را ذخیره کنید.',
      );
  String get firstNameLabel => pick('First Name', 'نام');
  String get lastNameLabel => pick('Last Name', 'تخلص / نام خانوادگی');
  String get birthDateLabel => pick('Date of Birth', 'تاریخ تولد');
  String get agreeTerms => pick(
        'I agree to the Archive Custody Charter and Privacy Policy',
        'منشور نگهداری بایگانی و سیاست حریم خصوصی را می‌پذیرم',
      );
  String get createAccount =>
      pick('Create Sanctuary Account', 'ایجاد حساب کاربری');
  String get alreadyMember =>
      pick('Already a member of the fellowship?', 'قبلاً عضو انجمن شده‌اید؟');

  // Shared Modals & Actions
  String get searchHint => exploreSearchHint;
  String get searchEmpty => pick(
        'No matching editions found in the archive.',
        'هیچ اثر مشابهی در بایگانی یافت نشد.',
      );
}
