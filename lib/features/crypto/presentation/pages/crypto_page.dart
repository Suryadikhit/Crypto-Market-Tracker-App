import 'package:crypto_market_tracker_app/features/crypto/presentation/cubit/crypto_cubit.dart';
import 'package:crypto_market_tracker_app/features/crypto/presentation/widgets/crypto_tile.dart';
import 'package:crypto_market_tracker_app/features/crypto/presentation/widgets/loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CryptoPage extends StatelessWidget {
  const CryptoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: const Text('Crypto Tracker'),
      ),
      body: BlocBuilder<CryptoCubit, CryptoState>(
        builder: (context, state) {
          if (state is CryptoLoading) {
            return const LoadingWidget();
          } else if (state is CryptoLoaded) {
            return RefreshIndicator(
              onRefresh: () =>
                  context.read<CryptoCubit>().fetchCryptos(),
              child: ListView.builder(
                itemCount: state.cryptos.length,
                itemBuilder: (context, index) =>
                    CryptoTile(crypto: state.cryptos[index]),
              ),
            );
          } else if (state is CryptoError) {
            return Center(child: Text(state.message));
          }
          return const SizedBox();
        },
      ),
    );
  }
}
