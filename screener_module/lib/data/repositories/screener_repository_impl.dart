import 'package:dartz/dartz.dart';
import 'package:screener_module/data/datasources/screener_remote_datasource.dart';
import 'package:screener_module/domain/entities/stock_entity.dart';
import 'package:screener_module/domain/failures.dart';
import 'package:screener_module/domain/repositories/screener_repository.dart';

class ScreenerRepositoryImpl implements ScreenerRepository {
  final ScreenerRemoteDataSource remoteDataSource;

  ScreenerRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<StockEntity>>> getStocks(
    List<String> symbols,
  ) async {
    try {
      final stocks = await remoteDataSource.getStocks(symbols);
      return Right(stocks);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Stream<StockEntity> streamStockPrices(List<String> symbols) {
    return remoteDataSource.streamStockPrices(symbols);
  }
}
