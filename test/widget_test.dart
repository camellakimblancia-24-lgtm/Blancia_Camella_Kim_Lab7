import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:blancia_camellakim_lab7/main.dart';

void main() {
  testWidgets('category screen shows the store categories in a grid', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: CategoryGridScreen()));

    expect(find.text('Categories'), findsOneWidget);
    expect(find.text('Electronics'), findsOneWidget);
    expect(find.text('Sportswear'), findsOneWidget);
    expect(find.text('Stationery'), findsOneWidget);
  });

  testWidgets('tapping a category opens the filtered product list', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: CategoryGridScreen()));

    await tester.tap(find.text('Electronics'));
    await tester.pumpAndSettle();

    expect(find.text('Electronics'), findsWidgets);
    expect(find.text('Wireless Mouse'), findsOneWidget);
    expect(find.text('Bluetooth Speaker'), findsOneWidget);

    await tester.tap(find.text('Wireless Mouse'));
    await tester.pumpAndSettle();

    expect(find.text('Product Details'), findsOneWidget);
    expect(find.text('Price: ₱999.00'), findsOneWidget);
  });

  testWidgets('profile action opens the profile screen', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: CategoryGridScreen()));

    await tester.tap(find.byIcon(Icons.person));
    await tester.pumpAndSettle();

    expect(find.text('Profile'), findsOneWidget);
    expect(find.text('Camella Kim Blancia'), findsOneWidget);
  });
}
