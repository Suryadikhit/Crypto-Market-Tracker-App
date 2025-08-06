import 'package:crypto_market_tracker_app/core/error/exceptions.dart';
import 'package:crypto_market_tracker_app/core/error/failures.dart';
import 'package:crypto_market_tracker_app/features/crypto/data/datasources/crypto_remote_data_source.dart';
import 'package:crypto_market_tracker_app/features/crypto/domain/entities/crypto.dart';
import 'package:crypto_market_tracker_app/features/crypto/domain/repositories/crypto_repository.dart';
import 'package:dartz/dartz.dart';


class CryptoRepositoryImpl implements CryptoRepository {
  final CryptoRemoteDataSource remoteDataSource;

  CryptoRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<Crypto>>> getCryptoList() async {
    try {
      final remoteCryptos = await remoteDataSource.getCryptoList();
      return Right(remoteCryptos);
    } on ServerException {
      return Left(ServerFailure());
    }
  }
}
