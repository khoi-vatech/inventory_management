// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item_discrepancy_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ItemDiscrepancyEntityImpl _$$ItemDiscrepancyEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$ItemDiscrepancyEntityImpl(
      idInventory: json['idInventory'] as String?,
      storeId: json['storeId'] as String?,
      storeName: json['storeName'] as String?,
      productId: json['productId'] as String?,
      productName: json['productName'] as String?,
      region: json['region'] as String?,
      quantityOpening: (json['quantityOpening'] as num?)?.toInt(),
      quantityCounted: (json['quantityCounted'] as num?)?.toInt(),
      quantityDifference: (json['quantityDifference'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$ItemDiscrepancyEntityImplToJson(
        _$ItemDiscrepancyEntityImpl instance) =>
    <String, dynamic>{
      'idInventory': instance.idInventory,
      'storeId': instance.storeId,
      'storeName': instance.storeName,
      'productId': instance.productId,
      'productName': instance.productName,
      'region': instance.region,
      'quantityOpening': instance.quantityOpening,
      'quantityCounted': instance.quantityCounted,
      'quantityDifference': instance.quantityDifference,
    };
