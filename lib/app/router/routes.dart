/// Every route path in the app. Build locations with these helpers rather
/// than string literals.
///
/// Path parameters are stable ASCII data IDs (slugs), never display text, so
/// links do not depend on the digit style or the locale.
abstract final class AppRoutes {
  // Tab roots.
  static const home = '/home';
  static const prophets = '/prophets';
  static const seerah = '/seerah';
  static const companions = '/companions';
  static const explore = '/explore';

  /// «مكتبتي» was a tab until 2.5; its old paths redirect to [library]
  /// and [settingsHistory].
  static const saved = '/saved';
  static const settings = '/settings';

  /// «مكتبتي»: saved items, unfinished reading, journeys, review and
  /// history, opened from Settings.
  static const library = '$settings/library';

  // The prophets (2.5).
  static String prophet(String id) => '$prophets/${_id(id)}';
  static String prophetSection(String prophetId, String sectionId) =>
      '${prophet(prophetId)}/sections/${_id(sectionId)}';

  // Companions (M2–M3).

  /// The directory, optionally filtered to one category.
  static String companionsInCategory(String? categoryId) => categoryId == null
      ? companions
      : Uri(
          path: companions,
          queryParameters: {'category': _id(categoryId)},
        ).toString();

  static String companion(String id) => '$companions/${_id(id)}';
  static String section(String companionId, String sectionId) =>
      '${companion(companionId)}/sections/${_id(sectionId)}';
  static String timeline(String companionId) =>
      '${companion(companionId)}/timeline';

  // Stories (M3).
  static const stories = '/stories';
  static String story(String id) => '$stories/${_id(id)}';
  static String chapter(String storyId, String chapterId) =>
      '${story(storyId)}/chapters/${_id(chapterId)}';

  // The Seerah (Revision 4).
  static String seerahChapter(String id) => '$seerah/chapters/${_id(id)}';
  static String seerahTopic(String id) => '$seerah/topics/${_id(id)}';
  static const seerahTimeline = '$seerah/timeline';

  // Shared records, opened above the tabs so back returns to the origin.
  static String event(String id) => '/events/${_id(id)}';
  static String place(String id) => '/places/${_id(id)}';
  static String visual(String id) => '/visuals/${_id(id)}';

  /// Visiting Madinah and Makkah, optionally opened on one city.
  static const visitRoot = '/visit';
  static String visit({String? city}) => city == null
      ? visitRoot
      : Uri(path: visitRoot, queryParameters: {'city': _id(city)}).toString();

  /// The relationship explorer, optionally showing one companion's or one
  /// person's relations.
  static const relationsRoot = '/relations';
  static String relations({String? companionId, String? personId}) =>
      companionId == null && personId == null
      ? relationsRoot
      : Uri(
          path: relationsRoot,
          queryParameters: {
            if (companionId != null) 'companion': _id(companionId),
            if (personId != null) 'person': _id(personId),
          },
        ).toString();

  static const journeys = '/journeys';
  static String journey(String id) => '$journeys/${_id(id)}';
  static String journeyStep(String id, String stepId) =>
      '${journey(id)}/steps/${_id(stepId)}';

  // Sources, search and settings pages (M2–M4).
  static String source(String id) => '/sources/${_id(id)}';
  static const search = '/search';

  /// The glossary (E3), above the tabs.
  static const glossary = '/glossary';

  /// The quiz, and a round in one of its modes.
  static const review = '/review';
  static const learned = '$review/learned';
  static const quiz = '/quiz';
  static String quizPlay(String mode) => '$quiz/${_id(mode)}';
  static const about = '$settings/about';

  /// The page that announces a newer version in the store.
  static const update = '/update';

  /// Reading history, opened from Settings or «مكتبتي».
  static const settingsReminder = '$settings/reminder';
  static const settingsHistory = '$settings/history';
  static const sourcesDirectory = '$settings/sources';

  static final _slug = RegExp(r'^[a-z0-9]+(?:[-.][a-z0-9]+)*$');

  static String _id(String id) {
    if (!_slug.hasMatch(id)) {
      throw ArgumentError.value(id, 'id', 'Route IDs must be ASCII slugs');
    }
    return id;
  }
}
