import '../../domain/entities/crypto.dart';

class CryptoModel extends Crypto {
  const CryptoModel({
    required super.id,
    required super.name,
    required super.symbol,
    required super.image,
    required super.currentPrice,
  });

  factory CryptoModel.fromJson(Map<String, dynamic> json) {
    return CryptoModel(
      id: json['id'],
      name: json['name'],
      symbol: json['symbol'],
      image: json['image'],
      currentPrice: (json['current_price'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'symbol': symbol,
      'image': image,
      'current_price': currentPrice,
    };
  }
}
