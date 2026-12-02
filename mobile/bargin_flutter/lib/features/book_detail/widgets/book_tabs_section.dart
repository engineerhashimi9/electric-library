import 'package:flutter/material.dart';
import '../../../core/l10n/bargin_strings.dart';
import '../../../core/theme/bargin_theme.dart';
import '../../../data/models/book_item.dart';
import '../../../shared/widgets/sanctuary_cards.dart';

/// Segmented Overview / Specifications / Reflections tabbed pane for Book Detail.
class BookTabsSection extends StatelessWidget {
  final BookItem book;
  final BarginStrings strings;
  final int activeTab;
  final ValueChanged<int> onTabChanged;

  const BookTabsSection({
    super.key,
    required this.book,
    required this.strings,
    required this.activeTab,
    required this.onTabChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: BarginColors.bgSecondary,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: BarginColors.borderColor),
          ),
          child: Row(
            children: [
              _TabPill(
                label: strings.overviewTab,
                active: activeTab == 0,
                onTap: () => onTabChanged(0),
              ),
              _TabPill(
                label: strings.specsTab,
                active: activeTab == 1,
                onTap: () => onTabChanged(1),
              ),
              _TabPill(
                label: strings.reviewsTab,
                active: activeTab == 2,
                onTap: () => onTabChanged(2),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        if (activeTab == 0)
          _OverviewTab(book: book, strings: strings)
        else if (activeTab == 1)
          _SpecificationsTab(book: book, strings: strings)
        else
          _ReflectionsTab(isFa: strings.isFa),
      ],
    );
  }
}

class _OverviewTab extends StatelessWidget {
  final BookItem book;
  final BarginStrings strings;

  const _OverviewTab({required this.book, required this.strings});

  @override
  Widget build(BuildContext context) {
    final isFa = strings.isFa;
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: BarginColors.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            book.description.get(isFa),
            style: const TextStyle(
              fontSize: 13.8,
              color: BarginColors.textPrimary,
              height: 1.65,
            ),
          ),
          const SizedBox(height: 16),
          DarkSanctuaryCard(
            padding: const EdgeInsets.all(16),
            borderRadius: 16,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  strings.notableExcerptLabel,
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.9,
                    color: BarginColors.mintGlow,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '“${book.quote.get(isFa)}”',
                  style: BarginTheme.editorialStyle(
                    isFa,
                    fontSize: 15.5,
                    fontWeight: FontWeight.w600,
                    fontStyle: FontStyle.italic,
                    color: Colors.white,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: BarginColors.bgSecondary,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: BarginColors.borderColor),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  strings.curatorNoteLabel,
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.8,
                    color: BarginColors.primary,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  book.curatorNote.get(isFa),
                  style: const TextStyle(
                    fontSize: 13,
                    color: BarginColors.textSecondary,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SpecificationsTab extends StatelessWidget {
  final BookItem book;
  final BarginStrings strings;

  const _SpecificationsTab({required this.book, required this.strings});

  @override
  Widget build(BuildContext context) {
    final isFa = strings.isFa;
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: BarginColors.borderColor),
      ),
      child: Column(
        children: [
          _SpecRow(label: strings.isbnLabel, value: book.isbn),
          _SpecRow(label: strings.publishedLabel, value: book.year),
          _SpecRow(label: strings.pagesLabel, value: '${book.pages} pp'),
          _SpecRow(
            label: strings.formatLabel,
            value: book.format.toUpperCase(),
          ),
          _SpecRow(
            label: strings.languageLabel,
            value: book.language.get(isFa),
          ),
          _SpecRow(
            label: strings.publisherLabel,
            value: book.publisher.get(isFa),
          ),
          _SpecRow(label: strings.shelfLabel, value: book.shelf),
          _SpecRow(
            label: strings.fileSizeLabel,
            value: book.fileSize,
            isLast: true,
          ),
        ],
      ),
    );
  }
}

class _ReflectionsTab extends StatelessWidget {
  final bool isFa;

  const _ReflectionsTab({required this.isFa});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: BarginColors.borderColor),
      ),
      child: Column(
        children: [
          _ReflectionTile(
            scholar: isFa ? 'دکتر سارا احمدی' : 'Dr. Sara Ahmadi',
            note: isFa
                ? 'نسخه بایگانی با حاشیه‌نویسی‌های دقیق و خوانایی بسیار عالی برای پژوهش‌های دانشگاهی.'
                : 'Impeccable archival fidelity with deeply thoughtful marginalia and crisp typography.',
            rating: '5.0',
          ),
          const Divider(height: 22, color: BarginColors.borderLight),
          _ReflectionTile(
            scholar: isFa ? 'الیاس رحیمی' : 'Elias Rahimi',
            note: isFa
                ? 'ترجمه و همگام‌سازی متن بین دستگاه‌ها تجربه‌ای بی‌نظیر فراهم می‌کند.'
                : 'Seamless translation apparatus and synchronized annotations across devices.',
            rating: '4.8',
          ),
        ],
      ),
    );
  }
}

class _TabPill extends StatelessWidget {
  final String label;
  final bool active;
  final VoidCallback onTap;

  const _TabPill({
    required this.label,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(vertical: 9),
          decoration: BoxDecoration(
            color: active ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
            boxShadow: active ? BarginTheme.softShadow : null,
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 12,
              fontWeight: active ? FontWeight.w800 : FontWeight.w600,
              color: active ? BarginColors.primary : BarginColors.textSecondary,
            ),
          ),
        ),
      ),
    );
  }
}

class _SpecRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isLast;

  const _SpecRow({
    required this.label,
    required this.value,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        border: isLast
            ? null
            : const Border(bottom: BorderSide(color: BarginColors.borderLight)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 4,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: BarginColors.textMuted,
              ),
            ),
          ),
          Expanded(
            flex: 6,
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
                color: BarginColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ReflectionTile extends StatelessWidget {
  final String scholar;
  final String note;
  final String rating;

  const _ReflectionTile({
    required this.scholar,
    required this.note,
    required this.rating,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              scholar,
              style: const TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w800,
                color: BarginColors.primary,
              ),
            ),
            Row(
              children: [
                const Icon(
                  Icons.star_rounded,
                  size: 14,
                  color: BarginColors.accentGold,
                ),
                const SizedBox(width: 3),
                Text(
                  rating,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          note,
          style: const TextStyle(
            fontSize: 12.5,
            color: BarginColors.textSecondary,
            height: 1.5,
          ),
        ),
      ],
    );
  }
}
