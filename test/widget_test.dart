import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:blancia_camellakim_lab7/main.dart';

void main() {
  testWidgets('playlist screen shows the workout music header and song list', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: PlaylistScreen()));

    expect(find.text('Playlist'), findsOneWidget);
    expect(find.text('Workout Music'), findsOneWidget);
    expect(find.text('Shape Of You'), findsOneWidget);
    expect(find.text('Let It Happen'), findsWidgets);
  });

  testWidgets('tapping a song opens the now playing screen with the selected title',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: PlaylistScreen()));

    await tester.tap(find.text('Shape Of You'));
    await tester.pumpAndSettle();

    expect(find.text('Now Playing'), findsOneWidget);
    expect(find.text('Playing: Shape Of You'), findsOneWidget);

    await tester.tap(find.text('Stop and Go Back'));
    await tester.pumpAndSettle();

    expect(find.text('Playlist'), findsOneWidget);
  });
}
