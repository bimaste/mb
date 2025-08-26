import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_exchange_detail.dart';
import '../../domain/usecases/get_exchange_currencies.dart';
import 'exchange_detail_event.dart';
import 'exchange_detail_state.dart';

class ExchangeDetailBloc
    extends Bloc<ExchangeDetailEvent, ExchangeDetailState> {
  final GetExchangeDetail getExchangeDetail;
  final GetExchangeCurrencies getExchangeCurrencies;

  ExchangeDetailBloc({
    required this.getExchangeDetail,
    required this.getExchangeCurrencies,
  }) : super(ExchangeDetailInitial()) {
    on<FetchExchangeDetails>((event, emit) async {
      emit(ExchangeDetailLoading());

      final detailResult = await getExchangeDetail(event.exchangeId);
      final currenciesResult = await getExchangeCurrencies(event.exchangeId);
      // TODO: Verificar se é o uso correto do fold
      // Usando `fold` para tratar sucesso e falha de ambas as chamadas
      detailResult.fold(
        (failure) {
          emit(ExchangeDetailError(message: failure.message));
        },
        (exchange) {
          currenciesResult.fold(
            (failure) {
              // Mesmo que as moedas falhem, podemos mostrar os detalhes da exchange
              // Aqui optei por mostrar um erro geral, mas poderia ser um estado parcial
              emit(ExchangeDetailError(message: failure.message));
            },
            (currencies) {
              emit(ExchangeDetailLoaded(
                  exchange: exchange, currencies: currencies));
            },
          );
        },
      );
    });
  }
}
