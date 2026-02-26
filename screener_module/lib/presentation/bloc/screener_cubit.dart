import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:screener_module/domain/entities/stock_entity.dart';
import 'package:screener_module/domain/usecases/get_stocks_usecase.dart';
import 'package:screener_module/domain/usecases/stream_stock_price_usecase.dart';
import 'package:screener_module/presentation/bloc/screener_state.dart';
import 'dart:async';

class ScreenerCubit extends Cubit<ScreenerState> {
  final GetStocksUseCase getStocksUseCase;
  final StreamStockPricesUseCase streamStockPricesUseCase;
  StreamSubscription? _priceSubscription;
  final List<String> _currentSymbols = ['BTCUSDT', 'ETHUSDT', 'BNBUSDT'];

  ScreenerCubit({
    required this.getStocksUseCase,
    required this.streamStockPricesUseCase,
  }) : super(ScreenerInitial());

  Future<void> loadStocks() async {
    emit(ScreenerLoading());
    final result = await getStocksUseCase(_currentSymbols);
    result.fold((failure) => emit(ScreenerError(failure.message)), (stocks) {
      emit(ScreenerLoaded(stocks));
      _subscribeToPrices(_currentSymbols);
    });
  }

  Future<void> addSymbol(String symbol) async {
    final cleanSymbol = symbol.trim().toUpperCase();
    if (cleanSymbol.isEmpty || _currentSymbols.contains(cleanSymbol)) return;

    // Fetch initial price for the new symbol
    final result = await getStocksUseCase([cleanSymbol]);
    result.fold(
      (failure) => emit(ScreenerError('Failed to add symbol: $cleanSymbol')),
      (newStocks) {
        if (newStocks.isNotEmpty) {
          _currentSymbols.add(cleanSymbol);
          if (state is ScreenerLoaded) {
            final updatedList = List<StockEntity>.from(
              (state as ScreenerLoaded).stocks,
            )..addAll(newStocks);
            emit(ScreenerLoaded(updatedList));
          } else {
            emit(ScreenerLoaded(newStocks));
          }
          // Re-subscribe with the new list of symbols
          _subscribeToPrices(_currentSymbols);
        }
      },
    );
  }

  void _subscribeToPrices(List<String> symbols) {
    _priceSubscription?.cancel();
    if (symbols.isEmpty) return;

    _priceSubscription = streamStockPricesUseCase(symbols).listen((update) {
      if (state is ScreenerLoaded) {
        final currentStocks = (state as ScreenerLoaded).stocks;
        final updatedStocks =
            currentStocks.map((s) {
              if (s.symbol == update.symbol) {
                return StockEntity(
                  symbol: s.symbol,
                  name: s.name,
                  price: update.price,
                  change: s.change,
                );
              }
              return s;
            }).toList();
        emit(ScreenerLoaded(updatedStocks));
      }
    });
  }

  @override
  Future<void> close() {
    _priceSubscription?.cancel();
    return super.close();
  }
}
