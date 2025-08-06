import 'package:crypto_market_tracker_app/features/crypto/data/models/crypto_model.dart';
import 'package:crypto_market_tracker_app/features/crypto/presentation/cubit/crypto_cubit.dart';
import 'package:crypto_market_tracker_app/features/crypto/presentation/pages/crypto_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

// Mocking the CryptoCubit
class MockCryptoCubit extends Mock implements CryptoCubit {}

class FakeCryptoState extends Fake implements CryptoState {}

void main() {
  late MockCryptoCubit mockCubit;

  setUpAll(() {
    registerFallbackValue(FakeCryptoState());
  });

  setUp(() {
    mockCubit = MockCryptoCubit();
  });

  Widget createTestWidget() {
    return MaterialApp(
      home: BlocProvider<CryptoCubit>.value(
        value: mockCubit,
        child: const CryptoPage(),
      ),
    );
  }

  testWidgets('shows LoadingWidget when state is CryptoLoading',
      (tester) async {
    when(() => mockCubit.state).thenReturn(CryptoLoading());
    when(() => mockCubit.stream).thenAnswer((_) => const Stream.empty());

    await tester.pumpWidget(createTestWidget());

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('shows list of cryptos when state is CryptoLoaded', (tester) async {
  final cryptos = [
    const CryptoModel(
      id: 'btc',
      name: 'Bitcoin',
      symbol: 'BTC',
      image: 'https://via.placeholder.com/150',
      currentPrice: 50000,
    ),
    const CryptoModel(
      id: 'eth',
      name: 'Ethereum',
      symbol: 'ETH',
      image: 'https://via.placeholder.com/150',
      currentPrice: 4000,
    ),
  ];

  when(() => mockCubit.state).thenReturn(CryptoLoaded(cryptos));
  when(() => mockCubit.stream).thenAnswer((_) => const Stream.empty());

  await tester.pumpWidget(createTestWidget());

  expect(find.text('Bitcoin (BTC)'), findsOneWidget);
  expect(find.text('Ethereum (ETH)'), findsOneWidget);
});


  testWidgets('shows error message when state is CryptoError', (tester) async {
    const errorMessage = 'Something went wrong';
    when(() => mockCubit.state).thenReturn(const CryptoError(errorMessage));
    when(() => mockCubit.stream).thenAnswer((_) => const Stream.empty());

    await tester.pumpWidget(createTestWidget());

    expect(find.text(errorMessage), findsOneWidget);
  });

  testWidgets('shows SizedBox when state is unrecognized', (tester) async {
    when(() => mockCubit.state).thenReturn(FakeCryptoState());
    when(() => mockCubit.stream).thenAnswer((_) => const Stream.empty());

    await tester.pumpWidget(createTestWidget());

    expect(find.byType(SizedBox), findsOneWidget);
  });
}
