import 'package:crypto_market_tracker_app/features/crypto/domain/entities/crypto.dart';
import 'package:crypto_market_tracker_app/features/crypto/domain/repositories/crypto_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:dartz/dartz.dart';


class MockCryptoRepository extends Mock implements CryptoRepository {}

void main() {
  late MockCryptoRepository repository;

  setUp(() {
    repository = MockCryptoRepository();
  });

  test('should mock getCryptoList and return expected data', () async {
    // arrange
    final tCryptoList = [
      const Crypto(
        id: 'btc',
        name: 'Bitcoin',
        symbol: 'btc',
        image: 'btc.png',
        currentPrice: 60000,
      )
    ];

    when(() => repository.getCryptoList())
        .thenAnswer((_) async => Right(tCryptoList));

    // act
    final result = await repository.getCryptoList();

    // assert
    expect(result, Right(tCryptoList));
    verify(() => repository.getCryptoList()).called(1);
  });
}
