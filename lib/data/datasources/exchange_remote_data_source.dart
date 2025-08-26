import 'package:dio/dio.dart';
import '../../core/constants/api_constants.dart';
import '../../core/errors/exceptions.dart';
import '../models/exchange_model.dart';
import '../models/currency_model.dart';

abstract class ExchangeRemoteDataSource {
  Future<List<ExchangeModel>> getExchanges();
  Future<ExchangeModel> getExchangeDetails(int id);
  Future<List<CurrencyModel>> getExchangeCurrencies(int id);
}

class ExchangeRemoteDataSourceImpl implements ExchangeRemoteDataSource {
  final Dio dio;

  ExchangeRemoteDataSourceImpl({required this.dio});

  @override
  Future<List<ExchangeModel>> getExchanges() async {
    try {
      final response = await dio.get(
        '${ApiConstants.baseUrl}${ApiConstants.exchangesEndpoint}',
        options: Options(headers: ApiConstants.getHeaders()),
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data['data'];
        return data.map((json) => ExchangeModel.fromJson(json)).toList();
      } else {
        throw ServerException(message: 'Failed to load exchanges');
      }
    } on DioError catch (e) {
      throw ServerException(message: e.message);
    }
  }

  @override
  Future<ExchangeModel> getExchangeDetails(int id) async {
    try {
      final response = await dio.get(
        '${ApiConstants.baseUrl}${ApiConstants.exchangeInfoEndpoint}',
        queryParameters: {'id': id},
        options: Options(headers: ApiConstants.getHeaders()),
      );

      if (response.statusCode == 200) {
        return ExchangeModel.fromJson(response.data['data']['$id']);
      } else {
        throw ServerException(message: 'Failed to load exchange details');
      }
    } on DioError catch (e) {
      throw ServerException(message: e.message);
    }
  }

  @override
  Future<List<CurrencyModel>> getExchangeCurrencies(int id) async {
    try {
      final response = await dio.get(
        '${ApiConstants.baseUrl}${ApiConstants.currenciesEndpoint}',
        options: Options(headers: ApiConstants.getHeaders()),
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data['data'];
        // Simula a filtragem de moedas para uma exchange, já que a API não fornece isso diretamente.
        return data
            .take(15)
            .map((json) => CurrencyModel.fromJson(json))
            .toList();
      } else {
        throw ServerException(message: 'Failed to load currencies');
      }
    } on DioError catch (e) {
      throw ServerException(message: e.message);
    }
  }
}
