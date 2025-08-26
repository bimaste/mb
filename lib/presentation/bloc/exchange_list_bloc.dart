import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_exchanges.dart';
import 'exchange_list_event.dart';
import 'exchange_list_state.dart';

class ExchangeListBloc extends Bloc<ExchangeListEvent, ExchangeListState> {
  final GetExchanges getExchanges;

  ExchangeListBloc({required this.getExchanges})
      : super(ExchangeListInitial()) {
    on<FetchExchanges>((event, emit) async {
      emit(ExchangeListLoading());
      final failureOrExchanges = await getExchanges();
      failureOrExchanges.fold(
        (failure) => emit(ExchangeListError(message: failure.message)),
        (exchanges) => emit(ExchangeListLoaded(exchanges: exchanges)),
      );
    });
  }
}
