import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:screener_module/domain/entities/stock_entity.dart';
import 'package:screener_module/domain/failures.dart';
import 'package:screener_module/domain/usecases/get_stocks_usecase.dart';
import 'package:screener_module/domain/usecases/stream_stock_price_usecase.dart';
import 'package:screener_module/presentation/bloc/screener_cubit.dart';
import 'package:screener_module/presentation/bloc/screener_state.dart';

class MockGetStocksUseCase extends Mock implements GetStocksUseCase {}

class MockStreamStockPricesUseCase extends Mock
    implements StreamStockPricesUseCase {}

void main() {
  late MockGetStocksUseCase mockGetStocksUseCase;
  late MockStreamStockPricesUseCase mockStreamStockPricesUseCase;
  late ScreenerCubit screenerCubit;

  setUp(() {
    mockGetStocksUseCase = MockGetStocksUseCase();
    mockStreamStockPricesUseCase = MockStreamStockPricesUseCase();
    screenerCubit = ScreenerCubit(
      getStocksUseCase: mockGetStocksUseCase,
      streamStockPricesUseCase: mockStreamStockPricesUseCase,
    );
  });

  tearDown(() {
    screenerCubit.close();
  });

  const tStocks = [
    StockEntity(symbol: 'AAPL', name: 'Apple Inc.', price: 150.0, change: 1.5),
    StockEntity(
      symbol: 'GOOGL',
      name: 'Alphabet Inc.',
      price: 2800.0,
      change: -0.5,
    ),
  ];

  test('initial state should be ScreenerInitial', () {
    expect(screenerCubit.state, equals(ScreenerInitial()));
  });

  blocTest<ScreenerCubit, ScreenerState>(
    'emits [ScreenerLoading, ScreenerLoaded] when loadStocks is successful',
    build: () {
      when(
        () => mockGetStocksUseCase.call(any()),
      ).thenAnswer((_) async => const Right(tStocks));
      when(
        () => mockStreamStockPricesUseCase.call(any()),
      ).thenAnswer((_) => Stream.empty());
      return screenerCubit;
    },
    act: (cubit) => cubit.loadStocks(),
    expect: () => [ScreenerLoading(), const ScreenerLoaded(tStocks)],
  );

  blocTest<ScreenerCubit, ScreenerState>(
    'emits [ScreenerLoading, ScreenerError] when loadStocks fails',
    build: () {
      when(
        () => mockGetStocksUseCase.call(any()),
      ).thenAnswer((_) async => const Left(ServerFailure('Server Error')));
      return screenerCubit;
    },
    act: (cubit) => cubit.loadStocks(),
    expect: () => [ScreenerLoading(), const ScreenerError('Server Error')],
  );
}
