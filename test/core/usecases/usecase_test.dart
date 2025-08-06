import 'package:crypto_market_tracker_app/core/error/failures.dart';
import 'package:crypto_market_tracker_app/core/usecases/usecase.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:dartz/dartz.dart';


class TestUseCase extends UseCase<String, NoParams> {
  @override
  Future<Either<Failure, String>> call(NoParams params) async {
    return const Right('Test Result');
  }
}

void main() {
  late TestUseCase useCase;

  setUp(() {
    useCase = TestUseCase();
  });

  test('should return expected result', () async {
    final result = await useCase(NoParams());

    expect(result, const Right('Test Result'));
  });
}
