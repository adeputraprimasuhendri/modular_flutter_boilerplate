import 'package:dartz/dartz.dart';
import 'package:screener_module/domain/entities/stock_entity.dart';
import 'package:screener_module/domain/failures.dart';
import 'package:screener_module/domain/repositories/screener_repository.dart';

class GetStocksUseCase {
  final ScreenerRepository repository;

  GetStocksUseCase(this.repository);

  Future<Either<Failure, List<StockEntity>>> call(List<String> symbols) async {
    return await repository.getStocks(symbols);
  }
}
