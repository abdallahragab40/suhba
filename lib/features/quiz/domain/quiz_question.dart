import 'package:suhba/core/domain/historical_date.dart';
import 'package:suhba/shared/content/domain/companion.dart';
import 'package:suhba/shared/content/domain/localized_text.dart';

/// Which questions a round draws from.
enum QuizMode {
  /// Everything.
  mixed,

  /// The Companions: names, kunyas, titles, family, deaths, stories.
  companions,

  /// The Seerah: events, dates, places and the order of chapters.
  seerah,

  /// The prophets: epithets, the peoples they were sent to, and the order
  /// of their stories.
  prophets,
}

/// The kinds of question the generator writes. Each is phrased by the UI
/// from the question's [QuizQuestion.subject].
enum QuizKind {
  /// Who has this kunya? (subject: the kunya)
  companionByKunya(QuizMode.companions),

  /// What is this companion's kunya? (subject: the name)
  kunyaOfCompanion(QuizMode.companions),

  /// Who bore this title? (subject: the title)
  companionByTitle(QuizMode.companions),

  /// Where did this companion die? (subject: the name)
  deathPlace(QuizMode.companions),

  /// Which of these is one of a closed group? (subject: the group)
  memberOfCategory(QuizMode.companions),

  /// Who is this companion's father? (subject: the name)
  fatherOf(QuizMode.companions),

  /// Who is this companion's mother? (subject: the name)
  motherOf(QuizMode.companions),

  /// Which of these companions is in this story? (subject: the title)
  companionInStory(QuizMode.companions),

  /// In which year was this event? (subject: the event)
  eventYear(QuizMode.seerah),

  /// Which of these events came first? (no subject)
  earliestEvent(QuizMode.seerah),

  /// Where did this event take place? (subject: the event)
  eventPlace(QuizMode.seerah),

  /// Which of these events took place here? (subject: the place)
  eventAtPlace(QuizMode.seerah),

  /// Which of these Seerah chapters comes first? (no subject)
  earliestChapter(QuizMode.seerah),

  /// Which prophet bears this epithet? (subject: the epithet)
  prophetByEpithet(QuizMode.prophets),

  /// What is this prophet's epithet? (subject: the name)
  epithetOfProphet(QuizMode.prophets),

  /// To whom was this prophet sent? (subject: the name)
  peopleOfProphet(QuizMode.prophets),

  /// Which prophet was sent to this people? (subject: the people)
  prophetOfPeople(QuizMode.prophets),

  /// Which of these came first in this prophet's story? (subject: the name)
  earliestStoryStep(QuizMode.prophets),

  /// A question written for a passage (subject: the question itself). Asked
  /// in the journey step that reads the passage and in review, never in a
  /// quiz round, where its passage has not just been read.
  passage(QuizMode.mixed);

  const QuizKind(this.mode);

  /// The themed mode this kind belongs to (it is also in [QuizMode.mixed]).
  final QuizMode mode;
}

/// The structured record containing the fact. This deliberately does not
/// claim a biography section contains a fact recorded only in its metadata.
enum QuizSourceType {
  companion,
  story,
  event,
  seerahChapter,
  seerahTopic,
  prophet,
}

class QuizProvenance {
  const QuizProvenance(this.type, this.recordId, this.field);

  final QuizSourceType type;
  final String recordId;
  final String field;

  String get route => switch (type) {
    QuizSourceType.companion => '/companions/$recordId',
    QuizSourceType.story => '/stories/$recordId',
    QuizSourceType.event => '/events/$recordId',
    QuizSourceType.seerahChapter => '/seerah/chapters/$recordId',
    QuizSourceType.seerahTopic => '/seerah/topics/$recordId',
    QuizSourceType.prophet => '/prophets/$recordId',
  };

  @override
  bool operator ==(Object other) =>
      other is QuizProvenance &&
      other.type == type &&
      other.recordId == recordId &&
      other.field == field;

  @override
  int get hashCode => Object.hash(type, recordId, field);
}

/// One answer on offer.
sealed class QuizChoice {
  const QuizChoice();
}

/// A name, title, place or other text from the content.
final class TextChoice extends QuizChoice {
  const TextChoice(this.text);

  final LocalizedText text;

  @override
  bool operator ==(Object other) => other is TextChoice && other.text == text;

  @override
  int get hashCode => text.hashCode;
}

/// A year, shown with the app's date formatting.
final class DateChoice extends QuizChoice {
  const DateChoice(this.date);

  final HistoricalDate date;

  @override
  bool operator ==(Object other) => other is DateChoice && other.date == date;

  @override
  int get hashCode => date.hashCode;
}

/// A question with one correct answer among its [choices]. Everything in it
/// comes from the content: the generator never writes facts of its own.
class QuizQuestion {
  const QuizQuestion({
    required this.key,
    required this.kind,
    required this.choices,
    required this.correct,
    this.subject,
    this.subjectGender,
    this.explanation,
    this.route,
    this.provenance,
  });

  /// Stable across rounds (kind and subject ids), so recently asked
  /// questions can be avoided.
  final String key;
  final QuizKind kind;

  /// What the question is about, e.g. a name, an event or a group.
  final LocalizedText? subject;

  /// For agreement in the question ("توفي" or "توفيت"), when it is a person.
  final Gender? subjectGender;

  final List<QuizChoice> choices;

  /// Index of the correct answer in [choices].
  final int correct;

  /// A line from the content shown after answering.
  final LocalizedText? explanation;

  /// Where to read more about it.
  final String? route;

  final QuizProvenance? provenance;

  QuizChoice get answer => choices[correct];
}
