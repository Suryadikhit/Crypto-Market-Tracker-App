import 'package:flutter/material.dart';
import '../../domain/entities/crypto.dart';

class CryptoTile extends StatelessWidget {
  final Crypto crypto;

  const CryptoTile({super.key, required this.crypto});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Image.network(crypto.image, width: 40, errorBuilder: (context, error, stackTrace) => const Icon(Icons.error)),
      title: Text('${crypto.name} (${crypto.symbol.toUpperCase()})'),
      trailing: Text('\$${crypto.currentPrice.toStringAsFixed(2)}'),
    );
  }
}
