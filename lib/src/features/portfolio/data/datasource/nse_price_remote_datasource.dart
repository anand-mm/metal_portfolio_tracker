import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/market_price_model.dart';

abstract class NsePriceRemoteDataSource {
  Future<MarketPriceModel> fetchPrice(String symbol);
}

class NsePriceRemoteDataSourceImpl implements NsePriceRemoteDataSource {
  static const _baseUrl = 'https://www.nseindia.com/api/quote-equity';

  final http.Client client;

  NsePriceRemoteDataSourceImpl(this.client);

  @override
  Future<MarketPriceModel> fetchPrice(String symbol) async {
    final uri = Uri.parse('$_baseUrl?symbol=$symbol');

    final response = await client.get(
      uri,
      headers: {
        'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64)',
        'Accept': 'application/json',
        'Referer': 'https://www.nseindia.com/',
      },
    );

    if (response.statusCode != 200) {
      throw Exception('NSE price fetch failed');
    }

    final jsonData = json.decode(response.body);
    final price = jsonData['priceInfo']['lastPrice'];

    return MarketPriceModel(symbol: symbol, ltp: (price as num).toDouble(), fetchedAt: DateTime.now());
  }
}
