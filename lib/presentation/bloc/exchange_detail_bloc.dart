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

      await detailResult.fold(
        (failure) async {
          emit(ExchangeDetailError(message: failure.message));
        },
        (exchange) async {
          final currenciesResult =
              await getExchangeCurrencies(event.exchangeId);
          final currencies = currenciesResult.getOrElse(() => []);

          emit(ExchangeDetailLoaded(
            exchange: exchange,
            currencies: currencies,
          ));
        },
      );
    });
  }
}
