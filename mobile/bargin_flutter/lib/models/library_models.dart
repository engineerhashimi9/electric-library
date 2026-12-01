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
  final LocalizedText quote;
  final LocalizedText publisher;
  final LocalizedText language;
  final String format; // 'ebook' | 'audio' | 'hardcover'
  final String favoriteCategory;
  final String rating;
  final String reviews;
  final String coverUrl;
  final String pages;
  final String year;
  final String isbn;
  final String fileSize;
  final String shelf;
  final bool available;
  final String? duration;
  final List<Color> fallbackGradient;

  const BookItem({
    required this.id,
    required this.title,
    required this.author,
    required this.genre,
    required this.tag,
    required this.description,
    required this.curatorNote,
    required this.quote,
    required this.publisher,
    required this.language,
    required this.format,
    required this.favoriteCategory,
    required this.rating,
    required this.reviews,
    required this.coverUrl,
    required this.pages,
    required this.year,
    required this.isbn,
    required this.fileSize,
    required this.shelf,
    this.available = true,
    this.duration,
    required this.fallbackGradient,
  });

  double get numericRating => double.tryParse(rating) ?? 4.7;
}

class DisciplineItem {
  final String id;
  final LocalizedText name;
  final LocalizedText works;
  final String filterGenre;
  final String assetIcon;
  final IconData fallbackIcon;

