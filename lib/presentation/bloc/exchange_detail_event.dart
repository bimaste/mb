import 'package:equatable/equatable.dart';

abstract class ExchangeDetailEvent extends Equatable {
  const ExchangeDetailEvent();

  @override
  List<Object> get props => [];
}

class FetchExchangeDetails extends ExchangeDetailEvent {
  final int exchangeId;

  const FetchExchangeDetails(this.exchangeId);

  @override
  List<Object> get props => [exchangeId];
}
