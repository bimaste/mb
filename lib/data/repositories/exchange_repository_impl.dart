import 'package:dartz/dartz.dart';
import '../../core/errors/exceptions.dart';
import '../../core/errors/failures.dart';
import '../../core/network/network_info.dart';
import '../../domain/entities/currency.dart';
import '../../domain/entities/exchange.dart';
import '../../domain/repositories/exchange_repository.dart';
import '../datasources/exchange_remote_data_source.dart';

class ExchangeRepositoryImpl implements ExchangeRepository {
  final ExchangeRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  ExchangeRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<Exchange>>> getExchanges() async {
    if (await networkInfo.isConnected) {
      try {
        final remoteExchanges = await remoteDataSource.getExchanges();
        return Right(remoteExchanges);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      }
    } else {
      return Left(const NetworkFailure(message: 'No internet connection'));
    }
  }

  @override
  Future<Either<Failure, Exchange>> getExchangeDetails(int id) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteExchange = await remoteDataSource.getExchangeDetails(id);
        return Right(remoteExchange);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      }
    } else {
      return Left(const NetworkFailure(message: 'No internet connection'));
    }
  }

  @override
  Future<Either<Failure, List<Currency>>> getExchangeCurrencies(int id) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteCurrencies =
            await remoteDataSource.getExchangeCurrencies(id);
        return Right(remoteCurrencies);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      }
    } else {
      return Left(const NetworkFailure(message: 'No internet connection'));
    }
  }
}
