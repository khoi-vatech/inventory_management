import 'package:freezed_annotation/freezed_annotation.dart';

part 'item_discrepancy_response_dto.freezed.dart';
part 'item_discrepancy_response_dto.g.dart';

@freezed
class ItemDiscrepancyResponseDto with _$ItemDiscrepancyResponseDto {
  const factory ItemDiscrepancyResponseDto({
    String? maKk,
    String? maCh,
    String? tenCh,
    String? maSp,
    String? tenSp,
    String? khuVucs,
    int? slgTonDau,
    int? slgKiemKe,
    int? slgChenhLech,
  }) = _ItemDiscrepancyResponseDto;

  factory ItemDiscrepancyResponseDto.fromJson(Map<String, dynamic> json) =>
      _$ItemDiscrepancyResponseDtoFromJson(json);
}