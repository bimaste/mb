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
    return CurrencyModel(
      id: json['id'],
      name: json['name'],
      symbol: json['symbol'],
      priceUsd: 0.0,
    );
  }

  factory CurrencyModel.fromMarketPair(
      Map<String, dynamic> json, double price) {
    return CurrencyModel(
      id: json['currency_id'],
      name: json[
          'currency_symbol'],
      symbol: json['currency_symbol'],
      priceUsd: price,
    );
  }
}
