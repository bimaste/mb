import 'package:equatable/equatable.dart';
import '../../domain/entities/exchange.dart';

abstract class ExchangeListState extends Equatable {
  const ExchangeListState();

  @override
  List<Object> get props => [];
}

class ExchangeListInitial extends ExchangeListState {}

class ExchangeListLoading extends ExchangeListState {}

class ExchangeListLoaded extends ExchangeListState {
  final List<Exchange> exchanges;

  const ExchangeListLoaded({required this.exchanges});

  @override
  List<Object> get props => [exchanges];
}

class ExchangeListError extends ExchangeListState {
  final String message;

  const ExchangeListError({required this.message});

  @override
  List<Object> get props => [message];
}
