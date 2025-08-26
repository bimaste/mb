class ApiConstants {
  static const String baseUrl = 'https://pro-api.coinmarketcap.com/v1';
  static const String exchangesEndpoint = '/exchange/map';
  static const String exchangeInfoEndpoint = '/exchange/info';
  static const String currenciesEndpoint = '/cryptocurrency/map';

  // Replace with your actual API key
  static const String apiKey = 'c1e4ed6f-6550-46ba-891c-712da18697c3';

  static Map<String, String> getHeaders() => {
        'X-CMC_PRO_API_KEY': apiKey,
        'Accept': 'application/json',
      };
}
