import 'package:flutter/material.dart';
import '../../core/l10n/bargin_strings.dart';
import '../../core/theme/bargin_theme.dart';
import '../../data/models/book_item.dart';
import 'bargin_search_field.dart';
import 'book_cover_art.dart';

/// Opens the interactive quick-search bottom sheet across all catalog books.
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
                  BarginSearchField(
                    autofocus: true,
                    hintText: strings.searchHint,
                    onChanged: (v) => setModalState(() => query = v),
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
