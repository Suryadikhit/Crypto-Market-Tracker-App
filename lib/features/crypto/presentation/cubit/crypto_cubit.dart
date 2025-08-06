import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

import '../../domain/entities/crypto.dart';
import '../../domain/usecases/get_crypto_list.dart';
import '../../../../core/usecases/usecase.dart';

part 'crypto_state.dart';

class CryptoCubit extends Cubit<CryptoState> {
  final GetCryptoList getCryptoList;

  CryptoCubit({required this.getCryptoList}) : super(CryptoInitial());

  Future<void> fetchCryptos() async {
    emit(CryptoLoading());

    final result = await getCryptoList(NoParams());

    result.fold(
      (failure) => emit(const CryptoError('Failed to load cryptocurrencies')),
      (cryptos) => emit(CryptoLoaded(cryptos)),
    );
  }
}
