import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../entities/exchange.dart';
import '../entities/currency.dart';

abstract class ExchangeRepository {
  Future<Either<Failure, List<Exchange>>> getExchanges();
  Future<Either<Failure, Exchange>> getExchangeDetails(int id);
  Future<Either<Failure, List<Currency>>> getExchangeCurrencies(int id);
}
