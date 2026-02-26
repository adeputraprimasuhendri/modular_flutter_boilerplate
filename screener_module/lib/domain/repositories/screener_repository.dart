import 'package:dartz/dartz.dart';
import 'package:screener_module/domain/entities/stock_entity.dart';
import 'package:screener_module/domain/failures.dart';

abstract class ScreenerRepository {
  Future<Either<Failure, List<StockEntity>>> getStocks(List<String> symbols);
  Stream<StockEntity> streamStockPrices(List<String> symbols);
}
