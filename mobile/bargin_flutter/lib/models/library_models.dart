import 'package:flutter/material.dart';

class LocalizedText {
  final String en;
  final String fa;

  const LocalizedText({required this.en, required this.fa});

  String get(bool isFa) => isFa ? fa : en;
}

class BookItem {
  final String id;
  final LocalizedText title;
  final LocalizedText author;
  final LocalizedText genre;
  final LocalizedText tag;
  final LocalizedText description;
  final LocalizedText curatorNote;
  final String rating;
  final String reviews;
  final String coverUrl;
  final String pages;
  final String year;
  final List<Color> fallbackGradient;

  const BookItem({
    required this.id,
    required this.title,
    required this.author,
    required this.genre,
    required this.tag,
    required this.description,
    required this.curatorNote,
    required this.rating,
    required this.reviews,
    required this.coverUrl,
    required this.pages,
    required this.year,
    required this.fallbackGradient,
  });
}

class DisciplineItem {
  final String id;
  final LocalizedText name;
  final LocalizedText works;
  final String assetIcon;
  final IconData fallbackIcon;

  const DisciplineItem({
    required this.id,
    required this.name,
    required this.works,
    required this.assetIcon,
    required this.fallbackIcon,
  });
}

class CuratorAuthor {
  final String id;
  final LocalizedText name;
  final LocalizedText role;
  final LocalizedText description;
  final LocalizedText worksCount;
  final String assetImage;

  const CuratorAuthor({
    required this.id,
    required this.name,
    required this.role,
    required this.description,
    required this.worksCount,
    required this.assetImage,
  });
}

class ScholarBenefit {
  final String id;
  final LocalizedText title;
  final LocalizedText description;
  final IconData icon;

  const ScholarBenefit({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
  });
}

class BarginSampleData {
  BarginSampleData._();

  static const BookItem spotlightBook = BookItem(
    id: 'shadow-of-the-wind',
    title: LocalizedText(
      en: 'The Shadow of the Wind',
      fa: 'سایه باد',
    ),
    author: LocalizedText(
      en: 'Carlos Ruiz Zafón',
      fa: 'کارلوس رویث ثافون',
    ),
    genre: LocalizedText(
      en: 'GOTHIC MYSTERY',
      fa: 'معمایی و رازآلود',
    ),
    tag: LocalizedText(
      en: 'Spotlight',
      fa: 'برگزیده',
    ),
    description: LocalizedText(
      en: 'A foundational examination of human consciousness through late 20th century philosophy.',
      fa: 'بررسی بنیادین آگاهی انسان از دریچه فلسفه اواخر قرن بیستم و ادبیات رمزآلود بارسلونا.',
    ),
    curatorNote: LocalizedText(
      en: 'Preserved in archival folio format with synchronized marginalia and original Catalan annotations.',
      fa: 'با کیفیت بایگانی و حاشیه‌نویسی‌های همگام‌شده از نسخه اصلی کاتالان نگهداری شده است.',
    ),
    rating: '4.8',
    reviews: '14.2k',
    coverUrl: 'https://images.unsplash.com/photo-1544947950-fa07a98d237f?w=400',
    pages: '487',
    year: '2001',
    fallbackGradient: [Color(0xFF1D4D4A), Color(0xFF0A2E2C)],
  );

