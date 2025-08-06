import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:crypto_market_tracker_app/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Crypto App End-to-End Test', (WidgetTester tester) async {
    app.main();
    await tester.pumpAndSettle();

  
    expect(find.text('Crypto Tracker'), findsOneWidget);

   
    await tester.pumpAndSettle(const Duration(seconds: 2));

   
    final listTileFinder = find.byType(ListTile);
    expect(listTileFinder, findsWidgets);

   
    await tester.tap(listTileFinder.first);
    await tester.pumpAndSettle();

   
    final listFinder = find.byType(ListView);
    expect(listFinder, findsOneWidget);

    await tester.fling(listFinder, const Offset(0, 300), 1000); // swipe down
    await tester.pump(); // Start refresh
    await tester.pump(const Duration(seconds: 2)); // Simulate loading
    await tester.pumpAndSettle();

    expect(find.byType(ListTile), findsWidgets);
  });
}
