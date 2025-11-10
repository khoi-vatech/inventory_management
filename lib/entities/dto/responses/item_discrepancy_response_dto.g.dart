// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item_discrepancy_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ItemDiscrepancyResponseDtoImpl _$$ItemDiscrepancyResponseDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$ItemDiscrepancyResponseDtoImpl(
      maKk: json['maKk'] as String?,
      maCh: json['maCh'] as String?,
      tenCh: json['tenCh'] as String?,
      maSp: json['maSp'] as String?,
      tenSp: json['tenSp'] as String?,
      khuVucs: json['khuVucs'] as String?,
      slgTonDau: (json['slgTonDau'] as num?)?.toInt(),
      slgKiemKe: (json['slgKiemKe'] as num?)?.toInt(),
      slgChenhLech: (json['slgChenhLech'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$ItemDiscrepancyResponseDtoImplToJson(
        _$ItemDiscrepancyResponseDtoImpl instance) =>
    <String, dynamic>{
      'maKk': instance.maKk,
      'maCh': instance.maCh,
      'tenCh': instance.tenCh,
      'maSp': instance.maSp,
      'tenSp': instance.tenSp,
      'khuVucs': instance.khuVucs,
      'slgTonDau': instance.slgTonDau,
      'slgKiemKe': instance.slgKiemKe,
      'slgChenhLech': instance.slgChenhLech,
    };
