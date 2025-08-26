import 'package:equatable/equatable.dart';
import '../../domain/entities/exchange.dart';
import '../../domain/entities/currency.dart';

abstract class ExchangeDetailState extends Equatable {
  const ExchangeDetailState();

  @override
  List<Object> get props => [];
}

class ExchangeDetailInitial extends ExchangeDetailState {}

class ExchangeDetailLoading extends ExchangeDetailState {}

class ExchangeDetailLoaded extends ExchangeDetailState {
  final Exchange exchange;
  final List<Currency> currencies;

  const ExchangeDetailLoaded(
      {required this.exchange, required this.currencies});

  @override
  List<Object> get props => [exchange, currencies];
}

class ExchangeDetailError extends ExchangeDetailState {
  final String message;

  const ExchangeDetailError({required this.message});

  @override
  List<Object> get props => [message];
}
