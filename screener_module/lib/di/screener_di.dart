import 'package:core/core.dart';
import 'package:flutter_modular/flutter_modular.dart';
import 'package:screener_module/data/datasources/screener_remote_datasource.dart';
import 'package:screener_module/data/repositories/screener_repository_impl.dart';
import 'package:screener_module/domain/repositories/screener_repository.dart';
import 'package:screener_module/domain/usecases/get_stocks_usecase.dart';
import 'package:screener_module/domain/usecases/stream_stock_price_usecase.dart';
import 'package:screener_module/presentation/bloc/screener_cubit.dart';

class ScreenerDI {
  static void binds(Injector i) {
    // Data Sources
    i.addLazySingleton<ScreenerRemoteDataSource>(
      () => ScreenerRemoteDataSourceImpl(
        httpClient: locator<HttpClient>(),
        wsClient: locator<WebSocketClient>(),
      ),
    );

    // Repositories
    i.addLazySingleton<ScreenerRepository>(
      () => ScreenerRepositoryImpl(
        remoteDataSource: i.get<ScreenerRemoteDataSource>(),
      ),
    );

    // Use Cases
    i.addLazySingleton<GetStocksUseCase>(
      () => GetStocksUseCase(i.get<ScreenerRepository>()),
    );
    i.addLazySingleton<StreamStockPricesUseCase>(
      () => StreamStockPricesUseCase(i.get<ScreenerRepository>()),
    );

    // Cubits
    i.add<ScreenerCubit>(
      () => ScreenerCubit(
        getStocksUseCase: i.get<GetStocksUseCase>(),
        streamStockPricesUseCase: i.get<StreamStockPricesUseCase>(),
      ),
    );
  }
}
