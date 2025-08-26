import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import 'core/network/network_info.dart';
import 'data/datasources/exchange_remote_data_source.dart';
import 'data/repositories/exchange_repository_impl.dart';
import 'domain/repositories/exchange_repository.dart';
import 'domain/usecases/get_exchanges.dart';
import 'domain/usecases/get_exchange_detail.dart';
import 'domain/usecases/get_exchange_currencies.dart';
import 'presentation/bloc/exchange_detail_bloc.dart';
import 'presentation/bloc/exchange_list_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Bloc
  sl.registerFactory(
    () => ExchangeListBloc(getExchanges: sl()),
  );
  sl.registerFactory(
    () => ExchangeDetailBloc(
      getExchangeDetail: sl(),
      getExchangeCurrencies: sl(),
    ),
  );

  // Use Cases
  sl.registerLazySingleton(() => GetExchanges(sl()));
  sl.registerLazySingleton(() => GetExchangeDetail(sl()));
  sl.registerLazySingleton(() => GetExchangeCurrencies(sl()));

  // Repository
  sl.registerLazySingleton<ExchangeRepository>(
    () => ExchangeRepositoryImpl(
      remoteDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  // Data Sources
  sl.registerLazySingleton<ExchangeRemoteDataSource>(
    () => ExchangeRemoteDataSourceImpl(dio: sl()),
  );

  // Core
  sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl());

  // External
  sl.registerLazySingleton(() => Dio());
}
