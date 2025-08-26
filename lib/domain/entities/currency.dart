import 'package:equatable/equatable.dart';

class Currency extends Equatable {
  final int id;
  final String name;
  final String symbol;
  final double priceUsd;

  const Currency({
    required this.id,
    required this.name,
    required this.symbol,
    required this.priceUsd,
  });

  @override
  List<Object> get props => [id, name, symbol, priceUsd];
}
