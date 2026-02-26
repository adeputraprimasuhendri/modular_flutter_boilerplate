import 'package:json_annotation/json_annotation.dart';
import 'package:screener_module/domain/entities/stock_entity.dart';

part 'stock_model.g.dart';

@JsonSerializable()
class StockModel extends StockEntity {
  const StockModel({
    required super.symbol,
    required super.name,
    required super.price,
    required super.change,
  });

  factory StockModel.fromJson(Map<String, dynamic> json) =>
      _$StockModelFromJson(json);

  Map<String, dynamic> toJson() => _$StockModelToJson(this);
}