  const DisciplineItem({
    required this.id,
    required this.name,
    required this.works,
    required this.filterGenre,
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
  final LocalizedText country;
  final String region;
  final List<String> categories;
  final int works;
  final int followers;
  final int born;
  final int? died;
  final String? assetImage;
  final Color avatarTint;

  const CuratorAuthor({
    required this.id,
    required this.name,
    required this.role,
    required this.description,
    required this.worksCount,
    required this.country,
    required this.region,
    required this.categories,
    required this.works,
    required this.followers,
    required this.born,
    this.died,
    this.assetImage,
    this.avatarTint = const Color(0xFF0E6760),
  });

  String lifeSpan(bool isFa) {
    if (died != null) return '$born – $died';
    return isFa ? 'متولد $born' : 'b. $born';
  }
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
    title: LocalizedText(en: 'The Shadow of the Wind', fa: 'سایه باد'),
    author: LocalizedText(
      en: 'Carlos Ruiz Zafón',
      fa: 'کارلوس رویث ثافون',
    ),
    genre: LocalizedText(en: 'Gothic Mystery', fa: 'معمایی و گوتیک'),
    tag: LocalizedText(en: 'Spotlight', fa: 'برگزیده'),
    description: LocalizedText(
      en: 'Barcelona, 1945: A young boy is taken by his antiquarian bookseller father to the Cemetery of Forgotten Books, choosing a cursed novel that pulls him into an epic web of love and intrigue.',
      fa: 'بارسلون، سال ۱۹۴۵: پدر دانیل او را به سرداب اسرارآمیز «گورستان کتاب‌های فراموش‌شده» می‌برد و انتخاب یک کتاب نایاب او را به قلب رازهای کهنه می‌کشاند.',
    ),
    curatorNote: LocalizedText(
      en: 'A passionate love letter to libraries, lost authors, and the magic of reading.',
      fa: 'نامه‌ای عاشقانه و پرشور به کتابخانه‌ها، کتاب‌دوستان و جادوی نامیرای خواندن.',
    ),
    quote: LocalizedText(
      en: 'Every book, every volume you see here, has a soul. The soul of the person who wrote it and of those who read it.',
      fa: 'هر کتابی که در این کتابخانه می‌بینی، روحی دارد؛ روح کسی که آن را نگاشت و روح آنان که با آن رویا بافتند.',
    ),
    publisher: LocalizedText(en: 'Penguin Books', fa: 'انتشارات پنگوئن'),
    language: LocalizedText(
      en: 'English (Translated from Spanish)',
      fa: 'فارسی / انگلیسی (ترجمه از اسپانیایی)',
    ),
    format: 'ebook',
    favoriteCategory: 'Rare First Editions',
    rating: '4.8',
    reviews: '14.2k',
    coverUrl: 'https://images.unsplash.com/photo-1544947950-fa07a98d237f?w=400',
    pages: '487',
    year: '2001',
    isbn: '978-0143034902',
    fileSize: '12.7 MB EPUB',
    shelf: 'Barcelona Vault • Case 04',
    fallbackGradient: [Color(0xFF1D4D4A), Color(0xFF0A2E2C)],
  );

  static const List<BookItem> popularBooks = [
    BookItem(
      id: 'invisible-cities',
      title: LocalizedText(en: 'Invisible Cities', fa: 'شهرهای ناپیدا'),
      author: LocalizedText(en: 'Italo Calvino', fa: 'ایتالو کالوینو'),
      genre: LocalizedText(en: 'Literary Fiction', fa: 'ادبیات فلسفی و تمثیلی'),
      tag: LocalizedText(en: 'Classic', fa: 'کلاسیک'),
      description: LocalizedText(
        en: 'Poetic dialogues between Marco Polo and Kublai Khan imagining fifty-five impossible cities of memory, desire, and signs.',
        fa: 'گفت‌وگوهای شاعرانه مارکوپولو و قوبلای خان درباره پنجاه‌وپنج شهر خیالی برخاسته از حافظه و آرزو.',
      ),
      curatorNote: LocalizedText(
        en: 'A poetic structural triumph meditating on urbanization, language, and memory.',
        fa: 'شاهکار شاعرانه ساختارگرا پیرامون تخیل، شهرنشینی، نمادها و حافظه جمعی بشر.',
      ),
      quote: LocalizedText(
        en: 'You take delight not in a city’s seven or seventy wonders, but in the answer it gives to a question of yours.',
        fa: 'شگفتی شهر نه در عجایب هفت‌گانه‌اش، بلکه در پاسخی است که به یکی از پرسش‌های درونی‌ات می‌دهد.',
      ),
      publisher: LocalizedText(
        en: 'Harcourt Brace Jovanovich',
        fa: 'هارکورت بریس',
      ),
      language: LocalizedText(
        en: 'English (Translated from Italian)',
        fa: 'فارسی / انگلیسی (ترجمه از ایتالیایی)',
      ),
      format: 'ebook',
      favoriteCategory: 'Contemporary Fiction',
      rating: '4.8',
      reviews: '8.4k',
      coverUrl: 'https://images.unsplash.com/photo-1543002588-bfa74002ed7e?w=400',
      pages: '165',
      year: '1972',
      isbn: '978-0156453806',
      fileSize: '6.4 MB EPUB',
      shelf: 'Italian Modernism • Shelf 07',
      fallbackGradient: [Color(0xFF165B56), Color(0xFF0D3A37)],
    ),
    BookItem(
      id: 'goldfinch',
      title: LocalizedText(en: 'The Goldfinch', fa: 'سهره طلایی'),
      author: LocalizedText(en: 'Donna Tartt', fa: 'دونا تارت'),
      genre: LocalizedText(en: 'Literary Fiction', fa: 'ادبیات داستانی'),
      tag: LocalizedText(en: 'Pulitzer', fa: 'پولیتزر'),
      description: LocalizedText(
        en: 'A sweeping meditation on grief, art restoration, and fate anchored by a seventeenth-century Dutch masterpiece.',
        fa: 'تأملی ژرف درباره سوگ، مرمت هنر و سرنوشت در پیوند با یک شاهکار نقاشی هلندی قرن هفدهم.',
      ),
      curatorNote: LocalizedText(
        en: 'Pulitzer Prize for Fiction winner exploring loss, art appreciation, and destiny.',
        fa: 'برنده جایزه پولیتزر ادبیات و ستایشگر جاودانگی هنر در برابر فناپذیری انسان.',
      ),
      quote: LocalizedText(
        en: 'Caring about something outside yourself is where grief starts.',
        fa: 'اندوه درست از همان نقطه‌ای آغاز می‌شود که به چیزی بیرون از وجود خویش دل می‌سپاری.',
      ),
      publisher: LocalizedText(
        en: 'Little, Brown and Company',
        fa: 'لیتل، براون اند کمپانی',
      ),
      language: LocalizedText(en: 'English', fa: 'فارسی / انگلیسی'),
      format: 'ebook',
      favoriteCategory: 'Contemporary Fiction',
      rating: '4.7',
      reviews: '11.9k',
      coverUrl: 'https://images.unsplash.com/photo-1516979187457-637abb4f9353?w=400',
      pages: '771',
      year: '2013',
      isbn: '978-0316055437',
      fileSize: '19.3 MB EPUB',
      shelf: 'American Fiction • Stack 14',
      fallbackGradient: [Color(0xFF8C5E2A), Color(0xFF4A2F11)],
    ),
    BookItem(
      id: 'meditations',
      title: LocalizedText(en: 'Meditations', fa: 'تأملات'),
      author: LocalizedText(en: 'Marcus Aurelius', fa: 'مارکوس اورلیوس'),
      genre: LocalizedText(en: 'Philosophy', fa: 'فلسفه و رواقی‌گری'),
      tag: LocalizedText(en: 'Philosophy', fa: 'فلسفه'),
      description: LocalizedText(
        en: 'Private Stoic notebooks written on campaign along the Danube, offering timeless clarity on duty and inner stillness.',
        fa: 'یادداشت‌های خصوصی رواقی در باب خویشتن‌داری، وظیفه و آرامش درونی انسان.',
      ),
      curatorNote: LocalizedText(
        en: 'Gregory Hays translation with unvarnished, direct prose capturing the emperor’s austere discipline.',
        fa: 'ترجمه‌ای دقیق با نثری روان و استوار که انضباط درونی امپراتور را بازتاب می‌دهد.',
      ),
      quote: LocalizedText(
        en: 'You have power over your mind — not outside events. Realize this, and you will find strength.',
        fa: 'تو بر ذهن خویش فرمانروایی داری، نه بر رویدادهای بیرونی. این حقیقت را دریاب تا نیروی حقیقی را بازیابی.',
      ),
      publisher: LocalizedText(
        en: 'Modern Library Classics',
        fa: 'کتابخانه مدرن کلاسیک',
      ),
      language: LocalizedText(
        en: 'English (Translated from Ancient Greek)',
        fa: 'فارسی / انگلیسی (ترجمه از یونانی باستان)',
      ),
      format: 'audio',
      favoriteCategory: 'Philosophy & Stoicism',
      rating: '4.9',
      reviews: '22.5k',
      coverUrl: 'https://images.unsplash.com/photo-1589829085413-56de8ae18c73?w=400',
      pages: '256',
      year: '180 AD',
      isbn: '978-0812968255',
      fileSize: '185 MB Lossless FLAC',
      shelf: 'Classical Philosophy • Bay 12',
      duration: '5h 42m audio',
      fallbackGradient: [Color(0xFF285549), Color(0xFF132D26)],
    ),
    BookItem(
      id: 'normal-people',
      title: LocalizedText(en: 'Normal People', fa: 'مردم عادی'),
      author: LocalizedText(en: 'Sally Rooney', fa: 'سالی رونی'),
      genre: LocalizedText(en: 'Literary Fiction', fa: 'ادبیات داستانی'),
      tag: LocalizedText(en: 'Fiction', fa: 'داستانی'),
      description: LocalizedText(
        en: 'An intimate study of class, vulnerability, and unspoken devotion across university years in Dublin.',
        fa: 'پژوهشی صمیمی درباره طبقه اجتماعی، شکنندگی و پیوند عاطفی در سال‌های دانشگاه.',
      ),
      curatorNote: LocalizedText(
        en: 'Uncompromising look at youth, class boundaries, and quiet human intimacy.',
        fa: 'روایتی بی‌پردگی از روابط انسانی نسل معاصر، تفاوت‌های طبقاتی و پیچیدگی صمیمیت.',
      ),
      quote: LocalizedText(
        en: 'Life is what you do with people you love, not what you accomplish in secret.',
        fa: 'زندگی چیزی است که در کنار کسانی که دوستشان داری تجربه می‌کنی، نه آنچه به تنهایی در خلوت به انجام می‌رسانی.',
      ),
      publisher: LocalizedText(en: 'Faber & Faber', fa: 'فیبر اند فیبر'),
      language: LocalizedText(en: 'English', fa: 'فارسی / انگلیسی'),
      format: 'ebook',
      favoriteCategory: 'Contemporary Fiction',
      rating: '4.6',
      reviews: '9.1k',
      coverUrl: 'https://images.unsplash.com/photo-1532012197267-da84d127e765?w=400',
      pages: '273',
      year: '2018',
      isbn: '978-1984822178',
      fileSize: '8.2 MB EPUB',
      shelf: 'Irish Contemporary • Shelf 19',
      fallbackGradient: [Color(0xFF215E6B), Color(0xFF0E343D)],
    ),
  ];

  static final List<BookItem> allCatalogBooks = [
    spotlightBook,
    ...popularBooks,
    const BookItem(
      id: 'kafka',
      title: LocalizedText(en: 'Kafka on the Shore', fa: 'کافکا در کرانه'),
      author: LocalizedText(en: 'Haruki Murakami', fa: 'هاروکی موراکامی'),
      genre: LocalizedText(en: 'Literary Fiction', fa: 'ادبیات داستانی'),
      tag: LocalizedText(en: 'Bestseller', fa: 'پرفروش‌ترین'),
      description: LocalizedText(
        en: 'Teenage runaway Kafka Tamura and aging Nakata cross paths in a hypnotic tapestry of myth, music, and metaphysical whispers.',
        fa: 'سرگذشت کافکا تامورا و ناکاتای پیر در رمانی سرشار از استعاره، موسیقی و معماهای بی‌پایان.',
      ),
      curatorNote: LocalizedText(
        en: 'Essential magical realism blending classical Greek tragedy with postwar Tokyo surrealism.',
        fa: 'شاهکار رئالیسم جادویی پیونددهنده تراژدی‌های کهن یونانی با سورئالیسم مدرن توکیو.',
      ),
      quote: LocalizedText(
        en: 'Memories warm you up from the inside. But they also tear you apart.',
        fa: 'خاطرات تو را از درون گرم می‌کنند؛ اما در همان حال، تو را تکه‌تکه می‌کنند.',
      ),
      publisher: LocalizedText(en: 'Harvill Secker', fa: 'نشر هارویل سکر'),
      language: LocalizedText(
        en: 'English (Translated from Japanese)',
        fa: 'فارسی / انگلیسی (ترجمه از ژاپنی)',
      ),
      format: 'ebook',
      favoriteCategory: 'Contemporary Fiction',
      rating: '4.8',
      reviews: '1.4k',
      coverUrl: 'https://images.unsplash.com/photo-1544716278-ca5e3f4abd8c?w=400',
      pages: '505',
      year: '2002',
      isbn: '978-1400079278',
      fileSize: '14.8 MB EPUB',
      shelf: 'Fiction Stack VII • Shelf 42',
      fallbackGradient: [Color(0xFF274A68), Color(0xFF132638)],
    ),
    const BookItem(
      id: 'babel',
      title: LocalizedText(
        en: 'Babel: Or the Necessity of Violence',
        fa: 'بابل: یا ضرورت خشونت',
      ),
      author: LocalizedText(en: 'R.F. Kuang', fa: 'آر. اف. کوآنگ'),
      genre: LocalizedText(en: 'Dark Academia', fa: 'آکادمی تاریک'),
      tag: LocalizedText(en: 'First Folio', fa: 'چاپ اول'),
      description: LocalizedText(
        en: 'In an alternate 1830s Oxford, the Royal Institute of Translation harnesses engraved silver bars powered by what is lost in translation.',
        fa: 'در آکسفورد قرن نوزدهم، مؤسسه سلطنتی ترجمه قدرت امپراتوری را از طریق تفاوت‌های زبانی به دست دارد.',
      ),
      curatorNote: LocalizedText(
        en: 'A monumental critique of empire, linguistic philology, and educational elitism.',
        fa: 'نقدی تکان‌دهنده بر انحصارطلبی استعماری، زبان‌شناسی تطبیقی و اشرافیت علمی.',
      ),
      quote: LocalizedText(
        en: 'Translation means doing violence upon the original; we must choose what kind of violence we inflict.',
        fa: 'ترجمه یعنی اعمال خشونت بر متن اصلی؛ رسالت ما این است که جنس این خشونت را آگاهانه برگزینیم.',
      ),
      publisher: LocalizedText(en: 'Harper Voyager', fa: 'هارپر وویجر'),
      language: LocalizedText(
        en: 'English, Cantonese, Latin, Greek',
        fa: 'انگلیسی، کانتونی، لاتین و یونانی',
      ),
      format: 'hardcover',
      favoriteCategory: 'Dark Academia',
      rating: '4.7',
      reviews: '12.2k',
      coverUrl: 'https://images.unsplash.com/photo-1463320726281-696a485928c7?w=400',
      pages: '544',
      year: '2022',
      isbn: '978-0063021426',
      fileSize: '22.4 MB PDF',
      shelf: 'Oxford Folios • Case 09',
      available: false,
      fallbackGradient: [Color(0xFF473759), Color(0xFF23182E)],
    ),
    const BookItem(
      id: 'secret-history',
      title: LocalizedText(en: 'The Secret History', fa: 'تاریخ مخفی'),
      author: LocalizedText(en: 'Donna Tartt', fa: 'دونا تارت'),
      genre: LocalizedText(en: 'Dark Academia', fa: 'آکادمی تاریک'),
      tag: LocalizedText(en: 'Masterpiece', fa: 'شاهکار'),
      description: LocalizedText(
        en: 'An eccentric group of classics scholars at an elite New England college cross moral boundaries with irrevocable consequences.',
        fa: 'گروهی از دانشجویان یونان باستان تحت هدایت استادی رازآلود پا از مرزهای اخلاقی فراتر می‌گذارند.',
      ),
      curatorNote: LocalizedText(
        en: 'The definitive gothic academic novel that pioneered the modern Dark Academia genre.',
        fa: 'اثر دوران‌ساز ادبیات گوتیک دانشگاهی که بنیان ژانر آکادمی تاریک را بنا نهاد.',
      ),
      quote: LocalizedText(
        en: 'Beauty is terror. Whatever we call beautiful, we quiver before it.',
        fa: 'زیبایی همان وحشت است. در برابر هر آنچه به‌راستی زیبا می‌نامیمش، بر خود می‌لرزیم.',
      ),
      publisher: LocalizedText(en: 'Alfred A. Knopf', fa: 'آلفرد ناپف'),
      language: LocalizedText(
        en: 'English & Ancient Greek',
        fa: 'فارسی / انگلیسی',
      ),
      format: 'hardcover',
      favoriteCategory: 'Dark Academia',
      rating: '4.9',
      reviews: '34.5k',
      coverUrl: 'https://images.unsplash.com/photo-1457369804613-52c61a468e7d?w=400',
      pages: '559',
      year: '1992',
      isbn: '978-1400031702',
      fileSize: '16.1 MB EPUB',
      shelf: 'Vault III • Rare Editions',
      fallbackGradient: [Color(0xFF3E4B39), Color(0xFF1E261B)],
    ),
    const BookItem(
      id: 'drive-your-plow',
      title: LocalizedText(
        en: 'Drive Your Plow Over the Bones of the Dead',
        fa: 'بر استخوان‌های مردگان شیار بزن',
      ),
      author: LocalizedText(en: 'Olga Tokarczuk', fa: 'اولگا توکارچوک'),
      genre: LocalizedText(en: 'Literary Fiction', fa: 'ادبیات داستانی'),
      tag: LocalizedText(en: 'Nobel', fa: 'نوبل'),
      description: LocalizedText(
        en: 'In a snowy Polish border village, recluse Janina translates William Blake while investigating mysterious deaths among local poachers.',
        fa: 'در روستایی برفی در لهستان، یانینا ضمن ترجمه شعرهای ویلیام بلیک، مرگ‌های مرموز منطقه را دنبال می‌کند.',
      ),
      curatorNote: LocalizedText(
        en: 'Nobel laureate Tokarczuk combines dark comedy, environmental philosophy, and mystery.',
        fa: 'ترکیب درخشان طنز تلخ، فلسفه زیست‌محیطی و روایت معمایی اثر برنده نوبل.',
      ),
      quote: LocalizedText(
        en: 'Its shape is that of an open hand; everything that happens is an offering.',
        fa: 'شکل جهان شبیه دستی گشوده است؛ هر آنچه روی می‌دهد، پیشکشی برای درک زندگی است.',
      ),
      publisher: LocalizedText(en: 'Riverhead Books', fa: 'ریورهِد بوکس'),
      language: LocalizedText(
        en: 'English (Translated from Polish)',
        fa: 'فارسی / انگلیسی (ترجمه از لهستانی)',
      ),
      format: 'ebook',
      favoriteCategory: 'Contemporary Fiction',
      rating: '4.7',
      reviews: '6.1k',
      coverUrl: 'https://images.unsplash.com/photo-1512820790803-83ca734da794?w=400',
      pages: '272',
      year: '2009',
      isbn: '978-0525541332',
      fileSize: '9.5 MB EPUB',
      shelf: 'Central European • Polish 03',
      fallbackGradient: [Color(0xFF5A3F34), Color(0xFF2D1E18)],
    ),
    const BookItem(
      id: 'if-we-were-villains',
      title: LocalizedText(en: 'If We Were Villains', fa: 'اگر شرور بودیم'),
      author: LocalizedText(en: 'M. L. Rio', fa: 'ام. ال. ریو'),
      genre: LocalizedText(en: 'Dark Academia', fa: 'آکادمی تاریک'),
      tag: LocalizedText(en: 'Audiobook', fa: 'کتاب صوتی'),
      description: LocalizedText(
        en: 'Seven passionate Shakespearean actors at Dellecher Conservatory blur the line between stage tragedy and real-world obsession.',
        fa: 'هفت دانشجوی تئاتر شکسپیر مرز میان تراژدی صحنه و واقعیت تلخ زندگی را گم می‌کنند.',
      ),
      curatorNote: LocalizedText(
        en: 'Intoxicating stage tragedy exploring how performance bleeds into reality.',
        fa: 'تراژدی مسحورکننده با ارجاعات گسترده به نمایشنامه‌های شکسپیر.',
      ),
      quote: LocalizedText(
        en: 'You can justify anything if you do it poetically enough.',
        fa: 'اگر کاری را به اندازه کافی شاعرانه جلوه دهی، هر جرمی قابل توجیه خواهد بود.',
      ),
      publisher: LocalizedText(en: 'Flatiron Books', fa: 'فلَت‌آیرن بوکس'),
      language: LocalizedText(en: 'English', fa: 'فارسی / انگلیسی'),
      format: 'audio',
      favoriteCategory: 'Dark Academia',
      rating: '4.8',
      reviews: '11.1k',
      coverUrl: 'https://images.unsplash.com/photo-1506880018603-83d5b814b5a6?w=400',
      pages: '368',
      year: '2017',
      isbn: '978-1250095282',
      fileSize: '320 MB Audio',
      shelf: 'Dramatic Arts • Stack 04',
      duration: '11h 42m audio',
      fallbackGradient: [Color(0xFF6B2D38), Color(0xFF36141B)],
    ),
    const BookItem(
      id: 'the-bell-jar',
      title: LocalizedText(en: 'The Bell Jar', fa: 'حباب شیشه'),
      author: LocalizedText(en: 'Sylvia Plath', fa: 'سیلویا پلات'),
      genre: LocalizedText(en: 'Sci-Fi & Speculative', fa: 'کلاسیک مدرن'),
      tag: LocalizedText(en: 'First Edition', fa: 'نسخه اول'),
      description: LocalizedText(
        en: 'Sylvia Plath’s landmark novel chronicling Esther Greenwood’s summer in New York and search for authentic voice.',
        fa: 'رمان ماندگار سیلویا پلات درباره زیست درونی استر گرین‌وود و جست‌وجوی معنای خویش.',
      ),
      curatorNote: LocalizedText(
        en: 'The 1963 Heinemann facsimile preserved in archival resolution.',
        fa: 'چاپ عکسی نسخه نایاب ۱۹۶۳ هاینمن نگهداری‌شده در بایگانی دیجیتال کتابخانه.',
      ),
      quote: LocalizedText(
        en: 'I took a deep breath and listened to the old brag of my heart: I am, I am, I am.',
        fa: 'نَفَسی عمیق کشیدم و به طنین مغرورانه قلب کهنه‌ام گوش سپردم: من هستم، من هستم، من هستم.',
      ),
      publisher: LocalizedText(
        en: 'Heinemann First Edition',
        fa: 'هاینمن نسخه اول',
      ),
      language: LocalizedText(en: 'English', fa: 'فارسی / انگلیسی'),
      format: 'hardcover',
      favoriteCategory: 'Rare First Editions',
      rating: '4.7',
      reviews: '19.5k',
      coverUrl: 'https://images.unsplash.com/photo-1497633762265-9d179a990aa6?w=400',
      pages: '244',
      year: '1963',
      isbn: '978-0060837020',
      fileSize: '7.1 MB EPUB',
      shelf: 'Vault III • Heinemann Archives',
      fallbackGradient: [Color(0xFF1F5359), Color(0xFF0E2A2E)],
    ),
  ];

  static const List<DisciplineItem> disciplines = [
    DisciplineItem(
      id: 'literary-fiction',
      name: LocalizedText(en: 'Literary Fiction', fa: 'ادبیات داستانی'),
      works: LocalizedText(en: '18,400 works', fa: '۱۸٬۴۰۰ اثر'),
      filterGenre: 'Literary Fiction',
      assetIcon: 'assets/images/litrary.png',
      fallbackIcon: Icons.auto_stories_outlined,
    ),
    DisciplineItem(
      id: 'philosophy-ethics',
      name: LocalizedText(en: 'Philosophy & Ethics', fa: 'فلسفه و اخلاق'),
      works: LocalizedText(en: '12,150 works', fa: '۱۲٬۱۵۰ اثر'),
      filterGenre: 'Philosophy',
      assetIcon: 'assets/images/philosophy.png',
      fallbackIcon: Icons.psychology_outlined,
    ),
    DisciplineItem(
      id: 'historical-chronicles',
      name: LocalizedText(en: 'Historical Chronicles', fa: 'وقایع‌نگاری تاریخی'),
      works: LocalizedText(en: '15,800 works', fa: '۱۵٬۸۰۰ اثر'),
      filterGenre: 'Gothic Mystery',
      assetIcon: 'assets/images/historical.png',
      fallbackIcon: Icons.account_balance_outlined,
    ),
    DisciplineItem(
      id: 'speculative-scifi',
      name: LocalizedText(en: 'Dark Academia & Spec.', fa: 'آکادمی تاریک و نظری'),
      works: LocalizedText(en: '9,420 works', fa: '۹٬۴۲۰ اثر'),
      filterGenre: 'Dark Academia',
      assetIcon: 'assets/images/sci-fi.png',
      fallbackIcon: Icons.rocket_launch_outlined,
    ),
    DisciplineItem(
      id: 'classics-poetry',
      name: LocalizedText(en: 'Classics & Poetry', fa: 'کلاسیک و شعر'),
      works: LocalizedText(en: '21,050 works', fa: '۲۱٬۰۵۰ اثر'),
      filterGenre: 'All Genres',
      assetIcon: 'assets/images/poetry.png',
      fallbackIcon: Icons.history_edu_outlined,
    ),
    DisciplineItem(
      id: 'art-architecture',
      name: LocalizedText(en: 'Art & Architecture', fa: 'هنر و معماری'),
      works: LocalizedText(en: '7,300 works', fa: '۷٬۳۰۰ اثر'),
      filterGenre: 'All Genres',
      assetIcon: 'assets/images/art.png',
      fallbackIcon: Icons.palette_outlined,
    ),
  ];

  static const List<CuratorAuthor> homeCurators = [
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
      country: LocalizedText(en: 'United Kingdom', fa: 'بریتانیا'),
      region: 'Europe',
      categories: ['Modernist'],
      works: 18,
      followers: 12400,
      born: 1882,
      died: 1941,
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
      country: LocalizedText(en: 'Argentina', fa: 'آرژانتین'),
      region: 'Latin America',
      categories: ['Philosophy'],
      works: 24,
      followers: 15800,
      born: 1899,
      died: 1986,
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
      country: LocalizedText(en: 'Colombia', fa: 'کلمبیا'),
      region: 'Latin America',
      categories: ['Magical Realism'],
      works: 14,
      followers: 21300,
      born: 1927,
      died: 2014,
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
      country: LocalizedText(en: 'Italy', fa: 'ایتالیا'),
      region: 'Europe',
      categories: ['Philosophy'],
      works: 16,
      followers: 9700,
      born: 1932,
      died: 2016,
      assetImage: 'assets/images/umberto-eco.png',
    ),
  ];

