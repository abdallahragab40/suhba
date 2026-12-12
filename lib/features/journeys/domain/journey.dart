import 'package:suhba/app/router/routes.dart';
import 'package:suhba/features/reading_progress/domain/reading_progress.dart';
import 'package:suhba/shared/content/domain/content_target.dart';
import 'package:suhba/shared/content/domain/localized_text.dart';
import 'package:suhba/shared/content/domain/review.dart';

enum StepRefType {
  companionSection,
  storyChapter,
  seerahChapter,
  seerahTopic,
  prophetSection,
}

/// References an existing passage; journey files never duplicate its prose.
class StepRef {
  const StepRef({required this.type, required this.targetId, this.parentId});

  final StepRefType type;
  final String targetId;
  final String? parentId;

  ProgressTarget get progressTarget => switch (type) {
    StepRefType.companionSection => ProgressTarget.section,
    StepRefType.storyChapter => ProgressTarget.chapter,
    StepRefType.seerahChapter => ProgressTarget.seerahChapter,
    StepRefType.seerahTopic => ProgressTarget.seerahTopic,
    StepRefType.prophetSection => ProgressTarget.prophetSection,
  };

  String get route => switch (type) {
    StepRefType.companionSection => AppRoutes.section(parentId!, targetId),
    StepRefType.storyChapter => AppRoutes.chapter(parentId!, targetId),
    StepRefType.seerahChapter => AppRoutes.seerahChapter(targetId),
    StepRefType.seerahTopic => AppRoutes.seerahTopic(targetId),
    StepRefType.prophetSection => AppRoutes.prophetSection(parentId!, targetId),
  };

  ContentTarget get target => switch (type) {
    StepRefType.companionSection => ContentTarget.section(parentId!, targetId),
    StepRefType.storyChapter => ContentTarget.chapter(parentId!, targetId),
    StepRefType.seerahChapter => ContentTarget.seerahChapter(targetId),
    StepRefType.seerahTopic => ContentTarget.seerahTopic(targetId),
    StepRefType.prophetSection => ContentTarget.prophetSection(
      parentId!,
      targetId,
    ),
  };
}

/// A question an editor wrote about one of a step's passages. The content
/// checker refuses it unless [evidence] is in that passage word for word.
class StepQuestion {
  const StepQuestion({
    required this.id,
    required this.prompt,
    required this.answer,
    required this.wrong,
    required this.reading,
    required this.evidence,
  });

  /// Stable: spaced review finds the question again by it.
  final String id;
  final LocalizedText prompt;
  final LocalizedText answer;
  final List<LocalizedText> wrong;

  /// The passage that answers it, one of the step's own readings.
  final StepRef reading;

  /// The words of the passage that answer it, shown after answering.
  final LocalizedText evidence;
}

class JourneyStep {
  const JourneyStep({
    required this.id,
    required this.title,
    required this.readings,
    this.framing,
    this.reflection,
    this.questions = const [],
  });

  /// Stable across editorial reordering; progress must not use array indices.
  final String id;
  final LocalizedText title;
  final List<StepRef> readings;
  final LocalizedText? framing;
  final LocalizedText? reflection;
  final List<StepQuestion> questions;
}

class Journey {
  const Journey({
    required this.id,
    required this.title,
    required this.description,
    required this.steps,
    required this.review,
  });

  final String id;
  final LocalizedText title;
  final LocalizedText description;
  final List<JourneyStep> steps;
  final ReviewInfo review;
}
