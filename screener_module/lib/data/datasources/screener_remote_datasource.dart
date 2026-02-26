import 'dart:convert';
import 'package:core/core.dart';
import 'package:screener_module/data/constants/api_endpoints.dart';
import 'package:screener_module/data/models/stock_model.dart';

abstract class ScreenerRemoteDataSource {
  Future<List<StockModel>> getStocks(List<String> symbols);
  Stream<StockModel> streamStockPrices(List<String> symbols);
}

class ScreenerRemoteDataSourceImpl implements ScreenerRemoteDataSource {
  final HttpClient httpClient;
  final WebSocketClient wsClient;

  ScreenerRemoteDataSourceImpl({
    required this.httpClient,
    required this.wsClient,
  });

  @override
  Future<List<StockModel>> getStocks(List<String> symbols) async {
    if (symbols.isEmpty) return [];

    final symbolsJson = jsonEncode(symbols);
    final response = await httpClient.get<List<dynamic>>(
      '${ApiEndpoints.restBaseUrl}${ApiEndpoints.tickerPrice}',
      queryParameters: {'symbols': symbolsJson},
    );

    if (response.data != null) {
      return response.data!.map((item) {
        final map = item as Map<String, dynamic>;
        return StockModel(
          symbol: map['symbol'] as String,
          name: _getName(map['symbol'] as String),
          price: double.parse(map['price'] as String),
          change: 0.0,
        );
      }).toList();
    }
    return [];
  }

  String _getName(String symbol) {
    final names = {
      'BTCUSDT': 'Bitcoin',
      'ETHUSDT': 'Ethereum',
      'BNBUSDT': 'Binance Coin',
      'SOLUSDT': 'Solana',
      'ADAUSDT': 'Cardano',
    };
    return names[symbol] ?? symbol;
  }

  @override
  Stream<StockModel> streamStockPrices(List<String> symbols) async* {
    if (symbols.isEmpty) return;

    // Use Binance combined stream format
    final streams = symbols.map((s) => '${s.toLowerCase()}@aggTrade').join('/');
    final url = '${ApiEndpoints.wsBaseUrl}/stream?streams=$streams';

    // To "auto subscribe" with a new list, we must disconnect the old session
    // if the symbols list (and thus the URL) has changed.
    await wsClient.disconnect();
    await wsClient.connect(url);

    yield* wsClient.messages.map((event) {
      final data = jsonDecode(event as String);
      final payload = data['data'] as Map<String, dynamic>;

      return StockModel(
        symbol: payload['s'] as String,
        name: _getName(payload['s'] as String),
        price: double.parse(payload['p'] as String),
        change: 0.0,
      );
    });
  }
}
