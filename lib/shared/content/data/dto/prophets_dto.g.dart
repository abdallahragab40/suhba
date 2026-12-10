// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'prophets_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProphetsDto _$ProphetsDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_ProphetsDto', json, ($checkedConvert) {
      $checkKeys(
        json,
        allowedKeys: const [
          'schemaVersion',
          'title',
          'subtitle',
          'introduction',
          'prophetIds',
          'methodology',
          'references',
          'review',
          'visualIds',
        ],
      );
      final val = _ProphetsDto(
        schemaVersion: $checkedConvert(
          'schemaVersion',
          (v) => (v as num).toInt(),
        ),
        title: $checkedConvert(
          'title',
          (v) => LocalizedTextDto.fromJson(v as Map<String, dynamic>),
        ),
        subtitle: $checkedConvert(
          'subtitle',
          (v) => LocalizedTextDto.fromJson(v as Map<String, dynamic>),
        ),
        introduction: $checkedConvert(
          'introduction',
          (v) => (v as List<dynamic>)
              .map((e) => ContentBlockDto.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
        prophetIds: $checkedConvert(
          'prophetIds',
          (v) => (v as List<dynamic>).map((e) => e as String).toList(),
        ),
        methodology: $checkedConvert(
          'methodology',
          (v) => LocalizedTextDto.fromJson(v as Map<String, dynamic>),
        ),
        references: $checkedConvert(
          'references',
          (v) => (v as List<dynamic>).map((e) => e as String).toList(),
        ),
        review: $checkedConvert(
          'review',
          (v) => ReviewDto.fromJson(v as Map<String, dynamic>),
        ),
        visualIds: $checkedConvert(
          'visualIds',
          (v) =>
              (v as List<dynamic>?)?.map((e) => e as String).toList() ??
              const <String>[],
        ),
      );
      return val;
    });

Map<String, dynamic> _$ProphetsDtoToJson(_ProphetsDto instance) =>
    <String, dynamic>{
      'schemaVersion': instance.schemaVersion,
      'title': instance.title.toJson(),
      'subtitle': instance.subtitle.toJson(),
      'introduction': instance.introduction.map((e) => e.toJson()).toList(),
      'prophetIds': instance.prophetIds,
      'methodology': instance.methodology.toJson(),
      'references': instance.references,
      'review': instance.review.toJson(),
      'visualIds': instance.visualIds,
    };

