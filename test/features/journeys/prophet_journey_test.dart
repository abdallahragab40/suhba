import 'package:flutter_test/flutter_test.dart';
import 'package:suhba/app/router/routes.dart';
import 'package:suhba/features/journeys/domain/journey.dart';
import 'package:suhba/features/journeys/domain/journey_questions.dart';
import 'package:suhba/features/journeys/domain/journey_reading.dart';
import 'package:suhba/features/quiz/domain/quiz_generator.dart';
import 'package:suhba/features/quiz/domain/quiz_question.dart';
import 'package:suhba/features/quiz/presentation/quiz_providers.dart';
import 'package:suhba/features/reading_progress/domain/reading_progress.dart';
import 'package:suhba/shared/content/domain/content_target.dart';
import 'package:suhba/shared/content/domain/localized_text.dart';
import 'package:suhba/shared/content/providers.dart';

import '../../helpers/app_harness.dart';

/// A journey step that reads the prophets' passages.
void main() {
  late AppUnderTest app;
  late QuizContent quiz;

  setUpAll(() async {
    app = AppUnderTest();
    quiz = await app.container.read(quizContentProvider.future);
  });

  const ref = StepRef(
    type: StepRefType.prophetSection,
    targetId: 'yunus.whale',
    parentId: 'yunus',
  );

  JourneyStep step(List<StepRef> readings) => JourneyStep(
    id: 'test.step',
    title: const LocalizedText(ar: 'خطوة'),
    readings: readings,
  );

  List<StepRef> sectionsOf(String id) => [
    for (final s in quiz.prophets.firstWhere((p) => p.id == id).sections)
      StepRef(type: StepRefType.prophetSection, targetId: s.id, parentId: id),
  ];

  test('a prophet passage opens, is tracked and is found like the others', () {
    expect(ref.route, AppRoutes.prophetSection('yunus', 'yunus.whale'));
    expect(ref.progressTarget, ProgressTarget.prophetSection);
    expect(
      ref.target,
      const ContentTarget.prophetSection('yunus', 'yunus.whale'),
    );
  });

  test('the passage resolves to its title and text', () async {
    final reading = await resolveJourneyReading(
      app.container.read(contentRepositoryProvider),
      ref,
    );
    expect(reading?.title.ar, 'في بطن الحوت');
    expect(reading?.wordCount, greaterThan(50));
  });

  test('a step that reads every passage of a prophet asks about him, and '
      'one passage asks nothing', () {
    final whole = journeyQuestions(quiz, step(sectionsOf('yunus')));
    expect(whole, hasLength(3));
    for (final q in whole) {
      expect(q.provenance?.type, QuizSourceType.prophet);
      expect(q.provenance?.recordId, 'yunus');
      expect(prophetJourneyKinds, contains(q.kind));
    }
    // A kind at a time: not three story-order questions.
    expect(whole.map((q) => q.kind).toSet().length, greaterThan(1));

    expect(journeyQuestions(quiz, step([ref])), isEmpty);
    final ibrahim = sectionsOf('ibrahim');
    expect(journeyQuestions(quiz, step(ibrahim.take(2).toList())), isEmpty);
  });

  test('a question written for the passage comes first', () {
    const written = StepQuestion(
      id: 'test.step.whale',
      prompt: LocalizedText(ar: 'سؤال؟'),
      answer: LocalizedText(ar: 'أ'),
      wrong: [
        LocalizedText(ar: 'ب'),
        LocalizedText(ar: 'ج'),
        LocalizedText(ar: 'د'),
      ],
      reading: ref,
      evidence: LocalizedText(ar: 'الشاهد'),
    );
    JourneyStep asking(List<StepRef> readings) => JourneyStep(
      id: 'test.step',
      title: const LocalizedText(ar: 'خطوة'),
      readings: readings,
      questions: const [written],
    );
    final one = journeyQuestions(quiz, asking([ref])).single;
    expect(one.key, 'passage:test.step.whale');
    expect(one.route, ref.route);
    expect(one.explanation, written.evidence);
    expect((one.answer as TextChoice).text, written.answer);

    final whole = journeyQuestions(quiz, asking(sectionsOf('yunus')));
    expect(whole, hasLength(3));
    expect(whole.first.key, one.key);
  });

  test('the shared bank gives a step the same questions', () {
    final readings = sectionsOf('nuh');
    final bank = journeyBank(quiz, stories: false, prophets: true);
    expect(
      journeyQuestions(quiz, step(readings), bank: bank).map((q) => q.key),
      journeyQuestions(quiz, step(readings)).map((q) => q.key),
    );
  });
}
