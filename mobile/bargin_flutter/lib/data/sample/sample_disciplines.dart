import 'package:flutter/material.dart';
import '../models/models.dart';

const List<DisciplineItem> disciplinesData = [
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

const List<ScholarBenefit> scholarBenefitsData = [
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
