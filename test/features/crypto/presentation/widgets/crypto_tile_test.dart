import 'package:crypto_market_tracker_app/features/crypto/domain/entities/crypto.dart';
import 'package:crypto_market_tracker_app/features/crypto/presentation/widgets/crypto_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
void main() {
  testWidgets('displays crypto data correctly', (WidgetTester tester) async {
    const crypto = Crypto(
      id: 'btc',
      name: 'Bitcoin',
      symbol: 'btc',
      image: 'https://assets.coingecko.com/coins/images/1/large/bitcoin.png',
      currentPrice: 65000.00,
    );

    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: CryptoTile(crypto: crypto),
        ),
      ),
    );

    expect(find.text('Bitcoin (BTC)'), findsOneWidget);
    expect(find.text('\$65000.00'), findsOneWidget);
    expect(find.byType(Image), findsOneWidget);
  });
}