  static final List<CuratorAuthor> allAuthors = [
    ...homeCurators,
    const CuratorAuthor(
      id: 'jalal-ad-din-rumi',
      name: LocalizedText(
        en: 'Jalāl ad-Dīn Rumi',
        fa: 'جلال‌الدین محمد بلخی (مولانا)',
      ),
      role: LocalizedText(
        en: 'Mystic Poet of Balkh',
        fa: 'عارف و شاعر بزرگ بلخ',
      ),
      description: LocalizedText(
        en: 'Thirteenth-century Persian poet whose Masnavi and ghazals shaped the language of mystical love.',
        fa: 'شاعر و عارف قرن هفتم هجری که مثنوی معنوی و غزلیات شمس او زبان عشق و عرفان را دگرگون ساخت.',
      ),
      worksCount: LocalizedText(en: '6 Works Preserved', fa: '۶ اثر در بایگانی'),
      country: LocalizedText(
        en: 'Persia / Afghanistan',
        fa: 'بلخ / افغانستان و خراسان کهن',
      ),
      region: 'Persian & Afghan',
      categories: ['Poetry & Drama', 'Philosophy'],
      works: 6,
      followers: 26800,
      born: 1207,
      died: 1273,
      avatarTint: Color(0xFF0E6760),
    ),
    const CuratorAuthor(
      id: 'haruki-murakami',
      name: LocalizedText(en: 'Haruki Murakami', fa: 'هاروکی موراکامی'),
      role: LocalizedText(
        en: 'Contemporary Fabulist',
        fa: 'داستان‌پرداز معاصر ژاپن',
      ),
      description: LocalizedText(
        en: 'Blends dreamlike surrealism with quiet, melancholy modern life.',
        fa: 'پیونددهنده سوررئالیسم رویاگونه با تنهایی و مالیخولیای زندگی مدرن شهری.',
      ),
      worksCount: LocalizedText(en: '15 Works Preserved', fa: '۱۵ اثر در بایگانی'),
      country: LocalizedText(en: 'Japan', fa: 'ژاپن'),
      region: 'Asia',
      categories: ['Contemporary', 'Magical Realism'],
      works: 15,
      followers: 24900,
      born: 1949,
      avatarTint: Color(0xFF1F5359),
    ),
    const CuratorAuthor(
      id: 'marcus-aurelius',
      name: LocalizedText(en: 'Marcus Aurelius', fa: 'مارکوس اورلیوس'),
      role: LocalizedText(
        en: 'Stoic Emperor-Philosopher',
        fa: 'امپراتور و فیلسوف رواقی',
      ),
      description: LocalizedText(
        en: 'His private Meditations remain a touchstone of Stoic practice and self-governance.',
        fa: 'تأملات شخصی او مرجع جاودانه فلسفه رواقی، تسلط بر نفس و زندگی اخلاقی است.',
      ),
      worksCount: LocalizedText(en: '1 Work Preserved', fa: '۱ اثر در بایگانی'),
      country: LocalizedText(en: 'Roman Empire', fa: 'امپراتوری روم'),
      region: 'Classical World',
      categories: ['Philosophy'],
      works: 1,
      followers: 22700,
      born: 121,
      died: 180,
      avatarTint: Color(0xFF473759),
    ),
    const CuratorAuthor(
      id: 'khaled-hosseini',
      name: LocalizedText(en: 'Khaled Hosseini', fa: 'خالد حسینی'),
      role: LocalizedText(
        en: 'Voice of Afghan Diaspora',
        fa: 'نویسنده نامدار افغانستانی',
      ),
      description: LocalizedText(
        en: 'Novelist whose stories trace friendship, exile and redemption across Afghanistan and beyond.',
        fa: 'رمان‌نویسی که داستان‌هایش دوستی، تبعید، رنج و رستگاری در افغانستان را با لطافت بازگو می‌کند.',
      ),
      worksCount: LocalizedText(en: '4 Works Preserved', fa: '۴ اثر در بایگانی'),
      country: LocalizedText(
        en: 'Afghanistan / USA',
        fa: 'افغانستان / ایالات متحده',
      ),
      region: 'Persian & Afghan',
      categories: ['Contemporary'],
      works: 4,
      followers: 18200,
      born: 1965,
      avatarTint: Color(0xFF8C5E2A),
    ),
    const CuratorAuthor(
      id: 'italo-calvino',
      name: LocalizedText(en: 'Italo Calvino', fa: 'ایتالو کالوینو'),
      role: LocalizedText(
        en: 'Architect of Invisible Worlds',
        fa: 'معمار جهان‌های نامرئی',
      ),
      description: LocalizedText(
        en: 'Fused folklore, combinatorics, and playful structure into luminous experimental fiction.',
        fa: 'پیونددهنده فولکلور و فرم‌های بازیگوش در داستان‌های تجربی درخشان.',
      ),
      worksCount: LocalizedText(en: '12 Works Preserved', fa: '۱۲ اثر در بایگانی'),
      country: LocalizedText(en: 'Italy', fa: 'ایتالیا'),
      region: 'Europe',
      categories: ['Philosophy'],
      works: 12,
      followers: 11200,
      born: 1923,
      died: 1985,
      avatarTint: Color(0xFF274A68),
    ),
    const CuratorAuthor(
      id: 'sylvia-plath',
      name: LocalizedText(en: 'Sylvia Plath', fa: 'سیلویا پلات'),
      role: LocalizedText(
        en: 'Confessional Poet',
        fa: 'شاعر اعترافی برجسته',
      ),
      description: LocalizedText(
        en: 'Wrote searing, precise verse and a landmark novel of interior life.',
        fa: 'سراینده شعرهایی گیرا و دقیق و آفریننده رمانی ماندگار درباره زیست درونی.',
      ),
      worksCount: LocalizedText(en: '7 Works Preserved', fa: '۷ اثر در بایگانی'),
      country: LocalizedText(en: 'United States', fa: 'ایالات متحده'),
      region: 'North America',
      categories: ['Poetry & Drama'],
      works: 7,
      followers: 17600,
      born: 1932,
      died: 1963,
      avatarTint: Color(0xFF6B2D38),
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
