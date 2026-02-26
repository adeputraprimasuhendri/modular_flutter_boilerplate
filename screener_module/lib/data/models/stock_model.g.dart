// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StockModel _$StockModelFromJson(Map<String, dynamic> json) => StockModel(
  symbol: json['symbol'] as String,
  name: json['name'] as String,
  price: (json['price'] as num).toDouble(),
  change: (json['change'] as num).toDouble(),
);

Map<String, dynamic> _$StockModelToJson(StockModel instance) =>
    <String, dynamic>{
      'symbol': instance.symbol,
      'name': instance.name,
      'price': instance.price,
      'change': instance.change,
    };
