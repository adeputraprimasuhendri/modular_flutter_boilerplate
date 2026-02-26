import 'package:screener_module/domain/entities/stock_entity.dart';
import 'package:screener_module/domain/repositories/screener_repository.dart';

class StreamStockPricesUseCase {
  final ScreenerRepository repository;

  StreamStockPricesUseCase(this.repository);

  Stream<StockEntity> call(List<String> symbols) {
    return repository.streamStockPrices(symbols);
  }
}
