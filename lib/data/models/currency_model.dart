import '../../domain/entities/currency.dart';

class CurrencyModel extends Currency {
  const CurrencyModel({
    required int id,
    required String name,
    required String symbol,
    required double priceUsd,
  }) : super(
          id: id,
          name: name,
          symbol: symbol,
          priceUsd: priceUsd,
        );

  factory CurrencyModel.fromJson(Map<String, dynamic> json) {
    //TODO: Rever este ponto antes da entrega
    // A API pode não retornar o preço diretamente, ajuste conforme a resposta real da API
    final quote = json['quote']?['USD'];
    return CurrencyModel(
      id: json['id'],
      name: json['name'],
      symbol: json['symbol'],
      priceUsd: (quote?['price'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'symbol': symbol,
      'quote': {
        'USD': {'price': priceUsd}
      },
    };
  }
}
