
import 'package:crypto_market_tracker_app/features/crypto/data/datasources/crypto_remote_data_source.dart';
import 'package:crypto_market_tracker_app/features/crypto/data/repositories/crypto_repository_impl.dart';
import 'package:crypto_market_tracker_app/features/crypto/domain/repositories/crypto_repository.dart';
import 'package:crypto_market_tracker_app/features/crypto/domain/usecases/get_crypto_list.dart';
import 'package:crypto_market_tracker_app/features/crypto/presentation/cubit/crypto_cubit.dart';
import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;

final sl = GetIt.instance;

Future<void> init() async {
  // Cubit
  sl.registerFactory(() => CryptoCubit(getCryptoList: sl()));

  // UseCases
  sl.registerLazySingleton(() => GetCryptoList(sl()));

  // Repository
  sl.registerLazySingleton<CryptoRepository>(
    () => CryptoRepositoryImpl(remoteDataSource: sl()),
  );

  // Data Sources
  sl.registerLazySingleton<CryptoRemoteDataSource>(
    () => CryptoRemoteDataSourceImpl(client: sl()),
  );

  // External
  sl.registerLazySingleton(() => http.Client());
}
