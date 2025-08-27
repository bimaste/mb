class ApiConstants {
  static const String baseUrl = 'https://pro-api.coinmarketcap.com/v1';
  static const String exchangesEndpoint = '/exchange/map';
  static const String exchangeInfoEndpoint = '/exchange/info';
  static const String currenciesEndpoint = '/cryptocurrency/map';
  //"Your API Key subscription plan doesn't support this endpoint."
  //spot_volume_usd e date_launched não retornam na API free
  static const String marketPairsEndpoint = '/exchange/market-pairs/latest';

  // TODO: Modo inseguro de expor a chave da API no código-fonte. 
  // TODO: Aguardar primeios testes do MB e depois remover esta APIKey do conta
  // Replace with your actual API key
  static const String apiKey = 'c1e4ed6f-6550-46ba-891c-712da18697c3';

  // Usar variável de ambiente ou arquivo de configuração
  // static const String apiKey = String.fromEnvironment('CMC_API_KEY', defaultValue: '');
  
  static Map<String, String> getHeaders() => {
        'X-CMC_PRO_API_KEY': apiKey,
        'Accept': 'application/json',
      };
}