_ProphetSectionDto _$ProphetSectionDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_ProphetSectionDto', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['id', 'title', 'blocks']);
      final val = _ProphetSectionDto(
        id: $checkedConvert('id', (v) => v as String),
        title: $checkedConvert(
          'title',
          (v) => LocalizedTextDto.fromJson(v as Map<String, dynamic>),
        ),
        blocks: $checkedConvert(
          'blocks',
          (v) => (v as List<dynamic>)
              .map((e) => ContentBlockDto.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$ProphetSectionDtoToJson(_ProphetSectionDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title.toJson(),
      'blocks': instance.blocks.map((e) => e.toJson()).toList(),
    };

_ProphetDto _$ProphetDtoFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('_ProphetDto', json, ($checkedConvert) {
  $checkKeys(
    json,
    allowedKeys: const [
      'schemaVersion',
      'id',
      'name',
      'summary',
      'references',
      'sections',
      'review',
      'epithet',
      'sentTo',
      'surahs',
      'placeIds',
      'visualIds',
      'overview',
    ],
  );
  final val = _ProphetDto(
    schemaVersion: $checkedConvert('schemaVersion', (v) => (v as num).toInt()),
    id: $checkedConvert('id', (v) => v as String),
    name: $checkedConvert(
      'name',
      (v) => LocalizedTextDto.fromJson(v as Map<String, dynamic>),
    ),
    summary: $checkedConvert(
      'summary',
      (v) => LocalizedTextDto.fromJson(v as Map<String, dynamic>),
    ),
    references: $checkedConvert(
      'references',
      (v) => (v as List<dynamic>).map((e) => e as String).toList(),
    ),
    sections: $checkedConvert(
      'sections',
      (v) => (v as List<dynamic>)
          .map((e) => ProphetSectionDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
    review: $checkedConvert(
      'review',
      (v) => ReviewDto.fromJson(v as Map<String, dynamic>),
    ),
    epithet: $checkedConvert(
      'epithet',
      (v) => v == null
          ? null
          : LocalizedTextDto.fromJson(v as Map<String, dynamic>),
    ),
    sentTo: $checkedConvert(
      'sentTo',
      (v) => v == null
          ? null
          : LocalizedTextDto.fromJson(v as Map<String, dynamic>),
    ),
    surahs: $checkedConvert(
      'surahs',
      (v) =>
          (v as List<dynamic>?)?.map((e) => (e as num).toInt()).toList() ??
          const <int>[],
    ),
    placeIds: $checkedConvert(
      'placeIds',
      (v) =>
          (v as List<dynamic>?)?.map((e) => e as String).toList() ??
          const <String>[],
    ),
    visualIds: $checkedConvert(
      'visualIds',
      (v) =>
          (v as List<dynamic>?)?.map((e) => e as String).toList() ??
          const <String>[],
    ),
    overview: $checkedConvert(
      'overview',
      (v) =>
          (v as List<dynamic>?)
              ?.map((e) => OverviewFactDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <OverviewFactDto>[],
    ),
  );
  return val;
});

Map<String, dynamic> _$ProphetDtoToJson(_ProphetDto instance) =>
    <String, dynamic>{
      'schemaVersion': instance.schemaVersion,
      'id': instance.id,
      'name': instance.name.toJson(),
      'summary': instance.summary.toJson(),
      'references': instance.references,
      'sections': instance.sections.map((e) => e.toJson()).toList(),
      'review': instance.review.toJson(),
      'epithet': ?instance.epithet?.toJson(),
      'sentTo': ?instance.sentTo?.toJson(),
      'surahs': instance.surahs,
      'placeIds': instance.placeIds,
      'visualIds': instance.visualIds,
      'overview': instance.overview.map((e) => e.toJson()).toList(),
    };

_ProphetSummaryDto _$ProphetSummaryDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_ProphetSummaryDto', json, ($checkedConvert) {
      $checkKeys(
        json,
        allowedKeys: const [
          'id',
          'name',
          'summary',
          'review',
          'sectionCount',
          'wordCount',
          'epithet',
          'sentTo',
        ],
      );
      final val = _ProphetSummaryDto(
        id: $checkedConvert('id', (v) => v as String),
        name: $checkedConvert(
          'name',
          (v) => LocalizedTextDto.fromJson(v as Map<String, dynamic>),
        ),
        summary: $checkedConvert(
          'summary',
          (v) => LocalizedTextDto.fromJson(v as Map<String, dynamic>),
        ),
        review: $checkedConvert(
          'review',
          (v) => ReviewDto.fromJson(v as Map<String, dynamic>),
        ),
        sectionCount: $checkedConvert(
          'sectionCount',
          (v) => (v as num).toInt(),
        ),
        wordCount: $checkedConvert('wordCount', (v) => (v as num).toInt()),
        epithet: $checkedConvert(
          'epithet',
          (v) => v == null
              ? null
              : LocalizedTextDto.fromJson(v as Map<String, dynamic>),
        ),
        sentTo: $checkedConvert(
          'sentTo',
          (v) => v == null
              ? null
              : LocalizedTextDto.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$ProphetSummaryDtoToJson(_ProphetSummaryDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name.toJson(),
      'summary': instance.summary.toJson(),
      'review': instance.review.toJson(),
      'sectionCount': instance.sectionCount,
      'wordCount': instance.wordCount,
      'epithet': ?instance.epithet?.toJson(),
      'sentTo': ?instance.sentTo?.toJson(),
    };

_ProphetsIndexDto _$ProphetsIndexDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_ProphetsIndexDto', json, ($checkedConvert) {
      $checkKeys(
        json,
        allowedKeys: const ['schemaVersion', 'collection', 'prophets'],
      );
      final val = _ProphetsIndexDto(
        schemaVersion: $checkedConvert(
          'schemaVersion',
          (v) => (v as num).toInt(),
        ),
        collection: $checkedConvert(
          'collection',
          (v) => ProphetsDto.fromJson(v as Map<String, dynamic>),
        ),
        prophets: $checkedConvert(
          'prophets',
          (v) => (v as List<dynamic>)
              .map((e) => ProphetSummaryDto.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$ProphetsIndexDtoToJson(_ProphetsIndexDto instance) =>
    <String, dynamic>{
      'schemaVersion': instance.schemaVersion,
      'collection': instance.collection.toJson(),
      'prophets': instance.prophets.map((e) => e.toJson()).toList(),
    };
