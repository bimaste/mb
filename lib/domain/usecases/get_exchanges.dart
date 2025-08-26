import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../entities/exchange.dart';
import '../repositories/exchange_repository.dart';

class GetExchanges {
  final ExchangeRepository repository;

  GetExchanges(this.repository);

  Future<Either<Failure, List<Exchange>>> call() async {
    return await repository.getExchanges();
  }
}
