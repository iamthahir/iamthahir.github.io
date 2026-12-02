import 'package:thahir_portfolio/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('App builds without throwing', (WidgetTester tester) async {
    // Use a desktop-sized window; the default 800x600 test surface is
    // narrower than the layouts this site is designed for.
    tester.view.physicalSize = const Size(1920, 1080);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MyApp());
    expect(find.byType(MyApp), findsOneWidget);

    // Let the splash screen's 3-second timer fire and navigate away,
    // so no timers are left pending when the test ends.
    await tester.pump(const Duration(seconds: 4));
    await tester.pump(const Duration(seconds: 1));
  });
}
