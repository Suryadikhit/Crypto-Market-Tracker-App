import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'features/crypto/presentation/pages/crypto_page.dart';
import 'features/crypto/presentation/cubit/crypto_cubit.dart';
import 'injection_container.dart' as di;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => di.sl<CryptoCubit>()..fetchCryptos(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Crypto Tracker',
        theme: ThemeData(
          useMaterial3: true,
          brightness: Brightness.dark,
          primarySwatch: Colors.deepPurple,
        ),
        home: const CryptoPage(),
      ),
    );
  }
}