  static const List<BookItem> popularBooks = [
    BookItem(
      id: 'invisible-cities',
      title: LocalizedText(
        en: 'Invisible Cities',
        fa: 'شهرهای ناپیدا',
      ),
      author: LocalizedText(
        en: 'Italo Calvino',
        fa: 'ایتالو کالوینو',
      ),
      genre: LocalizedText(en: 'Gothic', fa: 'گوتیک'),
      tag: LocalizedText(en: 'Gothic', fa: 'گوتیک'),
      description: LocalizedText(
        en: 'Poetic dialogues between Marco Polo and Kublai Khan imagining fifty-five impossible cities of memory and desire.',
        fa: 'گفت‌وگوهای شاعرانه مارکوپولو و قوبلای خان درباره پنجاه‌وپنج شهر خیالی برخاسته از حافظه و آرزو.',
      ),
      curatorNote: LocalizedText(
        en: 'Includes bilingual critical apparatus and architectural plates.',
        fa: 'همراه با یادداشت‌های انتقادی دوزبانه و طرح‌های معماری.',
      ),
      rating: '4.8',
      reviews: '8.4k',
      coverUrl: 'https://images.unsplash.com/photo-1543002588-bfa74002ed7e?w=400',
      pages: '165',
      year: '1972',
      fallbackGradient: [Color(0xFF165B56), Color(0xFF0D3A37)],
    ),
    BookItem(
      id: 'goldfinch',
      title: LocalizedText(
        en: 'The Goldfinch',
        fa: 'سهره طلایی',
      ),
      author: LocalizedText(
        en: 'Donna Tartt',
        fa: 'دونا تارت',
      ),
      genre: LocalizedText(en: 'Pulitzer', fa: 'پولیتزر'),
      tag: LocalizedText(en: 'Pulitzer', fa: 'پولیتزر'),
      description: LocalizedText(
        en: 'A sweeping meditation on grief, art restoration, and fate anchored by a seventeenth-century Dutch masterpiece.',
        fa: 'تأملی ژرف درباره سوگ، مرمت هنر و سرنوشت در پیوند با یک شاهکار نقاشی هلندی قرن هفدهم.',
      ),
      curatorNote: LocalizedText(
        en: 'Annotated edition featuring high-resolution gallery plates.',
        fa: 'نسخه حاشیه‌نویسی‌شده همراه با تصاویر باکیفیت گالری.',
      ),
      rating: '4.7',
      reviews: '11.9k',
      coverUrl: 'https://images.unsplash.com/photo-1516979187457-637abb4f9353?w=400',
      pages: '771',
      year: '2013',
      fallbackGradient: [Color(0xFF8C5E2A), Color(0xFF4A2F11)],
    ),
    BookItem(
      id: 'meditations',
      title: LocalizedText(
        en: 'Meditations',
        fa: 'تأملات',
      ),
      author: LocalizedText(
        en: 'Marcus Aurelius',
        fa: 'مارکوس اورلیوس',
      ),
      genre: LocalizedText(en: 'Philosophy', fa: 'فلسفه'),
      tag: LocalizedText(en: 'Philosophy', fa: 'فلسفه'),
      description: LocalizedText(
        en: 'Private Stoic notebooks written on campaign along the Danube, offering timeless clarity on duty and inner stillness.',
        fa: 'یادداشت‌های خصوصی رواقی در باب خویشتن‌داری، وظیفه و آرامش درونی انسان.',
      ),
      curatorNote: LocalizedText(
        en: 'Cross-referenced with Vatican Greek codex folios.',
        fa: 'تطبیق داده‌شده با نسخه‌های خطی یونانی واتیکان.',
      ),
      rating: '4.9',
      reviews: '22.5k',
      coverUrl: 'https://images.unsplash.com/photo-1589829085413-56de8ae18c73?w=400',
      pages: '254',
      year: '180 AD',
      fallbackGradient: [Color(0xFF285549), Color(0xFF132D26)],
    ),
    BookItem(
      id: 'normal-people',
      title: LocalizedText(
        en: 'Normal People',
        fa: 'مردم عادی',
      ),
      author: LocalizedText(
        en: 'Sally Rooney',
        fa: 'سالی رونی',
      ),
      genre: LocalizedText(en: 'Fiction', fa: 'ادبیات داستانی'),
      tag: LocalizedText(en: 'Fiction', fa: 'داستانی'),
      description: LocalizedText(
        en: 'An intimate study of class, vulnerability, and unspoken devotion across university years in Dublin.',
        fa: 'پژوهشی صمیمی درباره طبقه اجتماعی، شکنندگی و پیوند عاطفی در سال‌های دانشگاه.',
      ),
      curatorNote: LocalizedText(
        en: 'Selected for the Contemporary Literary Realism dossier.',
        fa: 'برگزیده برای پرونده رئالیسم ادبی معاصر.',
      ),
      rating: '4.6',
      reviews: '9.1k',
      coverUrl: 'https://images.unsplash.com/photo-1532012197267-da84d127e765?w=400',
      pages: '273',
      year: '2018',
      fallbackGradient: [Color(0xFF215E6B), Color(0xFF0E343D)],
    ),
  ];

