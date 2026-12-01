import 'package:flutter/material.dart';
import '../../l10n/bargin_strings.dart';
import '../../models/library_models.dart';
import '../../theme/bargin_theme.dart';
import '../book_cover_art.dart';

Future<void> showBookDetailSheet(
  BuildContext context, {
  required BookItem book,
  required BarginStrings strings,
  required bool isFavorite,
  required VoidCallback onToggleFavorite,
  required VoidCallback onDownload,
}) {
  final isFa = strings.isFa;
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (ctx) {
      return StatefulBuilder(
        builder: (context, setModalState) {
          return Container(
            decoration: const BoxDecoration(
              color: BarginColors.bgPrimary,
              borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
            ),
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
            child: SafeArea(
              top: false,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: BarginColors.borderColor,
                        borderRadius: BorderRadius.circular(99),
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 86,
                        height: 126,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: BarginTheme.bookShadow,
                        ),
                        child: BookCoverArt(
                          book: book,
                          isFa: isFa,
                          borderRadius: 14,
                          compactFallback: true,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 9,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: BarginColors.bgSecondary,
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Text(
                                book.genre.get(isFa),
                                style: const TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w800,
                                  color: BarginColors.primary,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              book.title.get(isFa),
                              style: const TextStyle(
                                fontFamily: 'Georgia',
                                fontSize: 19,
                                fontWeight: FontWeight.w800,
                                color: BarginColors.textPrimary,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              book.author.get(isFa),
                              style: const TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w600,
                                color: BarginColors.textSecondary,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Wrap(
                              spacing: 8,
                              runSpacing: 6,
                              children: [
                                _MetaChip(
                                  icon: Icons.star_rounded,
                                  iconColor: BarginColors.accentGold,
                                  label: '${book.rating} (${book.reviews})',
                                ),
                                _MetaChip(
                                  icon: Icons.auto_stories_outlined,
                                  label: '${book.pages} pp',
                                ),
                                _MetaChip(
                                  icon: Icons.calendar_today_outlined,
                                  label: book.year,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Text(
                    book.description.get(isFa),
                    style: const TextStyle(
                      fontSize: 13.5,
                      color: BarginColors.textPrimary,
                      height: 1.55,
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
                            fontSize: 12.5,
                            color: BarginColors.textSecondary,
                            height: 1.45,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {
                            Navigator.of(ctx).pop();
                            onDownload();
                          },
                          icon: const Icon(Icons.download_rounded, size: 18),
                          label: Text(strings.downloadBtn),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: BarginColors.primary,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 13),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      OutlinedButton.icon(
                        onPressed: () {
                          onToggleFavorite();
                          Navigator.of(ctx).pop();
                        },
                        icon: Icon(
                          isFavorite
                              ? Icons.favorite_rounded
                              : Icons.favorite_border_rounded,
                          size: 18,
                        ),
                        label: Text(strings.navFavorites),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: BarginColors.primary,
                          side: const BorderSide(color: BarginColors.borderColor),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 13,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      );
    },
  );
}

Future<void> showQuickSearchSheet(
  BuildContext context, {
  required BarginStrings strings,
  required List<BookItem> allBooks,
  required ValueChanged<BookItem> onSelectBook,
}) {
  final isFa = strings.isFa;
  String query = '';

  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (ctx) {
      return StatefulBuilder(
        builder: (context, setModalState) {
          final lower = query.trim().toLowerCase();
          final filtered = allBooks.where((b) {
            if (lower.isEmpty) return true;
            return b.title.get(isFa).toLowerCase().contains(lower) ||
                b.author.get(isFa).toLowerCase().contains(lower) ||
                b.genre.get(isFa).toLowerCase().contains(lower);
          }).toList();

          return Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(ctx).viewInsets.bottom,
            ),
            child: Container(
              height: MediaQuery.of(ctx).size.height * 0.65,
              decoration: const BoxDecoration(
                color: BarginColors.bgPrimary,
                borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
              ),
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
              child: Column(
                children: [
                  Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: BarginColors.borderColor,
                      borderRadius: BorderRadius.circular(99),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    autofocus: true,
                    onChanged: (v) => setModalState(() => query = v),
                    decoration: InputDecoration(
                      hintText: strings.searchHint,
                      hintStyle: const TextStyle(
                        fontSize: 13.5,
                        color: BarginColors.textMuted,
                      ),
                      prefixIcon: const Icon(
                        Icons.search_rounded,
                        color: BarginColors.primary,
                      ),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide:
                            const BorderSide(color: BarginColors.borderColor),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide:
                            const BorderSide(color: BarginColors.borderColor),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: const BorderSide(
                          color: BarginColors.primaryLight,
                          width: 1.5,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Expanded(
                    child: filtered.isEmpty
                        ? Center(
                            child: Text(
                              strings.searchEmpty,
                              style: const TextStyle(
                                color: BarginColors.textSecondary,
                                fontSize: 13.5,
                              ),
                            ),
                          )
                        : ListView.separated(
                            itemCount: filtered.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: 8),
                            itemBuilder: (_, index) {
                              final book = filtered[index];
                              return ListTile(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                  side: const BorderSide(
                                    color: BarginColors.borderLight,
                                  ),
                                ),
                                tileColor: Colors.white,
                                leading: SizedBox(
                                  width: 40,
                                  height: 54,
                                  child: BookCoverArt(
                                    book: book,
                                    isFa: isFa,
                                    borderRadius: 8,
                                    compactFallback: true,
                                  ),
                                ),
                                title: Text(
                                  book.title.get(isFa),
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 14,
                                    color: BarginColors.textPrimary,
                                  ),
                                ),
                                subtitle: Text(
                                  book.author.get(isFa),
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: BarginColors.textSecondary,
                                  ),
                                ),
                                trailing: const Icon(
                                  Icons.chevron_right_rounded,
                                  color: BarginColors.primary,
                                ),
                                onTap: () {
                                  Navigator.of(ctx).pop();
                                  onSelectBook(book);
                                },
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
          );
        },
      );
    },
  );
}

Future<void> showSignInSheet(
  BuildContext context, {
  required BarginStrings strings,
  required VoidCallback onSuccess,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (ctx) {
      return Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom),
        child: Container(
          decoration: const BoxDecoration(
            color: BarginColors.bgPrimary,
            borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
          ),
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          child: SafeArea(
            top: false,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: BarginColors.borderColor,
                      borderRadius: BorderRadius.circular(99),
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                Text(
                  strings.welcomeBack,
                  style: const TextStyle(
                    fontFamily: 'Georgia',
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: BarginColors.primary,
                  ),
                ),
                const SizedBox(height: 14),
                TextField(
                  decoration: InputDecoration(
                    labelText: strings.emailLabel,
                    hintText: 'clara.vane@bargin.org',
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide:
                          const BorderSide(color: BarginColors.borderColor),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: strings.passwordLabel,
                    hintText: '••••••••',
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide:
                          const BorderSide(color: BarginColors.borderColor),
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.of(ctx).pop();
                      onSuccess();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: BarginColors.primary,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: Text(
                      strings.enterLibrary,
                      style: const TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}

class _MetaChip extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String label;

  const _MetaChip({
    required this.icon,
    this.iconColor = BarginColors.primary,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: BarginColors.borderColor),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: iconColor),
          const SizedBox(width: 4),
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: BarginColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
