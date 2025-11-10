import 'package:freezed_annotation/freezed_annotation.dart';

part 'item_discrepancy_entity.freezed.dart';
part 'item_discrepancy_entity.g.dart';

@freezed
class ItemDiscrepancyEntity with _$ItemDiscrepancyEntity {
  const factory ItemDiscrepancyEntity({
    String? idInventory,
    String? storeId,
    String? storeName,
    String? productId,
    String? productName,
    String? region,
    int? quantityOpening,
    int? quantityCounted,
    int? quantityDifference,
  }) = _ItemDiscrepancyEntity;

  factory ItemDiscrepancyEntity.fromJson(Map<String, dynamic> json) =>
      _$ItemDiscrepancyEntityFromJson(json);
}