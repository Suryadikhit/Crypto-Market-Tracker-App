import 'package:crypto_market_tracker_app/core/error/failures.dart';
import 'package:crypto_market_tracker_app/features/crypto/domain/entities/crypto.dart';
import 'package:dartz/dartz.dart';


abstract class CryptoRepository {
  Future<Either<Failure, List<Crypto>>> getCryptoList();
}
