// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:gentolea_activity2/main.dart';

void main() {
  testWidgets('App opens on the welcome screen', (WidgetTester tester) async {
    await tester.pumpWidget(const CSTTechFest());
    await tester.pump();

    expect(find.text('Join now'), findsOneWidget);
    expect(find.text('CST TECH FEST\n2027'), findsOneWidget);
  });

  testWidgets('Home screen has an image slot and filters the schedule', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const CSTTechFest());
    await tester.tap(find.text('Join now'));
    await tester.pumpAndSettle();

    expect(find.text('FEATURED EVENT'), findsOneWidget);
    expect(find.text('CST Tech Fest 2027'), findsOneWidget);
    expect(find.text('Opening Keynote: Future of Computing'), findsOneWidget);
    expect(find.text('AI, Data Science & Cyber Defense Panel'), findsOneWidget);

    await tester.ensureVisible(find.text('Afternoon'));
    await tester.tap(find.text('Afternoon'));
    await tester.pumpAndSettle();

    expect(find.text('AI, Data Science & Cyber Defense Panel'), findsOneWidget);
    expect(find.text('Opening Keynote: Future of Computing'), findsNothing);
  });

  testWidgets('Registration form no longer offers an e-certificate', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const CSTTechFest());
    await tester.tap(find.text('Join now'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Proceed to Registration'));
    await tester.tap(find.text('Proceed to Registration'));
    await tester.pumpAndSettle();

    expect(find.text('Year and Section'), findsOneWidget);
    expect(find.textContaining('Certificate'), findsNothing);
  });
}
