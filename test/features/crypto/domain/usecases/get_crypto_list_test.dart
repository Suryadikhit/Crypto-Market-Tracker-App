
import 'package:crypto_market_tracker_app/core/usecases/usecase.dart';
import 'package:crypto_market_tracker_app/features/crypto/domain/entities/crypto.dart';
import 'package:crypto_market_tracker_app/features/crypto/domain/repositories/crypto_repository.dart';
import 'package:crypto_market_tracker_app/features/crypto/domain/usecases/get_crypto_list.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockCryptoRepository extends Mock implements CryptoRepository {}

void main() {
  late GetCryptoList usecase;
  late MockCryptoRepository mockRepository;

  setUp(() {
    mockRepository = MockCryptoRepository();
    usecase = GetCryptoList(mockRepository);
  });

  final tCryptoList = [
    const Crypto(
      id: 'bitcoin',
      name: 'Bitcoin',
      symbol: 'btc',
      image: 'image_url',
      currentPrice: 50000,
    ),
  ];

  test('should get list of cryptos from the repository', () async {
    // arrange
    when(() => mockRepository.getCryptoList())
        .thenAnswer((_) async => Right(tCryptoList));

    // act
    final result = await usecase(NoParams());

    // assert
    expect(result, Right(tCryptoList));
    verify(() => mockRepository.getCryptoList()).called(1);
    verifyNoMoreInteractions(mockRepository);
  });
}
