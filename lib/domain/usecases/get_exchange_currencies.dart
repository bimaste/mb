import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../entities/currency.dart';
import '../repositories/exchange_repository.dart';

class GetExchangeCurrencies {
  final ExchangeRepository repository;

  GetExchangeCurrencies(this.repository);

  Future<Either<Failure, List<Currency>>> call(int id) async {
    return await repository.getExchangeCurrencies(id);
  }
}
