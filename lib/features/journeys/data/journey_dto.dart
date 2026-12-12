import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:suhba/features/journeys/domain/journey.dart';
import 'package:suhba/shared/content/data/dto/common_dto.dart';
import 'package:suhba/shared/content/data/mappers/content_mappers.dart';

part 'journey_dto.freezed.dart';
part 'journey_dto.g.dart';

@freezed
abstract class StepRefDto with _$StepRefDto {
  const factory StepRefDto({
    required StepRefType type,
    required String targetId,
    String? parentId,
  }) = _StepRefDto;
  factory StepRefDto.fromJson(Map<String, dynamic> json) =>
      _$StepRefDtoFromJson(json);
}

@freezed
abstract class StepQuestionDto with _$StepQuestionDto {
  const factory StepQuestionDto({
    required String id,
    required LocalizedTextDto prompt,
    required LocalizedTextDto answer,
    required List<LocalizedTextDto> wrong,

    /// The `targetId` of the step's reading that answers it.
    required String passage,
    required LocalizedTextDto evidence,
  }) = _StepQuestionDto;
  factory StepQuestionDto.fromJson(Map<String, dynamic> json) =>
      _$StepQuestionDtoFromJson(json);
}

@freezed
abstract class JourneyStepDto with _$JourneyStepDto {
  const factory JourneyStepDto({
    required String id,
    required LocalizedTextDto title,
    required List<StepRefDto> readings,
    LocalizedTextDto? framing,
    LocalizedTextDto? reflection,
    @Default(<StepQuestionDto>[]) List<StepQuestionDto> questions,
  }) = _JourneyStepDto;
  factory JourneyStepDto.fromJson(Map<String, dynamic> json) =>
      _$JourneyStepDtoFromJson(json);
}

@freezed
abstract class JourneyDto with _$JourneyDto {
  const factory JourneyDto({
    required int schemaVersion,
    required String id,
    required LocalizedTextDto title,
    required LocalizedTextDto description,
    required List<JourneyStepDto> steps,

    /// Position in the catalog, 1 first. The builder orders the index by it;
    /// the app reads the order from the index. Null only in bundles built
    /// before the field existed.
    int? order,
    required ReviewDto review,
  }) = _JourneyDto;
  factory JourneyDto.fromJson(Map<String, dynamic> json) =>
      _$JourneyDtoFromJson(json);
}

extension JourneyDtoMapper on JourneyDto {
  Journey toDomain() => Journey(
    id: id,
    title: title.toDomain(),
    description: description.toDomain(),
    review: review.toDomain(),
    steps: [for (final s in steps) s.toDomain()],
  );
}

extension JourneyStepDtoMapper on JourneyStepDto {
  JourneyStep toDomain() {
    final refs = [
      for (final r in readings)
        StepRef(type: r.type, targetId: r.targetId, parentId: r.parentId),
    ];
    return JourneyStep(
      id: id,
      title: title.toDomain(),
      framing: framing?.toDomain(),
      reflection: reflection?.toDomain(),
      readings: refs,
      questions: [
        for (final q in questions)
          // A question about a passage the step does not read is an authoring
          // error, reported by the content checker; it is never asked.
          for (final ref in refs.where((r) => r.targetId == q.passage).take(1))
            StepQuestion(
              id: q.id,
              prompt: q.prompt.toDomain(),
              answer: q.answer.toDomain(),
              wrong: [for (final w in q.wrong) w.toDomain()],
              reading: ref,
              evidence: q.evidence.toDomain(),
            ),
      ],
    );
  }
}
