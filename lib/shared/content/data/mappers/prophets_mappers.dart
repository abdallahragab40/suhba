import 'package:suhba/shared/content/data/dto/prophets_dto.dart';
import 'package:suhba/shared/content/data/mappers/content_mappers.dart';
import 'package:suhba/shared/content/data/mappers/revision.dart';
import 'package:suhba/shared/content/domain/citation.dart';
import 'package:suhba/shared/content/domain/content_block.dart';
import 'package:suhba/shared/content/domain/prophets.dart';

// DTO → domain for «قصص الأنبياء».

extension ProphetsDtoMapper on ProphetsDto {
  ProphetsCollection toDomain() => ProphetsCollection(
    title: title.toDomain(),
    subtitle: subtitle.toDomain(),
    introduction: [for (final b in introduction) b.toDomain()],
    prophetIds: prophetIds,
    methodology: methodology.toDomain(),
    references: references,
    review: review.toDomain(),
    visualIds: visualIds,
  );
}

extension ProphetDtoMapper on ProphetDto {
  /// The prophet as number [number] of the reading order.
  Prophet toDomain({required int number}) => Prophet(
    id: id,
    number: number,
    name: name.toDomain(),
    summary: summary.toDomain(),
    references: references,
    sections: [
      for (final s in sections)
        ProphetSection(
          id: s.id,
          title: s.title.toDomain(),
          blocks: [for (final b in s.blocks) b.toDomain()],
          revision: contentRevision(s.toJson()),
        ),
    ],
    review: review.toDomain(),
    epithet: epithet?.toDomain(),
    sentTo: sentTo?.toDomain(),
    surahs: surahs,
    placeIds: placeIds,
    visualIds: visualIds,
    overview: [
      for (final f in overview)
        OverviewFact(
          text: f.text.toDomain(),
          reliability: f.reliability,
          citations: citationsToDomain(f.citations),
          sectionId: f.sectionId,
        ),
    ],
  );

  /// The index entry built from this prophet (used by the content build).
  ProphetSummaryDto toSummary() => ProphetSummaryDto(
    id: id,
    name: name,
    summary: summary,
    review: review,
    sectionCount: sections.length,
    wordCount: proseWordCount([
      for (final s in sections) ...s.blocks.map((b) => b.toDomain()),
    ]),
    epithet: epithet,
    sentTo: sentTo,
  );
}

extension ProphetsIndexDtoMapper on ProphetsIndexDto {
  ProphetsIndex toDomain() => ProphetsIndex(
    collection: collection.toDomain(),
    prophets: [
      for (final (i, p) in prophets.indexed)
        ProphetSummary(
          id: p.id,
          number: i + 1,
          name: p.name.toDomain(),
          summary: p.summary.toDomain(),
          review: p.review.toDomain(),
          sectionCount: p.sectionCount,
          wordCount: p.wordCount,
          epithet: p.epithet?.toDomain(),
          sentTo: p.sentTo?.toDomain(),
        ),
    ],
  );
}
