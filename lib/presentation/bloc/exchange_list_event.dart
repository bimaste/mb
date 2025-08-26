import 'package:equatable/equatable.dart';

abstract class ExchangeListEvent extends Equatable {
  const ExchangeListEvent();

  @override
  List<Object> get props => [];
}

class FetchExchanges extends ExchangeListEvent {}
