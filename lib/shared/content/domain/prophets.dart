import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:suhba/shared/content/domain/citation.dart';
import 'package:suhba/shared/content/domain/content_block.dart';
import 'package:suhba/shared/content/domain/localized_text.dart';
import 'package:suhba/shared/content/domain/review.dart';

part 'prophets.freezed.dart';

/// The section «قصص الأنبياء»: from Adam to the last of them, Muhammad ﷺ,
/// whose own life is the Seerah section and is not repeated here.
@freezed
abstract class ProphetsCollection with _$ProphetsCollection {
  const factory ProphetsCollection({
    required LocalizedText title,
    required LocalizedText subtitle,
    required List<ContentBlock> introduction,
    required List<String> prophetIds,
    required LocalizedText methodology,
    required List<String> references,
    required ReviewInfo review,
    @Default(<String>[]) List<String> visualIds,
  }) = _ProphetsCollection;
}

/// The light version of a prophet used by the hub, search and lists.
@freezed
abstract class ProphetSummary with _$ProphetSummary {
  const factory ProphetSummary({
    required String id,

    /// 1-based position in the reading order.
    required int number,
    required LocalizedText name,
    required LocalizedText summary,
    required ReviewInfo review,
    required int sectionCount,
    required int wordCount,
    LocalizedText? epithet,
    LocalizedText? sentTo,
  }) = _ProphetSummary;
}

/// One passage of a prophet's story.
@freezed
abstract class ProphetSection with _$ProphetSection {
  const factory ProphetSection({
    required String id,
    required LocalizedText title,
    required List<ContentBlock> blocks,

    /// Fingerprint of the passage; changes whenever it is edited.
    required String revision,
  }) = _ProphetSection;
}

@freezed
abstract class Prophet with _$Prophet {
  const factory Prophet({
    required String id,
    required int number,
    required LocalizedText name,
    required LocalizedText summary,
    required List<String> references,
    required List<ProphetSection> sections,
    required ReviewInfo review,
    LocalizedText? epithet,
    LocalizedText? sentTo,
    @Default(<int>[]) List<int> surahs,
    @Default(<String>[]) List<String> placeIds,
    @Default(<String>[]) List<String> visualIds,

    /// «في سطور», read aloud with the prophet's film.
    @Default(<OverviewFact>[]) List<OverviewFact> overview,
  }) = _Prophet;
}

@freezed
abstract class ProphetsIndex with _$ProphetsIndex {
  const factory ProphetsIndex({
    required ProphetsCollection collection,
    required List<ProphetSummary> prophets,
  }) = _ProphetsIndex;
}
