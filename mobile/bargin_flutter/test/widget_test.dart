import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:bargin_flutter/main.dart';
import 'package:bargin_flutter/widgets/home/spotlight_book_card.dart';

void main() {
  testWidgets('Bargin Home page renders all PDF sections and interactions', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const BarginApp());
    await tester.pumpAndSettle();

    // Header & Greeting
    expect(find.text('Bargin'), findsOneWidget);
    expect(find.text('Sign In'), findsOneWidget);
    expect(find.text('16'), findsOneWidget);
    expect(find.text('14'), findsOneWidget);
    expect(
      find.text('A Sanctuary for Discerning Readers & Scholarly Minds'),
      findsOneWidget,
    );

    // Curator's Spotlight
    expect(find.text("CURATOR'S SPOTLIGHT"), findsOneWidget);
    expect(find.text('The Shadow of the Wind'), findsWidgets);

    // Popular Editions
    expect(find.text('Popular Editions This Season'), findsOneWidget);

    // Scroll down to verify lower sections
    final scrollable = find.byType(Scrollable).first;
    await tester.scrollUntilVisible(
      find.text('Browse by Scholarly Discipline'),
      300,
      scrollable: scrollable,
    );
    expect(find.text('Browse by Scholarly Discipline'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Master Authors & Curators'),
      300,
      scrollable: scrollable,
    );
    expect(find.text('Master Authors & Curators'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('ENDOWED SCHOLAR ADVANTAGE'),
      300,
      scrollable: scrollable,
    );
    expect(find.text('ENDOWED SCHOLAR ADVANTAGE'), findsOneWidget);
    expect(find.text('Synchronized Marginalia'), findsOneWidget);

    // Scroll back up to SpotlightBookCard and test language toggle (English -> Dari)
    await tester.ensureVisible(find.byType(SpotlightBookCard));
    await tester.pumpAndSettle();
    await tester.tap(find.text('دری'));
    await tester.pumpAndSettle();
    expect(find.text('برگین'), findsOneWidget);

    // Switch back to English and toggle spotlight bookmark (16 -> 17)
    await tester.tap(find.text('EN'));
    await tester.pumpAndSettle();
    expect(find.text('Bargin'), findsOneWidget);

    final bookmarkButton = find.descendant(
      of: find.byType(SpotlightBookCard),
      matching: find.byIcon(Icons.bookmark_outline_rounded),
    );
    await tester.ensureVisible(bookmarkButton);
    await tester.pumpAndSettle();
    await tester.tap(bookmarkButton);
    await tester.pumpAndSettle();
    expect(find.text('17'), findsOneWidget);

    // Open spotlight detail sheet
    await tester.tap(
      find.descendant(
        of: find.byType(SpotlightBookCard),
        matching: find.text('Detail'),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text("CURATOR'S NOTE"), findsOneWidget);
  });
}
