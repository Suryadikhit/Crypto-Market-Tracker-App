import 'dart:convert';

import 'package:crypto_market_tracker_app/core/error/exceptions.dart';
import 'package:crypto_market_tracker_app/core/utils/constants.dart';
import 'package:crypto_market_tracker_app/features/crypto/data/models/crypto_model.dart';
import 'package:http/http.dart' as http;

abstract class CryptoRemoteDataSource {
  Future<List<CryptoModel>> getCryptoList();
}

class CryptoRemoteDataSourceImpl implements CryptoRemoteDataSource {
  final http.Client client;

  CryptoRemoteDataSourceImpl({required this.client});

  @override
  Future<List<CryptoModel>> getCryptoList() async {
    final response = await client.get(
      Uri.parse(ApiConstants.baseUrl + ApiConstants.marketEndpoint),
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode == 200) {
      final List decodedJson = json.decode(response.body);
      return decodedJson.map((json) => CryptoModel.fromJson(json)).toList();
    } else {
      throw ServerException();
    }
  }
}
