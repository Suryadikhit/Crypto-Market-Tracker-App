import 'package:equatable/equatable.dart';

class Crypto extends Equatable {
  final String id;
  final String name;
  final String symbol;
  final String image;
  final double currentPrice;

  const Crypto({
    required this.id,
    required this.name,
    required this.symbol,
    required this.image,
    required this.currentPrice,
  });

  @override
  List<Object?> get props => [id, name, symbol, image, currentPrice];
}
