import 'package:crypto_market_tracker_app/core/error/exceptions.dart';
import 'package:crypto_market_tracker_app/core/error/failures.dart';
import 'package:crypto_market_tracker_app/features/crypto/data/datasources/crypto_remote_data_source.dart';
import 'package:crypto_market_tracker_app/features/crypto/data/models/crypto_model.dart';
import 'package:crypto_market_tracker_app/features/crypto/data/repositories/crypto_repository_impl.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:dartz/dartz.dart';


class MockCryptoRemoteDataSource extends Mock implements CryptoRemoteDataSource {}

void main() {
  late CryptoRepositoryImpl repository;
  late MockCryptoRemoteDataSource mockRemoteDataSource;

  setUp(() {
    mockRemoteDataSource = MockCryptoRemoteDataSource();
    repository = CryptoRepositoryImpl(remoteDataSource: mockRemoteDataSource);
  });

  const tCryptoModel = CryptoModel(
    id: 'bitcoin',
    name: 'Bitcoin',
    symbol: 'btc',
    image: 'btc.png',
    currentPrice: 60000,
  );

  final tCryptoList = [tCryptoModel];

  group('getCryptoList', () {
    test('should return Right(List<Crypto>) when remote call is successful', () async {
      // arrange
      when(() => mockRemoteDataSource.getCryptoList())
          .thenAnswer((_) async => tCryptoList);

      // act
      final result = await repository.getCryptoList();

      // assert
      expect(result, Right(tCryptoList));
      verify(() => mockRemoteDataSource.getCryptoList()).called(1);
    });

    test('should return Left(ServerFailure) when remote throws ServerException', () async {
      // arrange
      when(() => mockRemoteDataSource.getCryptoList())
          .thenThrow(ServerException());

      // act
      final result = await repository.getCryptoList();

      // assert
      expect(result, Left(ServerFailure()));
      verify(() => mockRemoteDataSource.getCryptoList()).called(1);
    });
  });
}
