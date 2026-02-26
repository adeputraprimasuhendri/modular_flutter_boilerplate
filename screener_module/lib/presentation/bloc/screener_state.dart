import 'package:equatable/equatable.dart';
import 'package:screener_module/domain/entities/stock_entity.dart';

abstract class ScreenerState extends Equatable {
  const ScreenerState();

  @override
  List<Object?> get props => [];
}

class ScreenerInitial extends ScreenerState {}

class ScreenerLoading extends ScreenerState {}

class ScreenerLoaded extends ScreenerState {
  final List<StockEntity> stocks;

  const ScreenerLoaded(this.stocks);

  @override
  List<Object?> get props => [stocks];
}

class ScreenerError extends ScreenerState {
  final String message;

  const ScreenerError(this.message);

  @override
  List<Object?> get props => [message];
}
