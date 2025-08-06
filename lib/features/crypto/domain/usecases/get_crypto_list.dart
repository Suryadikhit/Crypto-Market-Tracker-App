import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/crypto.dart';
import '../repositories/crypto_repository.dart';

class GetCryptoList implements UseCase<List<Crypto>, NoParams> {
  final CryptoRepository repository;

  GetCryptoList(this.repository);

  @override
  Future<Either<Failure, List<Crypto>>> call(NoParams params) async {
    return await repository.getCryptoList();
  }
}
