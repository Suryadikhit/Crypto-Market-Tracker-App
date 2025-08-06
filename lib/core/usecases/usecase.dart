import 'package:crypto_market_tracker_app/core/error/failures.dart';
import 'package:dartz/dartz.dart';


/// T: return type, Params: input param type
abstract class UseCase<T, Params> {
  Future<Either<Failure, T>> call(Params params);
}

class NoParams {}
