import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/market_price_model.dart';

abstract class PriceRemoteDataSource {
  Future<MarketPriceModel> fetchPrice(String symbol);
}

class YahooPriceRemoteDataSource implements PriceRemoteDataSource {
  static const _baseUrl =
      'https://query1.finance.yahoo.com/v7/finance/quote';

  @override
  Future<MarketPriceModel> fetchPrice(String symbol) async {
    final uri = Uri.parse('$_baseUrl?symbols=$symbol');
    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Failed to fetch price');
    }

    final data = json.decode(response.body);
    final quote = data['quoteResponse']['result'][0];

    return MarketPriceModel.fromYahooJson(symbol, quote);
  }
}