  static const List<DisciplineItem> disciplines = [
    DisciplineItem(
      id: 'literary-fiction',
      name: LocalizedText(en: 'Literary Fiction', fa: 'ادبیات داستانی'),
      works: LocalizedText(en: '18,400 works', fa: '۱۸٬۴۰۰ اثر'),
      assetIcon: 'assets/images/litrary.png',
      fallbackIcon: Icons.auto_stories_outlined,
    ),
    DisciplineItem(
      id: 'philosophy-ethics',
      name: LocalizedText(en: 'Philosophy & Ethics', fa: 'فلسفه و اخلاق'),
      works: LocalizedText(en: '12,150 works', fa: '۱۲٬۱۵۰ اثر'),
      assetIcon: 'assets/images/philosophy.png',
      fallbackIcon: Icons.psychology_outlined,
    ),
    DisciplineItem(
      id: 'historical-chronicles',
      name: LocalizedText(en: 'Historical Chronicles', fa: 'وقایع‌نگاری تاریخی'),
      works: LocalizedText(en: '15,800 works', fa: '۱۵٬۸۰۰ اثر'),
      assetIcon: 'assets/images/historical.png',
      fallbackIcon: Icons.account_balance_outlined,
    ),
    DisciplineItem(
      id: 'speculative-scifi',
      name: LocalizedText(en: 'Speculative & Sci-Fi', fa: 'علمی تخیلی و نظری'),
      works: LocalizedText(en: '9,420 works', fa: '۹٬۴۲۰ اثر'),
      assetIcon: 'assets/images/sci-fi.png',
      fallbackIcon: Icons.rocket_launch_outlined,
    ),
    DisciplineItem(
      id: 'classics-poetry',
      name: LocalizedText(en: 'Classics & Poetry', fa: 'کلاسیک و شعر'),
      works: LocalizedText(en: '21,050 works', fa: '۲۱٬۰۵۰ اثر'),
      assetIcon: 'assets/images/poetry.png',
      fallbackIcon: Icons.history_edu_outlined,
    ),
    DisciplineItem(
      id: 'art-architecture',
      name: LocalizedText(en: 'Art & Architecture', fa: 'هنر و معماری'),
      works: LocalizedText(en: '7,300 works', fa: '۷٬۳۰۰ اثر'),
      assetIcon: 'assets/images/art.png',
      fallbackIcon: Icons.palette_outlined,
    ),
  ];

