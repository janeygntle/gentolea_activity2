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

    expect(find.text('Enter Event Hub'), findsOneWidget);
    expect(find.text('CST Tech Fest\n2027'), findsOneWidget);
  });
}
