import 'package:bloc_test/bloc_test.dart';
import 'package:crypto_market_tracker_app/core/error/failures.dart';
import 'package:crypto_market_tracker_app/core/usecases/usecase.dart';
import 'package:crypto_market_tracker_app/features/crypto/domain/entities/crypto.dart';
import 'package:crypto_market_tracker_app/features/crypto/domain/usecases/get_crypto_list.dart';
import 'package:crypto_market_tracker_app/features/crypto/presentation/cubit/crypto_cubit.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

// Mock class for the use case
class MockGetCryptoList extends Mock implements GetCryptoList {}

void main() {
  late CryptoCubit cubit;
  late MockGetCryptoList mockGetCryptoList;

  // Needed for mocktail to use NoParams as an argument
  setUpAll(() {
    registerFallbackValue(NoParams());
  });

  setUp(() {
    mockGetCryptoList = MockGetCryptoList();
    cubit = CryptoCubit(getCryptoList: mockGetCryptoList);
  });

  // Sample crypto list
  final tCryptos = [
    const Crypto(
      id: 'btc',
      name: 'Bitcoin',
      symbol: 'btc',
      image: 'btc.png',
      currentPrice: 60000,
    )
  ];

  // Initial state test
  test('initial state should be CryptoInitial', () {
    expect(cubit.state, CryptoInitial());
  });

  // Success case
  blocTest<CryptoCubit, CryptoState>(
    'emits [CryptoLoading, CryptoLoaded] when data is fetched successfully',
    build: () {
      when(() => mockGetCryptoList(any()))
          .thenAnswer((_) async => Right(tCryptos));
      return cubit;
    },
    act: (cubit) => cubit.fetchCryptos(),
    expect: () => [
      CryptoLoading(),
      CryptoLoaded(tCryptos),
    ],
  );

  // Failure case
  blocTest<CryptoCubit, CryptoState>(
    'emits [CryptoLoading, CryptoError] when fetching fails',
    build: () {
      when(() => mockGetCryptoList(any()))
          .thenAnswer((_) async => Left(ServerFailure()));
      return cubit;
    },
    act: (cubit) => cubit.fetchCryptos(),
    expect: () => [
      CryptoLoading(),
      const CryptoError('Failed to load cryptocurrencies'),
    ],
  );
}