  static const List<CuratorAuthor> curators = [
    CuratorAuthor(
      id: 'virginia-woolf',
      name: LocalizedText(en: 'Virginia Woolf', fa: 'ویرجینیا وولف'),
      role: LocalizedText(
        en: 'Modernist & Bloomsbury',
        fa: 'پیشگام مدرنیسم و حلقه بلومزبری',
      ),
      description: LocalizedText(
        en: 'Pioneered stream of consciousness, exploring structural interiority and temporal perception.',
        fa: 'پیشگام تکنیک جریان سیال ذهن و واکاوی ژرف درونیات روانی و زمان.',
      ),
      worksCount: LocalizedText(en: '18 Works Preserved', fa: '۱۸ اثر در بایگانی'),
      assetImage: 'assets/images/virginia-woolf.png',
    ),
    CuratorAuthor(
      id: 'jorge-luis-borges',
      name: LocalizedText(en: 'Jorge Luis Borges', fa: 'خورخه لوئیس بورخس'),
      role: LocalizedText(
        en: 'Philosophical Fantasist',
        fa: 'استاد داستان‌های فلسفی',
      ),
      description: LocalizedText(
        en: 'Explored infinity, infinite libraries, labyrinths, mirrors, and metaphysical riddles.',
        fa: 'کاوشگر بی‌نهایت، کتابخانه‌های بی‌پایان، هزارتوها و معماهای متافیزیکی.',
      ),
      worksCount: LocalizedText(en: '24 Works Preserved', fa: '۲۴ اثر در بایگانی'),
      assetImage: 'assets/images/jorge-luis-borges.png',
    ),
    CuratorAuthor(
      id: 'gabriel-garcia-marquez',
      name: LocalizedText(
        en: 'Gabriel García Márquez',
        fa: 'گابریل گارسیا مارکز',
      ),
      role: LocalizedText(
        en: 'Magical Realism Titan',
        fa: 'ستون رئالیسم جادویی',
      ),
      description: LocalizedText(
        en: 'Wove mythic generational epics set against the vibrant landscapes of Latin America.',
        fa: 'آفریننده حماسه‌های نسلی اساطیری در بستر پرشور آمریکای لاتین.',
      ),
      worksCount: LocalizedText(en: '14 Works Preserved', fa: '۱۴ اثر در بایگانی'),
      assetImage: 'assets/images/gabriel-garcia-marquez.png',
    ),
    CuratorAuthor(
      id: 'umberto-eco',
      name: LocalizedText(en: 'Umberto Eco', fa: 'اومبرتو اکو'),
      role: LocalizedText(
        en: 'Semiotician & Novelist',
        fa: 'نشانه‌شناس و رمان‌نویس برجسته',
      ),
      description: LocalizedText(
        en: 'Master of medieval scholastic mysteries, literary cryptography, and philosophical satire.',
        fa: 'استاد رازورزی‌های سده‌های میانه، رمزنگاری ادبی و طنز فلسفی.',
      ),
      worksCount: LocalizedText(en: '16 Works Preserved', fa: '۱۶ اثر در بایگانی'),
      assetImage: 'assets/images/umberto-eco.png',
    ),
  ];

  static const List<ScholarBenefit> benefits = [
    ScholarBenefit(
      id: 'marginalia',
      title: LocalizedText(
        en: 'Synchronized Marginalia',
        fa: 'همگام‌سازی حاشیه‌نویسی‌ها',
      ),
      description: LocalizedText(
        en: 'Annotations persist across physical e-ink slates and web folios in real time.',
        fa: 'یادداشت‌ها روی دستگاه‌های جوهر الکترونیک و وب به صورت هم‌زمان ثبت می‌شوند.',
      ),
      icon: Icons.bookmark_outline_rounded,
    ),
    ScholarBenefit(
      id: 'scans',
      title: LocalizedText(
        en: 'Rare Manuscript Scans',
        fa: 'اسکن نسخه‌های خطی نادر',
      ),
      description: LocalizedText(
        en: 'Ultra-high resolution facsimiles direct from European library archives.',
        fa: 'تصاویر بسیار باکیفیت و اصل مستقیماً از بایگانی‌های کهن کتابخانه‌های بزرگ.',
      ),
      icon: Icons.menu_book_rounded,
    ),
    ScholarBenefit(
      id: 'borrowing',
      title: LocalizedText(
        en: 'Institutional Borrowing',
        fa: 'امانت بین‌سازمانی',
      ),
      description: LocalizedText(
        en: 'Inter-federation lending privileges across Oxford and Bodleian holdings.',
        fa: 'حق امانت و مطالعه آثار در گنجینه‌های متصل آکسفورد و بودلین.',
      ),
      icon: Icons.mic_none_rounded,
    ),
  ];
}
