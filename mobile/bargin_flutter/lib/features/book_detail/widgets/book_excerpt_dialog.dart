import 'package:flutter/material.dart';
import '../../../core/l10n/bargin_strings.dart';
import '../../../core/theme/bargin_theme.dart';
import '../../../data/models/book_item.dart';

/// Displays an inline archival reading dialog with the volume's memorable quote and synopsis.
Future<void> showBookExcerptDialog(
  BuildContext context, {
  required BookItem book,
  required BarginStrings strings,
}) {
  final isFa = strings.isFa;
  return showDialog<void>(
    context: context,
    builder: (ctx) => AlertDialog(
      backgroundColor: BarginColors.bgPrimary,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      title: Text(
        book.title.get(isFa),
        style: BarginTheme.editorialStyle(
          isFa,
          fontSize: 19,
          fontWeight: FontWeight.w800,
          color: BarginColors.primary,
        ),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: BarginColors.bgSecondary,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: BarginColors.borderColor),
            ),
            child: Text(
              '“${book.quote.get(isFa)}”',
              style: BarginTheme.editorialStyle(
                isFa,
                fontSize: 15,
                fontWeight: FontWeight.w600,
                fontStyle: FontStyle.italic,
                color: BarginColors.textPrimary,
                height: 1.5,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            book.description.get(isFa),
            style: const TextStyle(
              fontSize: 13,
              color: BarginColors.textSecondary,
              height: 1.55,
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(),
          child: Text(strings.pick('Close', 'بستن')),
        ),
      ],
    ),
  );
}
