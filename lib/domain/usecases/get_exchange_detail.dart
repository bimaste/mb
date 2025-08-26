import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../entities/exchange.dart';
import '../repositories/exchange_repository.dart';

class GetExchangeDetail {
  final ExchangeRepository repository;

  GetExchangeDetail(this.repository);

  Future<Either<Failure, Exchange>> call(int id) async {
    return await repository.getExchangeDetails(id);
  }
}