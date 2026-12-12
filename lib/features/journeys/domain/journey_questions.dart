import 'dart:math';

import 'package:suhba/features/journeys/domain/journey.dart';
import 'package:suhba/features/quiz/domain/quiz_generator.dart';
import 'package:suhba/features/quiz/domain/quiz_question.dart';

/// The kinds a prophet's record answers: asked in a step that reads every
/// passage of his story, never one passage of it.
const prophetJourneyKinds = [
  QuizKind.prophetByEpithet,
  QuizKind.epithetOfProphet,
  QuizKind.peopleOfProphet,
  QuizKind.prophetOfPeople,
  QuizKind.earliestStoryStep,
];

/// The questions a journey step may ask, drawn from [bank] when given.
List<QuizQuestion> journeyBank(
  QuizContent content, {
  required bool stories,
  required bool prophets,
}) {
  final generator = QuizGenerator(content, random: Random(0));
  return [
    if (stories) ...generator.questionsOf(QuizKind.companionInStory),
    if (prophets)
      for (final kind in prophetJourneyKinds) ...generator.questionsOf(kind),
  ];
}

/// How many questions a step asks at most.
const journeyStepQuestions = 3;

/// The questions written for the step's own passages come first; those drawn
/// from records fill what is left. Only a complete story supports its
/// record-level participation questions: companion metadata and chapter-order
/// comparisons cannot honestly be attributed to an arbitrary subsection. A
/// step with neither keeps its reflection alone. Never fill a step with
/// unrelated facts.
List<QuizQuestion> journeyQuestions(
  QuizContent content,
  JourneyStep step, {
  List<QuizQuestion>? bank,
}) {
  final picked = QuizGenerator(
    content,
    random: Random(0),
  ).passageQuestions(step).take(journeyStepQuestions).toList();
  final wholeStories = {
    for (final story in content.stories)
      if (story.chapters.isNotEmpty &&
          story.chapters.every(
            (chapter) => step.readings.any(
              (r) =>
                  r.type == StepRefType.storyChapter &&
                  r.parentId == story.id &&
                  r.targetId == chapter.id,
            ),
          ))
        story.id,
  };
  final wholeProphets = {
    for (final prophet in content.prophets)
      if (prophet.sections.isNotEmpty &&
          prophet.sections.every(
            (section) => step.readings.any(
              (r) =>
                  r.type == StepRefType.prophetSection &&
                  r.parentId == prophet.id &&
                  r.targetId == section.id,
            ),
          ))
        prophet.id,
  };
  if (wholeStories.isEmpty && wholeProphets.isEmpty) return picked;
  bool fits(QuizQuestion q) => switch (q.provenance) {
    QuizProvenance(type: QuizSourceType.story, :final recordId) =>
      q.kind == QuizKind.companionInStory && wholeStories.contains(recordId),
    QuizProvenance(type: QuizSourceType.prophet, :final recordId) =>
      prophetJourneyKinds.contains(q.kind) && wholeProphets.contains(recordId),
    _ => false,
  };
  final questions =
      (bank ??
              journeyBank(
                content,
                stories: wholeStories.isNotEmpty,
                prophets: wholeProphets.isNotEmpty,
              ))
          .where(fits)
          .toList()
        ..sort((a, b) => a.key.compareTo(b.key));
  // A kind at a time, so a step whose prophet has many story-order
  // questions still asks about his epithet and his people.
  final byKind = <QuizKind, List<QuizQuestion>>{};
  for (final q in questions) {
    (byKind[q.kind] ??= []).add(q);
  }
  for (var round = 0; picked.length < journeyStepQuestions; round++) {
    final before = picked.length;
    for (final list in byKind.values) {
      if (round < list.length && picked.length < journeyStepQuestions) {
        picked.add(list[round]);
      }
    }
    if (picked.length == before) break;
  }
  return picked;
}
