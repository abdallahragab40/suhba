import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:suhba/shared/content/data/dto/block_dto.dart';
import 'package:suhba/shared/content/data/dto/common_dto.dart';

part 'prophets_dto.freezed.dart';
part 'prophets_dto.g.dart';

/// `content/prophets/prophets.json`: the section «قصص الأنبياء».
@freezed
abstract class ProphetsDto with _$ProphetsDto {
  const factory ProphetsDto({
    required int schemaVersion,
    required LocalizedTextDto title,
    required LocalizedTextDto subtitle,
    required List<ContentBlockDto> introduction,

    /// Reading order.
    required List<String> prophetIds,
    required LocalizedTextDto methodology,
    required List<String> references,
    required ReviewDto review,

    /// The section's infographics, in the order the hub shows them.
    @Default(<String>[]) List<String> visualIds,
  }) = _ProphetsDto;

  factory ProphetsDto.fromJson(Map<String, dynamic> json) =>
      _$ProphetsDtoFromJson(json);
}

/// One passage of a prophet's story.
@freezed
abstract class ProphetSectionDto with _$ProphetSectionDto {
  const factory ProphetSectionDto({
    required String id,
    required LocalizedTextDto title,
    required List<ContentBlockDto> blocks,
  }) = _ProphetSectionDto;

  factory ProphetSectionDto.fromJson(Map<String, dynamic> json) =>
      _$ProphetSectionDtoFromJson(json);
}

/// `content/prophets/<id>.json`: one prophet, peace be upon him.
@freezed
abstract class ProphetDto with _$ProphetDto {
  const factory ProphetDto({
    required int schemaVersion,
    required String id,

    /// The name alone; the app adds «عليه السلام».
    required LocalizedTextDto name,
    required LocalizedTextDto summary,
    required List<String> references,
    required List<ProphetSectionDto> sections,
    required ReviewDto review,

    /// A title the Qur'an or the Sunnah gives him (خليل الله، كليم الله).
    LocalizedTextDto? epithet,

    /// The people he was sent to, when the Qur'an names them.
    LocalizedTextDto? sentTo,

    /// Surahs that tell his story, in mushaf order.
    @Default(<int>[]) List<int> surahs,
    @Default(<String>[]) List<String> placeIds,
    @Default(<String>[]) List<String> visualIds,

    /// «في سطور»: three to five sentences in plain words, each drawn from
    /// cited paragraphs of one section, with their citations. They hold no
    /// verbatim Qur'an, so the voice may read them.
    @Default(<OverviewFactDto>[]) List<OverviewFactDto> overview,
  }) = _ProphetDto;

  factory ProphetDto.fromJson(Map<String, dynamic> json) =>
      _$ProphetDtoFromJson(json);
}

@freezed
abstract class ProphetSummaryDto with _$ProphetSummaryDto {
  const factory ProphetSummaryDto({
    required String id,
    required LocalizedTextDto name,
    required LocalizedTextDto summary,
    required ReviewDto review,
    required int sectionCount,

    /// Words of readable prose, for an estimated reading time.
    required int wordCount,
    LocalizedTextDto? epithet,
    LocalizedTextDto? sentTo,
  }) = _ProphetSummaryDto;

  factory ProphetSummaryDto.fromJson(Map<String, dynamic> json) =>
      _$ProphetSummaryDtoFromJson(json);
}

/// `assets/content/prophets/index.json`: the section with every prophet's
/// summary, in reading order.
@freezed
abstract class ProphetsIndexDto with _$ProphetsIndexDto {
  const factory ProphetsIndexDto({
    required int schemaVersion,
    required ProphetsDto collection,
    required List<ProphetSummaryDto> prophets,
  }) = _ProphetsIndexDto;

  factory ProphetsIndexDto.fromJson(Map<String, dynamic> json) =>
      _$ProphetsIndexDtoFromJson(json);
}
