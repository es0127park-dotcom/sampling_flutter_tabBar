import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_tabbar/src/app.dart';

void main() {
  testWidgets('shows the three top tabs', (WidgetTester tester) async {
    await tester.pumpWidget(const TabBarLabApp());

    expect(find.text('TabBar Lab'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Explore'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
  });

  testWidgets('keeps explore search text after switching tabs', (WidgetTester tester) async {
    await tester.pumpWidget(const TabBarLabApp());

    await tester.tap(find.text('Explore'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).first, 'travel');
    await tester.pumpAndSettle();

    expect(find.text('travel'), findsOneWidget);

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Explore'));
    await tester.pumpAndSettle();

    expect(find.text('travel'), findsOneWidget);
  });
}
