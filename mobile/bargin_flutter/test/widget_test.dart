import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:bargin_flutter/main.dart';
import 'package:bargin_flutter/shared/widgets/bargin_bottom_nav.dart';
import 'package:bargin_flutter/features/home/widgets/spotlight_book_card.dart';

void main() {
  testWidgets(
    'Bargin app renders Home, Explore, Favorites, Authors, Book Detail, Auth, and EN/FA fonts',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(const BarginApp());
      await tester.pumpAndSettle();

      // 1. Home page checks
      expect(find.text('Bargin'), findsOneWidget);
      expect(find.text('Sign In'), findsOneWidget);
      expect(find.text('16'), findsOneWidget);
      expect(find.text('14'), findsOneWidget);
      expect(
        find.text('A Sanctuary for Discerning Readers & Scholarly Minds'),
        findsOneWidget,
      );
      expect(find.text("CURATOR'S SPOTLIGHT"), findsOneWidget);
      expect(find.text('The Shadow of the Wind'), findsWidgets);

      // 2. Toggle Dari / Farsi (Vazirmatn RTL) and back to English (Manrope/PlayfairDisplay)
      await tester.tap(find.text('دری'));
      await tester.pumpAndSettle();
      expect(find.text('برگین'), findsOneWidget);

      await tester.tap(find.text('EN'));
      await tester.pumpAndSettle();
      expect(find.text('Bargin'), findsOneWidget);

      // 3. Navigate to Explore tab
      await tester.tap(
        find.descendant(
          of: find.byType(BarginBottomNav),
          matching: find.text('Explore'),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Curated Archival Catalog'), findsOneWidget);

      // 4. Navigate to Favorites tab
      await tester.tap(
        find.descendant(
          of: find.byType(BarginBottomNav),
          matching: find.text('Favorites'),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Curated Favorites'), findsOneWidget);
      expect(find.text('FAVORITED QUOTATION'), findsOneWidget);

      // 5. Navigate to Authors tab
      await tester.tap(
        find.descendant(
          of: find.byType(BarginBottomNav),
          matching: find.text('Authors'),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('CANON OF AUTHORS'), findsOneWidget);
      expect(find.text('Following 3'), findsOneWidget);

      // 6. Return Home and open Book Detail page from Spotlight
      await tester.tap(
        find.descendant(
          of: find.byType(BarginBottomNav),
          matching: find.text('Home'),
        ),
      );
      await tester.pumpAndSettle();

      final detailFinder = find.descendant(
        of: find.byType(SpotlightBookCard),
        matching: find.text('Detail'),
      );
      await tester.ensureVisible(detailFinder);
      await tester.pumpAndSettle();
      await tester.tap(detailFinder);
      await tester.pumpAndSettle();
      expect(find.text('Borrow Book'), findsOneWidget);
      expect(find.text('Specifications'), findsOneWidget);

      // Go back to Home and open Sign In page
      await tester.tap(find.byIcon(Icons.arrow_back_rounded));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Sign In'));
      await tester.pumpAndSettle();
      expect(find.text('MEMBER ACCESS DESK'), findsOneWidget);
      expect(find.text('Enter Library'), findsOneWidget);

      await tester.tap(find.text('Request Membership'));
      await tester.pumpAndSettle();
      expect(find.text('FELLOWSHIP REGISTRATION'), findsOneWidget);
      expect(find.text('Create Sanctuary Account'), findsOneWidget);
    },
  );
}
