
import 'package:crypto_market_tracker_app/core/error/exceptions.dart';
import 'package:crypto_market_tracker_app/core/utils/constants.dart';
import 'package:crypto_market_tracker_app/features/crypto/data/datasources/crypto_remote_data_source.dart';
import 'package:crypto_market_tracker_app/features/crypto/data/models/crypto_model.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:mocktail/mocktail.dart';
class MockHttpClient extends Mock implements http.Client {}

void main() {
  late CryptoRemoteDataSourceImpl dataSource;
  late MockHttpClient mockHttpClient;

  setUp(() {
    mockHttpClient = MockHttpClient();
    dataSource = CryptoRemoteDataSourceImpl(client: mockHttpClient);
  });

  const tCryptoListJson = '''
  [
    {
      "id": "bitcoin",
      "symbol": "btc",
      "name": "Bitcoin",
      "image": "btc.png",
      "current_price": 60000
    }
  ]
  ''';

  final tCryptoModelList = [
    const CryptoModel(
      id: 'bitcoin',
      name: 'Bitcoin',
      symbol: 'btc',
      image: 'btc.png',
      currentPrice: 60000,
    )
  ];

  group('getCryptoList', () {
    test('should return List<CryptoModel> when response code is 200', () async {
      // arrange
      when(() => mockHttpClient.get(
            Uri.parse(ApiConstants.baseUrl + ApiConstants.marketEndpoint),
            headers: any(named: 'headers'),
          )).thenAnswer(
        (_) async => http.Response(tCryptoListJson, 200),
      );

      // act
      final result = await dataSource.getCryptoList();

      // assert
      expect(result, equals(tCryptoModelList));
    });

    test('should throw ServerException when response code is not 200', () async {
      // arrange
      when(() => mockHttpClient.get(
            Uri.parse(ApiConstants.baseUrl + ApiConstants.marketEndpoint),
            headers: any(named: 'headers'),
          )).thenAnswer(
        (_) async => http.Response('Something went wrong', 404),
      );

      // assert
      expect(() => dataSource.getCryptoList(), throwsA(isA<ServerException>()));
    });
  });
}
