// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Suhba';

  @override
  String get designGalleryTitle => 'Design system gallery';

  @override
  String get themeModeSystem => 'System default';

  @override
  String get themeModeLight => 'Light theme';

  @override
  String get themeModeDark => 'Dark theme';

  @override
  String get changeThemeTooltip => 'Change theme';

  @override
  String get tabHome => 'Home';

  @override
  String get tabCompanions => 'Companions';

  @override
  String get tabSaved => 'My library';

  @override
  String get tabSettings => 'Settings';

  @override
  String get underConstructionTitle => 'Coming soon';

  @override
  String get underConstructionMessage =>
      'This screen will be added in a later development stage.';

  @override
  String get notFoundTitle => 'Page not found';

  @override
  String get notFoundMessage => 'The link may be outdated or incorrect.';

  @override
  String get goHome => 'Back to home';

  @override
  String get errorTitle => 'This content could not be shown';

  @override
  String get errorMessage =>
      'Something unexpected went wrong. Please try again.';

  @override
  String get retry => 'Try again';

  @override
  String get loading => 'Loading';

  @override
  String get reliabilityEstablished => 'Established';

  @override
  String get reliabilityReported => 'Historical report';

  @override
  String get reliabilityDisputed => 'Disputed';

  @override
  String get reliabilityUnknown => 'Unknown';

  @override
  String reliabilitySemantics(String level) {
    return 'Reliability: $level';
  }

  @override
  String get reliabilityProvisional =>
      'Provisional classification, awaiting review';

  @override
  String dateHijriYear(String year) {
    return '$year AH';
  }

  @override
  String dateBeforeHijraYear(String year) {
    return '$year BH';
  }

  @override
  String dateGregorianYear(String year) {
    return '$year CE';
  }

  @override
  String dateHijriRange(String start, String end) {
    return '$start–$end AH';
  }

  @override
  String dateBeforeHijraRange(String start, String end) {
    return '$start–$end BH';
  }

  @override
  String dateGregorianRange(String start, String end) {
    return '$start–$end CE';
  }

  @override
  String dateSpan(String start, String end) {
    return '$start – $end';
  }

  @override
  String dateDayMonthYear(String day, String month, String year) {
    return '$day $month $year';
  }

  @override
  String dateMonthYear(String month, String year) {
    return '$month $year';
  }

  @override
  String dateApprox(String date) {
    return 'c. $date';
  }

  @override
  String dateWithGregorian(String hijri, String gregorian) {
    return '$hijri / $gregorian';
  }

  @override
  String get dateUnknown => 'Not reliably known';

  @override
  String hijriMonthName(String month) {
    String _temp0 = intl.Intl.selectLogic(month, {
      '1': 'Muharram',
      '2': 'Safar',
      '3': 'Rabi al-Awwal',
      '4': 'Rabi al-Akhir',
      '5': 'Jumada al-Ula',
      '6': 'Jumada al-Akhirah',
      '7': 'Rajab',
      '8': 'Shaban',
      '9': 'Ramadan',
      '10': 'Shawwal',
      '11': 'Dhu al-Qadah',
      '12': 'Dhu al-Hijjah',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String quranRef(String surah, String ayah) {
    return '$surah $ayah';
  }

  @override
  String quranRefRange(String surah, String from, String to) {
    return '$surah $from–$to';
  }

  @override
  String percent(String value) {
    return '$value%';
  }

  @override
  String get draftBadge => 'Draft';

  @override
  String get draftBannerTitle => 'Content under review';

  @override
  String get draftBannerMessage =>
      'Scholarly approval is pending. See About for the review method.';

  @override
  String get directoryAll => 'All';

  @override
  String get directoryEmpty => 'No companions in this category yet.';

  @override
  String get companionNotFound => 'This companion could not be found.';

  @override
  String get backToDirectory => 'Back to companions';

  @override
  String get profileAtAGlance => 'At a glance';

  @override
  String get profileBirth => 'Birth';

  @override
  String get profileDeath => 'Death';

  @override
  String get profileDeathPlace => 'Place of death';

  @override
  String get profileSectionsKicker => 'Biography';

  @override
  String profileSectionsTitle(String gender) {
    return 'Chapters of the biography';
  }

  @override
  String get profileTimelineKicker => 'Chronology';

  @override
  String get profileTimelineTitle => 'Moments in his life';

  @override
  String get profileTimelineTitleFemale => 'Moments in her life';

  @override
  String get profileStoriesKicker => 'Stories';

  @override
  String get profileStoriesTitle => 'Stories from the biography';

  @override
  String get profileRelatedKicker => 'Connections';

  @override
  String get profileRelatedTitle => 'Related people';

  @override
  String get profileReferencesKicker => 'Sources';

  @override
  String profileReferencesTitle(String gender) {
    return 'References for this biography';
  }

  @override
  String get relationFather => 'Father';

  @override
  String get relationMother => 'Mother';

  @override
  String get relationChild => 'Child';

  @override
  String get relationSpouse => 'Spouse';

  @override
  String get relationSibling => 'Sibling';

  @override
  String get relationRelative => 'Relative';

  @override
  String get relationTeacher => 'Teacher';

  @override
  String get relationStudent => 'Student';

  @override
  String get relationBrotherhood => 'Brother in the Mu\'akhat';

  @override
  String get citationsTitle => 'Sources for this information';

  @override
  String citationsButton(String count) {
    return 'Show sources ($count)';
  }

  @override
  String get citationLocatorPending => 'Exact location awaiting verification';

  @override
  String citationVolume(String volume) {
    return 'vol. $volume';
  }

  @override
  String citationPage(String page) {
    return 'p. $page';
  }

  @override
  String citationHadithNumber(String number) {
    return 'no. $number';
  }

  @override
  String citationAuthorDeath(String author, String year) {
    return '$author (d. $year AH)';
  }

  @override
  String citationGrading(String grade, String gradedBy) {
    return '$grade — $gradedBy';
  }

  @override
  String get gradeSahih => 'Sahih';

  @override
  String get gradeHasan => 'Hasan';

  @override
  String get gradeDaif => 'Da\'if';

  @override
  String get citationUnknownSource => 'Unknown source';

  @override
  String get citationDraftNotice => 'References under review.';

  @override
  String get reliabilityExplainEstablished =>
      'From the Qur\'an, a sahih or hasan hadith, or agreed by the historians.';

  @override
  String get reliabilityExplainReported =>
      'Reported in sira and history works; its chain has not been assessed.';

  @override
  String get reliabilityExplainDisputed =>
      'Reports differ or scholars disagree.';

  @override
  String get reliabilityExplainUnknown => 'Not reliably established.';

  @override
  String storyReadingMinutes(int count, String minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$minutes minute read',
      one: '1 minute read',
    );
    return '$_temp0';
  }

  @override
  String get profileAtAGlanceKicker => 'Introduction';

  @override
  String get readerNextSection => 'Next section';

  @override
  String get readerPreviousSection => 'Previous section';

  @override
  String get readerSectionSources => 'Sources of this section';

  @override
  String get readerSettings => 'Reading settings';

  @override
  String readerTextSize(String size) {
    return 'Reading text size: $size';
  }

  @override
  String get readerTextSample => 'This text previews the reading size.';

  @override
  String get readerDigits => 'Digits';

  @override
  String get digitsArabicIndic => 'Arabic (١٢٣)';

  @override
  String get digitsWestern => 'Western (123)';

  @override
  String quranReference(String ref) {
    return 'Allah the Exalted said — $ref';
  }

  @override
  String get quranTextPending =>
      'The verse text could not be shown just now; the reference is above.';

  @override
  String get hadithLabel => 'Hadith';

  @override
  String get reportLabel => 'Report';

  @override
  String get quoteTextPending =>
      'The text is awaiting transcription from the cited edition.';

  @override
  String get disputeLabel => 'A disputed matter';

  @override
  String disputeShowOpinions(String count) {
    return 'Show the opinions ($count)';
  }

  @override
  String disputeOpinion(String n) {
    return 'Opinion $n';
  }

  @override
  String get lessonLabel => 'A lesson';

  @override
  String lessonBasedOn(String title) {
    return 'Drawn from: $title';
  }

  @override
  String get glossaryTitle => 'Glossary';

  @override
  String get glossaryKicker => 'Term';

  @override
  String get glossaryAll => 'All terms';

  @override
  String get glossaryEmpty => 'No terms in this build.';

  @override
  String get exploreGlossaryBody =>
      'What recurring words in the Seerah mean, with sources.';

  @override
  String get sectionNotFound => 'This section could not be found.';

  @override
  String get storyNotFound => 'This story could not be found.';

  @override
  String get profileFullTimeline => 'Full timeline';

  @override
  String get timelineTitle => 'Timeline';

  @override
  String get eraPreIslam => 'Before Islam';

  @override
  String get eraMakkan => 'The Makkan period';

  @override
  String get eraMadinan => 'The Madinan period';

  @override
  String get eraAfterProphet => 'After the Prophet ﷺ';

  @override
  String get eraKicker => 'Period';

  @override
  String timelineOpenSection(String gender) {
    return 'Read in the biography';
  }

  @override
  String timelineEvent(String name) {
    return 'Event: $name';
  }

  @override
  String get storyChaptersKicker => 'Chapters';

  @override
  String get storyChaptersTitle => 'The story\'s chapters';

  @override
  String get storyStart => 'Start reading';

  @override
  String storyChapterOf(String n, String total) {
    return 'Chapter $n of $total';
  }

  @override
  String get storyNextChapter => 'Next chapter';

  @override
  String get storyPreviousChapter => 'Previous chapter';

  @override
  String get storyEnd => 'The end of the story';

  @override
  String get storyCompanions => 'Companions in this story';

  @override
  String get bookmarkAdd => 'Save';

  @override
  String get bookmarkRemove => 'Remove from saved';

  @override
  String get bookmarkSaved => 'Saved';

  @override
  String get bookmarkRemoved => 'Removed from saved';

  @override
  String get continueKicker => 'Continue';

  @override
  String get continueTitle => 'Continue reading';

  @override
  String progressRead(String percent) {
    return '$percent read';
  }

  @override
  String get savedKicker => 'Saved';

  @override
  String get savedTitle => 'What you saved';

  @override
  String get savedCompanions => 'Companions';

  @override
  String get savedSections => 'Biography sections';

  @override
  String get savedStories => 'Stories';

  @override
  String get savedChapters => 'Story chapters';

  @override
  String get savedEmptyTitle => 'Nothing saved yet';

  @override
  String get savedEmptyMessage =>
      'Save a companion, a biography section or a story to find it here.';

  @override
  String get searchTooltip => 'Search';

  @override
  String get searchHint => 'Search names, titles or phrases…';

  @override
  String get searchStart =>
      'Search companions\' names, titles and kunyas, and the headings and text of biographies and stories.';

  @override
  String searchNoResults(String query) {
    return 'No results for “$query”';
  }

  @override
  String get searchRecent => 'Recent searches';

  @override
  String get searchClear => 'Clear';

  @override
  String get searchKindCompanions => 'Companions';

  @override
  String get searchKindStories => 'Stories';

  @override
  String get searchKindSections => 'Biography sections';

  @override
  String get searchKindChapters => 'Story chapters';

  @override
  String homeFeaturedKicker(String gender) {
    return 'Companion of the day';
  }

  @override
  String homeReadBiography(String gender) {
    return 'Read the biography';
  }

  @override
  String get homeStoriesKicker => 'Stories';

  @override
  String get homeStoriesTitle => 'Selected stories';

  @override
  String get settingsAppearance => 'Appearance';

  @override
  String get settingsHaptics => 'Touch feedback';

  @override
  String get settingsHapticsHint =>
      'Light vibrations when moving around, saving and answering quiz questions';

  @override
  String get settingsHapticsPhoneOff =>
      'Touch vibration is off in your phone\'s settings; turn it on there to feel it here';

  @override
  String get settingsReading => 'Reading';

  @override
  String get settingsContent => 'Content';

  @override
  String settingsContentVersion(String version) {
    return 'Content version: $version';
  }

  @override
  String get settingsChannelDraft => 'Sample content (draft)';

  @override
  String get settingsChannelPublished => 'Published content';

  @override
  String get settingsChannelPreview =>
      'Developer preview: content is shown as if approved; it has not been reviewed.';

  @override
  String get settingsAbout => 'About and methodology';

  @override
  String get settingsSources => 'Sources';

  @override
  String get settingsLicenses => 'Licences';

  @override
  String get feedbackTitle => 'Send feedback';

  @override
  String get feedbackHint => 'A bug, a suggestion or a content correction';

  @override
  String get rateAppTitle => 'Rate the app';

  @override
  String get rateAppHint => 'On Google Play; your rating helps others find it';

  @override
  String get rateAppHintAppStore =>
      'On the App Store; your rating helps others find it';

  @override
  String get supportTitle => 'Support Suhba';

  @override
  String get supportHint => 'An optional gift that helps it continue';

  @override
  String get supportIntro =>
      'If Suhba has helped you, a gift helps it continue, improve and stay free without ads. It unlocks nothing: everything is open to everyone. If you are young, ask your family first.';

  @override
  String supportPayment(String store) {
    return 'Paid once through $store; it is not a subscription. For a receipt or a refund, open your purchase history in $store.';
  }

  @override
  String get supportGive => 'Give a gift';

  @override
  String get supportThanks =>
      'Thank you! Your gift helps Suhba stay free for everyone.';

  @override
  String get supportPending =>
      'The store has not confirmed the payment yet. You do not need to pay again, and can check on it later.';

  @override
  String get supportRecheck => 'Check the payment';

  @override
  String get supportFailed => 'The payment was not completed. Try again.';

  @override
  String get loadingApp => 'Getting Suhba ready';

  @override
  String get feedbackSubject => 'Feedback on Suhba';

  @override
  String get feedbackBody =>
      'What did you notice?\n\n\nOn which screen or text?\n\n\nYour device:\n';

  @override
  String feedbackCopied(String email) {
    return 'No mail app found. Address copied: $email';
  }

  @override
  String get feedbackSheetIntro =>
      'Your message reaches the developer through the mail app on your device, where you see it before sending. The app sends nothing itself.';

  @override
  String get feedbackKindLabel => 'Kind of feedback';

  @override
  String get feedbackKindContent => 'Content mistake';

  @override
  String get feedbackKindBug => 'App problem';

  @override
  String get feedbackKindIdea => 'Suggestion';

  @override
  String get feedbackKindThanks => 'Thanks';

  @override
  String get feedbackMessageLabel => 'Your feedback';

  @override
  String get feedbackMessageHint => 'What did you notice, and where?';

  @override
  String get feedbackAboutPassage => 'About this text';

  @override
  String get feedbackIncludeDetails => 'Include app details';

  @override
  String feedbackDetailsHint(String details) {
    return '$details';
  }

  @override
  String get feedbackSend => 'Write it in my mail app';

  @override
  String get feedbackCopyAddress => 'Copy address';

  @override
  String feedbackAddressCopied(String email) {
    return 'Address copied: $email';
  }

  @override
  String feedbackMessageCopied(String email) {
    return 'No mail app found. Your message was copied; paste it into an email to $email';
  }

  @override
  String get feedbackDetailsHeading => 'App details';

  @override
  String feedbackDetailVersion(String version) {
    return 'Version: $version';
  }

  @override
  String feedbackDetailContent(String version) {
    return 'Content: $version';
  }

  @override
  String feedbackDetailSystem(String system) {
    return 'System: $system';
  }

  @override
  String feedbackDetailDisplay(String theme, String size) {
    return 'Display: $theme, text size $size';
  }

  @override
  String get citationReportAction => 'Report a mistake in this text';

  @override
  String get aboutIntro =>
      'Suhba is an educational app presenting the life of the Prophet ﷺ and the lives and stories of his Companions, each attributed to its sources.';

  @override
  String get aboutMethodTitle => 'Methodology';

  @override
  String get aboutMethodBody =>
      'The app follows the methodology of Ahl al-Sunnah wal-Jama\'ah in presenting biography and history. Every statement is attributed to its source, and established facts, reports, disputed matters and the unknown are kept distinct. This version focuses on biography, virtues, achievements and key events, and does not cover the details of the fitna.';

  @override
  String get aboutReliabilityTitle => 'Reliability levels';

  @override
  String get aboutReviewTitle => 'Review status';

  @override
  String get aboutReviewDraft =>
      'No qualified specialist has approved the content yet. “Preliminary review” indicates editorial checks and comparisons of reports with sources; it does not mean every claim or chain of transmission has been verified. “Draft” indicates content that has not yet had this review. Final approval remains with a qualified specialist.';

  @override
  String get aboutReviewPublished =>
      'Before publication the editors checked the published content: each report against its source, its stated standing, and the quoted text of every verse and hadith. This is an editorial review, not approval by a qualified scholar, and it does not judge every chain of transmission; if you find an error, tell us through “Send feedback” in Settings.';

  @override
  String get aboutImagesTitle => 'Images';

  @override
  String get aboutImagesBody =>
      'The app contains no images or drawings of the Companions or of the Prophet ﷺ; geometric ornament and Arabic calligraphy are used instead. It currently includes no photographs.';

  @override
  String get aboutPrivacyTitle => 'Privacy';

  @override
  String get aboutPrivacyBody =>
      'The app has no account and no ads. All content is bundled with it and works offline.\n\nIt sends data about how you use it only if you agree when it asks, and you can change your choice in Settings. If you agree, it sends Google\'s Firebase service what you open and finish in the app, and crash reports, with your device model, your approximate country or city and a random number for this copy of the app. It does not send your name or anything you type, and the data is not used for advertising.\n\nWhen it opens, it asks your device\'s store whether there is a newer version: on Android the Google Play app does this; on iPhone the app connects to Apple\'s public service to learn the latest version number, and sends it none of your data in the app.\n\nSaved items, reading and listening positions, settings and quiz scores are stored on your device only. You can clear saved items and reading positions in Settings, and deleting the app removes everything. Your device may include them in its backups, depending on your settings.\n\nThe app does not request location permission and never reads your location.\n\nWhen you share a passage or export your data, the content is handed to your device\'s share sheet and you choose where it goes. When you import, the app reads only the file you choose.\n\n“Send feedback” opens your mail app with a message to the developer, which you write and send yourself.\n\nWhen you open Settings, the app asks your device\'s store for the “Support Suhba” amounts. If you choose to pay, you pay in the store\'s own window; the app never sees your card or account.';

  @override
  String get sourceTypeQuran => 'The Qur\'an';

  @override
  String get sourceTypeHadith => 'Hadith collections';

  @override
  String get sourceTypeBiographical => 'Biographical dictionaries';

  @override
  String get sourceTypeHistory => 'Histories';

  @override
  String get sourceTypeSira => 'Sira works';

  @override
  String get sourceTypeTafsir => 'Tafsir works';

  @override
  String get sourceTypeOther => 'Other sources';

  @override
  String get savedLoadErrorMessage =>
      'Your saved items could not be loaded. Nothing was deleted; try again.';

  @override
  String get savedItemLoading => 'Loading…';

  @override
  String get savedItemLoadError => 'This item could not be loaded';

  @override
  String get savedItemUnavailableTitle => 'This item is no longer available';

  @override
  String get savedItemUnavailableMessage =>
      'It was removed from the content in an update. You can remove it from Saved.';

  @override
  String get bookmarkUpdateFailed =>
      'The change could not be saved. Try again.';

  @override
  String get progressSaveFailed => 'Your reading position could not be saved.';

  @override
  String get readerPassageChanged =>
      'This text changed since you last read it, so it opens at the start.';

  @override
  String get readerRestorePosition => 'My last position';

  @override
  String get errorUnsupportedContent =>
      'This content is in a newer format than this version of the app can read. Update the app to see it.';

  @override
  String get readerMarkComplete => 'I finished reading';

  @override
  String get readerCompleted => 'You have finished this text.';

  @override
  String get readerReadAgain => 'Read it again';

  @override
  String profileStartReading(String gender) {
    return 'Start reading';
  }

  @override
  String get profileContinueReading => 'Continue reading';

  @override
  String get profileBiographyFinishedMale =>
      'You have read his whole biography.';

  @override
  String get profileBiographyFinishedFemale =>
      'You have read her whole biography.';

  @override
  String get profileReadFromStart => 'Read it from the start';

  @override
  String get profileBiographyNotWrittenMale =>
      'His full biography has not been written yet; this profile gives a short introduction and its sources.';

  @override
  String get profileBiographyNotWrittenFemale =>
      'Her full biography has not been written yet; this profile gives a short introduction and its sources.';

  @override
  String get passageFinished => 'Finished';

  @override
  String get readerSectionContents => 'Sections';

  @override
  String get readerChapterContents => 'Chapters';

  @override
  String get readerReadingNow => 'Reading now';

  @override
  String profileSectionCount(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n sections',
      one: '1 section',
    );
    return '$_temp0';
  }

  @override
  String profileResumeDetail(String title, String percent) {
    return '$title · $percent read';
  }

  @override
  String get searchScopeAll => 'All';

  @override
  String get searchScopeCompanions => 'Companions';

  @override
  String get searchScopeBiographies => 'Biographies';

  @override
  String get searchScopeStories => 'Stories';

  @override
  String get searchIncomplete =>
      'Some content could not be loaded, so results may be incomplete.';

  @override
  String get searchFilterLabel => 'Filter results';

  @override
  String searchNoResultsIncomplete(String query) {
    return 'No results for “$query” in the content that could be loaded.';
  }

  @override
  String searchWithin(String name) {
    return 'In: $name';
  }

  @override
  String get undo => 'Undo';

  @override
  String get historyTitle => 'Reading history';

  @override
  String get historyEmpty => 'You have not finished anything yet.';

  @override
  String get historyReset => 'Reset progress';

  @override
  String get continueRemove => 'Remove from Continue reading';

  @override
  String get bookmarkRemovedUndo => 'Removed from Saved.';

  @override
  String get usageDataTitle => 'Help improve Suhba';

  @override
  String get usageDataSent =>
      'If you agree, the app sends Google\'s Firebase service the pages you open, what you finish reading, listening to and answering, and a report when something goes wrong. With it go your device model and system version, your approximate country or city, and a random number for this copy of the app.';

  @override
  String get usageDataNotSent =>
      'It does not send your name, your email or what you type in search, and this data is not used for advertising.';

  @override
  String get usageDataChoice =>
      'The whole app works if you do not agree, and you can change your choice in Settings at any time.';

  @override
  String get usageDataAgree => 'I agree';

  @override
  String get usageDataRefuse => 'I don\'t agree';

  @override
  String get usageDataYearTitle => 'What year were you born?';

  @override
  String get usageDataYearWhy =>
      'We need it before any data is sent. The app does not keep it or send it.';

  @override
  String get usageDataYearLabel => 'Year of birth';

  @override
  String get usageDataBack => 'Back';

  @override
  String get usageDataContinue => 'Continue';

  @override
  String get usageDataSetting => 'Usage data and crash reports';

  @override
  String get usageDataSettingHint =>
      'Sent to Google\'s Firebase to improve the app, without your name or anything you type';

  @override
  String get settingsYourData => 'Reading data on this device';

  @override
  String get settingsClearHistory => 'Clear reading history';

  @override
  String get settingsClearSaved => 'Clear saved items';

  @override
  String get settingsClearLearning => 'Clear review and journey progress';

  @override
  String settingsLearningCounts(String reviews, String journeys) {
    return 'Review questions: $reviews · Journeys: $journeys';
  }

  @override
  String get clearLearningTitle => 'Clear review and journey progress?';

  @override
  String get clearLearningMessage =>
      'Your answers, their review dates and your journey progress will be deleted from this device. This cannot be undone. Saved items, reading history and settings are not affected.';

  @override
  String get learningCleared => 'Review and journey progress cleared.';

  @override
  String get settingsNothingToClear => 'Nothing to clear';

  @override
  String get clearHistoryTitle => 'Clear reading history?';

  @override
  String get clearSavedTitle => 'Clear saved items?';

  @override
  String get clearConfirm => 'Clear';

  @override
  String get cancel => 'Cancel';

  @override
  String get historyCleared => 'Reading history cleared.';

  @override
  String get savedCleared => 'Saved items cleared.';

  @override
  String historyResetDone(String title) {
    return 'Progress in “$title” was reset.';
  }

  @override
  String historyFinishedOn(String date) {
    return 'Finished on $date';
  }

  @override
  String countTexts(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n texts',
      one: '1 text',
    );
    return '$_temp0';
  }

  @override
  String countItems(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n items',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String clearHistoryMessage(String what) {
    return 'The reading position and finished mark of $what will be deleted from this device. This cannot be undone. Saved items and settings are not affected.';
  }

  @override
  String clearSavedMessage(String what) {
    return '$what will be deleted from Saved on this device. This cannot be undone. Reading history and settings are not affected.';
  }

  @override
  String get tabSeerah => 'Seerah';

  @override
  String get tabExplore => 'Explore';

  @override
  String get timelineHijrahMark => 'Hijrah';

  @override
  String get timelineUndated => 'No settled date';

  @override
  String mapSemantics(String count) {
    return 'Schematic map of $count places, followed by a list of them';
  }

  @override
  String get mapZoomIn => 'Zoom in';

  @override
  String get mapZoomOut => 'Zoom out';

  @override
  String get mapNorth => 'North';

  @override
  String get mapLegendIdentified => 'Known site';

  @override
  String get mapLegendApproximate => 'Approximate site';

  @override
  String get mapLegendUncertain => 'Disputed site';

  @override
  String get mapApproximatePath => 'Link between stops, not the actual path';

  @override
  String get mapSchematicNote =>
      'A schematic map for orientation, not a survey.';

  @override
  String get mapSpreadNote =>
      'Places close together are drawn a little apart, keeping their directions.';

  @override
  String get relationCompanion => 'Companion of';

  @override
  String sequenceStep(String n) {
    return 'Step $n';
  }

  @override
  String get sequenceOrderUncertain => 'Its place in the order is not settled';

  @override
  String get sceneIllustration => 'Illustration';

  @override
  String get visualTypeTimeline => 'Timeline';

  @override
  String get visualTypeMap => 'Map';

  @override
  String get visualTypeRelationships => 'Relationships';

  @override
  String get visualTypeSequence => 'Sequence';

  @override
  String get visualTypePeriods => 'Periods';

  @override
  String get visualTypePlacePanel => 'Place panel';

  @override
  String get visualNotFound => 'This visual is not in this edition.';

  @override
  String get visualShowChart => 'Chart';

  @override
  String get visualShowList => 'List';

  @override
  String get visualNotes => 'Notes on accuracy';

  @override
  String get visualSources => 'Sources';

  @override
  String get visualOpen => 'Open';

  @override
  String get mapRouteTitle => 'Route';

  @override
  String mapRouteLeg(String from, String to) {
    return 'From $from to $to';
  }

  @override
  String visualRelationOf(String relation, String person) {
    return '$relation · $person';
  }

  @override
  String get seerahSectionName => 'The Prophetic Seerah';

  @override
  String get seerahUnavailable => 'The Seerah is not in this edition.';

  @override
  String get seerahJourneyKicker => 'Journey';

  @override
  String get seerahJourneyTitle => 'The chapters in order';

  @override
  String seerahJourneyNote(String n) {
    return '$n chapters from birth to passing, by period.';
  }

  @override
  String get seerahOpenTimeline => 'The Seerah on a timeline';

  @override
  String get seerahOpenMap => 'The Seerah on the map';

  @override
  String get seerahTopicsKicker => 'Themes';

  @override
  String get seerahTopicsTitle => 'His character and guidance ﷺ';

  @override
  String get seerahEventsKicker => 'Archive';

  @override
  String get seerahEventsTitle => 'Turning points';

  @override
  String get seerahPlacesKicker => 'Atlas';

  @override
  String get seerahPlacesTitle => 'Places of the Seerah';

  @override
  String get seerahCompanionsKicker => 'Companionship';

  @override
  String get seerahCompanionsTitle => 'Companions in this story';

  @override
  String get seerahMethodKicker => 'Method';

  @override
  String get seerahMethodTitle => 'How this Seerah is written';

  @override
  String get seerahAllSources => 'All sources';

  @override
  String seerahContinue(String title) {
    return 'Continue: $title';
  }

  @override
  String get seerahStart => 'Begin the Seerah';

  @override
  String get seerahOpenSection => 'Open the Seerah';

  @override
  String seerahProgressRead(int count, String read, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'You have read $read of $n chapters',
      one: 'You have read $read of 1 chapter',
    );
    return '$_temp0';
  }

  @override
  String get seerahProgressNone => 'Not started yet';

  @override
  String get seerahProgressDone => 'You have finished the Seerah';

  @override
  String get seerahReadAgain => 'Read it again';

  @override
  String get seerahScrollHint => 'Twelve chapters';

  @override
  String seerahChapterLabel(String number, String date) {
    return 'Chapter $number · $date';
  }

  @override
  String seerahVisualCount(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n visuals',
      one: '1 visual',
    );
    return '$_temp0';
  }

  @override
  String get coverageSample =>
      'This is a short pilot text, not yet written in full.';

  @override
  String get coverageSkeleton => 'This text has not been written yet.';

  @override
  String get coverageSampleShort => 'Pilot text';

  @override
  String get seerahFeatureKicker => 'A turning point';

  @override
  String get seerahFeatureRead => 'Read the chapter';

  @override
  String get seerahChapterNotFound => 'This chapter does not exist.';

  @override
  String get seerahTopicNotFound => 'This theme does not exist.';

  @override
  String seerahChapterOf(String number, String total, String date) {
    return 'Chapter $number of $total · $date';
  }

  @override
  String seerahTopicOf(String number, String total) {
    return 'Theme $number of $total';
  }

  @override
  String get seerahContents => 'Chapters';

  @override
  String get seerahPreviousChapter => 'Previous chapter';

  @override
  String get seerahNextChapter => 'Next chapter';

  @override
  String get seerahPreviousTopic => 'Previous theme';

  @override
  String get seerahNextTopic => 'Next theme';

  @override
  String get seerahTimelineTitle => 'The Seerah timeline';

  @override
  String get relatedEvents => 'Events in this chapter';

  @override
  String get relatedPlaces => 'Places';

  @override
  String get relatedCompanions => 'Related companions';

  @override
  String get relatedChapters => 'From the chapters';

  @override
  String get eventTypeHijrah => 'Hijrah';

  @override
  String get eventTypeBattle => 'Campaign';

  @override
  String get eventTypeTreaty => 'Treaty';

  @override
  String get eventTypePledge => 'Pledge';

  @override
  String get eventTypeAppointment => 'Appointment';

  @override
  String get eventTypeDeath => 'Death';

  @override
  String get eventTypeRevelation => 'Revelation';

  @override
  String get eventTypeMigration => 'Migration';

  @override
  String get eventTypeCommunity => 'Community';

  @override
  String get eventTypeOther => 'Event';

  @override
  String get eventPageTitle => 'Event';

  @override
  String get eventNotFound => 'This event does not exist.';

  @override
  String get eventContext => 'Context';

  @override
  String get eventOutcome => 'Outcome';

  @override
  String get eventParticipants => 'Who took part';

  @override
  String get eventInSeerah => 'In the Seerah';

  @override
  String get placePageTitle => 'Place';

  @override
  String get placeNotFound => 'This place does not exist.';

  @override
  String placeToday(String name) {
    return 'Today: $name';
  }

  @override
  String get placeOnMap => 'On the map';

  @override
  String get placeEvents => 'Events here';

  @override
  String get placeVisuals => 'Visuals showing this place';

  @override
  String get visualPageTitle => 'Visual';

  @override
  String get exploreAll => 'All';

  @override
  String get exploreEvents => 'Events';

  @override
  String get explorePlaces => 'Places';

  @override
  String get exploreVisuals => 'Visuals';

  @override
  String get exploreStories => 'Stories';

  @override
  String get exploreIntro =>
      'The event archive, the places, the visuals and the stories: start anywhere.';

  @override
  String get exploreEventsKicker => 'Archive';

  @override
  String get exploreEventsTitle => 'Event archive';

  @override
  String get exploreEventsNote =>
      'In date order, as precisely as the sources record them.';

  @override
  String get exploreBeforeHijrah => 'Before the Hijrah';

  @override
  String get exploreAfterHijrah => 'After the Hijrah';

  @override
  String get exploreVisualsKicker => 'Visuals';

  @override
  String get exploreVisualsTitle => 'Maps, timelines and relationships';

  @override
  String get explorePlacesKicker => 'Atlas';

  @override
  String get explorePlacesTitle => 'Places';

  @override
  String get exploreStoriesKicker => 'Stories';

  @override
  String get exploreStoriesTitle => 'Stories';

  @override
  String get savedSeerahChapters => 'Seerah chapters';

  @override
  String get savedSeerahTopics => 'Seerah themes';

  @override
  String homeDiscoverTitle(String gender) {
    return 'Meet a companion';
  }

  @override
  String get searchKindSeerahChapters => 'Seerah chapters';

  @override
  String get searchKindSeerahTopics => 'Seerah themes';

  @override
  String get searchKindEvents => 'Events';

  @override
  String get searchKindPlaces => 'Places';

  @override
  String get searchScopeSeerah => 'Seerah';

  @override
  String get searchScopeArchive => 'Events and places';

  @override
  String get profileConnectionsKicker => 'In the Seerah';

  @override
  String get profileConnectionsTitle => 'In the chapters and events';

  @override
  String get profileEvents => 'Shared events';

  @override
  String get profileVisuals => 'Visuals';

  @override
  String get quranTextSource => 'Uthmani text from the Tanzil Project';

  @override
  String get sourcesQuranTextTitle => 'The Qur\'an text';

  @override
  String sourcesQuranTextBody(String url) {
    return 'Verses are shown in the Uthmani script from the Tanzil Project ($url), unchanged, under the Creative Commons Attribution 3.0 licence. The app stores only the quoted verses and shows them offline.';
  }

  @override
  String get sourcesQuranNotice => 'Licence notice';

  @override
  String get relationsTitle => 'Relations and lineage';

  @override
  String get relationsIntro =>
      'Who is related to whom in the Seerah: lineage, marriage, companionship and brotherhood, each with its source. Every relation appears under both people.';

  @override
  String relationsFilteredTitle(String name) {
    return 'Relations of $name';
  }

  @override
  String get relationsShowEveryone => 'Show everyone\'s relations';

  @override
  String get relationsIncomplete =>
      'Some files could not be loaded, so this list may be incomplete.';

  @override
  String get relationsEmpty => 'No relations are recorded here yet.';

  @override
  String get relationCategoryKinship => 'Lineage and kin';

  @override
  String get relationCategoryMarriage => 'Marriage';

  @override
  String get relationCategoryCompanionship => 'Companionship and brotherhood';

  @override
  String get relationCategoryLearning => 'Learning and narration';

  @override
  String relationsOpenProfile(String name) {
    return 'Open the page of $name';
  }

  @override
  String get exploreRelationsKicker => 'Relations';

  @override
  String get exploreRelationsTitle => 'Lineage, marriage and companionship';

  @override
  String get exploreRelationsBody =>
      'Browse how the people of the Seerah are related, grouped by kind, each relation with its source.';

  @override
  String get profileAllRelations => 'All relations in the explorer';

  @override
  String get citationShareAction => 'Share this passage with its sources';

  @override
  String get shareSourcesHeading => 'Sources:';

  @override
  String shareReliability(String label) {
    return 'Reliability: $label';
  }

  @override
  String get shareDraftNotice =>
      'Content under review; scholarly approval is pending.';

  @override
  String shareFromApp(String appName) {
    return 'From the $appName app';
  }

  @override
  String get settingsExport => 'Export reading data';

  @override
  String get settingsExportSubtitle =>
      'A file with your saved items, reading positions, journey progress and review history, to keep or move to another device.';

  @override
  String get settingsImport => 'Import reading data';

  @override
  String get settingsImportSubtitle =>
      'Adds what the file holds to what is on this device, and tells you first if it would replace a journey\'s progress.';

  @override
  String exportSubject(String appName) {
    return 'Reading data from $appName';
  }

  @override
  String importReviewCount(String count) {
    return 'Review histories to add or update: $count.';
  }

  @override
  String get importConfirmTitle => 'Import reading data';

  @override
  String importConfirmMessage(String items, String texts) {
    return 'Saved items to add: $items. Reading positions to add or advance: $texts.';
  }

  @override
  String get importKeepsAll =>
      'Everything else on this device stays as it is; nothing is deleted.';

  @override
  String get importKeepsRest =>
      'Everything else on this device stays as it is.';

  @override
  String importReplacesJourneys(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'You started these journeys again on another device. The progress in the file will replace your progress here:',
      one:
          'You started this journey again on another device. The progress in the file will replace your progress here:',
    );
    return '$_temp0';
  }

  @override
  String importReplacedSteps(String journey, int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'you lose $n steps',
      one: 'you lose one step',
    );
    return '$journey: $_temp0';
  }

  @override
  String get importUnknownJourney => 'A journey not in this version';

  @override
  String get importReplaceQuestion => 'Continue?';

  @override
  String get importReplace => 'Replace and continue';

  @override
  String get importExportFirst => 'Export my data first';

  @override
  String get importConfirm => 'Import';

  @override
  String get importNothingNew =>
      'Nothing new in this file; everything in it is already on this device.';

  @override
  String get importDone => 'Imported.';

  @override
  String get importDoneUnchecked =>
      'Imported, but some of it could not be checked now. It is checked again the next time the app opens.';

  @override
  String get importFailed =>
      'The import failed; nothing changed on this device.';

  @override
  String get exportFailed => 'The data could not be exported.';

  @override
  String exportTooLarge(String limit) {
    return 'Your data is too large for one file that can be imported (the limit is $limit MB), so nothing was exported. Your data on this device is unchanged.';
  }

  @override
  String get importRefusedTitle => 'The file cannot be imported';

  @override
  String get importRefusedNotJson => 'This is not a valid data file.';

  @override
  String importRefusedTooLarge(String limit) {
    return 'This file is larger than what is accepted (the limit is $limit MB), so nothing was imported.';
  }

  @override
  String get importRefusedNotAnExport =>
      'This file is not a reading-data export from this app.';

  @override
  String get importRefusedNewer =>
      'This file was exported by a newer version of the app; update the app and try again.';

  @override
  String importRefusedInvalid(String where) {
    return 'The file has an invalid record ($where), so nothing was imported.';
  }

  @override
  String get dialogOk => 'OK';

  @override
  String get importReadFailed =>
      'The file could not be opened; nothing changed.';

  @override
  String get settingsTemporary =>
      'Your saved settings could not be opened. Reading works, but changes to settings will not last after the app closes.';

  @override
  String get settingsTemporaryRetry => 'Try again';

  @override
  String get settingsTemporaryStill =>
      'The saved settings still cannot be opened.';

  @override
  String get settingsRestored => 'Your saved settings are back.';

  @override
  String get themeShortSystem => 'Automatic';

  @override
  String get themeShortLight => 'Light';

  @override
  String get themeShortDark => 'Dark';

  @override
  String get draftBadgePreliminary => 'Preliminary review';

  @override
  String get welcomeSkip => 'Skip';

  @override
  String get welcomeNext => 'Next';

  @override
  String get welcomeStart => 'Start';

  @override
  String welcomePageLabel(String current, String total) {
    return 'Page $current of $total';
  }

  @override
  String get welcome1Kicker => 'Welcome';

  @override
  String get welcome1Body =>
      'The stories of the prophets, the life of the Prophet ﷺ and the lives and stories of his Companions, told in order of time, every report attributed to its sources.';

  @override
  String get welcomeProphetsKicker => 'Stories of the Prophets';

  @override
  String get welcomeProphetsTitle => 'From Adam to Jesus';

  @override
  String get welcomeProphetsBody =>
      'The stories of the prophets, peace be upon them, as the Qur\'an and authentic hadith tell them, with illustrations that bring them closer. The last of them, Muhammad ﷺ, has his Seerah on the next page.';

  @override
  String get welcomeProphetsNewTitle => 'Stories of the Prophets';

  @override
  String get welcomeProphetsNewBody =>
      'From Adam to Jesus, peace be upon them, as the Qur\'an and authentic hadith tell them, with illustrations and the journey “With the Prophets”. Find them in the Prophets tab; My Library has moved to Settings.';

  @override
  String get welcome2Kicker => 'The Seerah';

  @override
  String get welcome2Title => 'From Makkah to Madinah';

  @override
  String get welcome2Body =>
      'The Seerah\'s chapters in order of time, with a timeline of events, an atlas of places and illustrations that bring the scenes closer.';

  @override
  String get welcome3Kicker => 'The Companions';

  @override
  String get welcome3Title => 'The lives of his Companions';

  @override
  String get welcome3Body =>
      'The lives of the Ten promised Paradise and of other Companions, men and women: read them, listen to them, or watch them in short films. With them, stories from the Seerah and tales for children.';

  @override
  String get welcomeJourneysKicker => 'Your journey';

  @override
  String get welcomeWhatsNewKicker => 'New in Suhba';

  @override
  String get welcomeJourneysTitle => 'A step a day';

  @override
  String get welcomeJourneysBody =>
      'Short journeys through the Seerah and the lives of the Companions, read one step at a time, with review questions that bring back what you read when it is due, and a daily reminder if you want one.';

  @override
  String get welcome4Kicker => 'The method';

  @override
  String get welcome4Title => 'Every report with its source';

  @override
  String get welcome4Body =>
      'Reports are attributed to the books of hadith and Seerah, and their standing is shown: established, historical report or disputed. The content has had a preliminary review and is not final until a qualified scholar approves it. The whole app works offline.';

  @override
  String get welcome4BodyPublished =>
      'Reports are attributed to the books of hadith and Seerah, and their standing is shown: established, historical report or disputed. The content was reviewed editorially against its sources before it was published. The whole app works offline.';

  @override
  String get quizTitle => 'Test your knowledge';

  @override
  String get quizSubtitle =>
      'New questions every round, on the Prophets, the Seerah and the Companions, each answer pointing to its place.';

  @override
  String get quizModeMixed => 'Mixed round';

  @override
  String get quizModeMixedHint =>
      'The Prophets, the Seerah and the Companions together';

  @override
  String get quizModeCompanions => 'The Companions';

  @override
  String get quizModeCompanionsHint => 'Kunyas, titles, families and stories';

  @override
  String get quizModeSeerah => 'The Seerah';

  @override
  String get quizModeSeerahHint => 'Events, their dates, places and order';

  @override
  String get quizModeProphets => 'Stories of the Prophets';

  @override
  String get quizModeProphetsHint =>
      'Their epithets, their peoples and the order of their stories';

  @override
  String get quizAboutProphets => 'The Prophets';

  @override
  String quizQProphetByEpithet(String subject) {
    return 'Who is “$subject”?';
  }

  @override
  String quizQEpithetOfProphet(String subject) {
    return 'What is $subject known as?';
  }

  @override
  String quizQPeopleOfProphet(String subject) {
    return 'To whom was $subject sent?';
  }

  @override
  String quizQProphetOfPeople(String subject) {
    return 'Who was sent to $subject?';
  }

  @override
  String quizQEarliestStoryStep(String subject) {
    return 'Which of these came first in the story of $subject?';
  }

  @override
  String quizBest(String score, String total) {
    return 'Best: $score of $total';
  }

  @override
  String get quizNoBest => 'Not played yet';

  @override
  String get quizNote =>
      'Questions are generated each time from the app\'s own content, which has had a preliminary review.';

  @override
  String get quizNotePublished =>
      'Questions are generated each time from the app\'s own content.';

  @override
  String quizProgress(String current, String total) {
    return 'Question $current of $total';
  }

  @override
  String quizStreak(String count) {
    return '$count in a row';
  }

  @override
  String get quizCorrect => 'Well done!';

  @override
  String get quizWrong => 'Not this one';

  @override
  String quizAnswerWas(String answer) {
    return 'The answer: $answer';
  }

  @override
  String get quizReadMore => 'Read more';

  @override
  String get quizNext => 'Next';

  @override
  String get quizSeeResult => 'Result';

  @override
  String quizScore(String score, String total) {
    return '$score of $total';
  }

  @override
  String get quizResult3 => 'Excellent, well-rooted knowledge!';

  @override
  String get quizResult2 => 'Well done, good knowledge.';

  @override
  String get quizResult1 => 'A good start; reading adds more.';

  @override
  String get quizResult0 => 'No matter; read, then try again.';

  @override
  String get quizNewBest => 'Your best result so far';

  @override
  String get quizPlayAgain => 'New round';

  @override
  String get quizReview => 'Review your answers';

  @override
  String get quizDone => 'Done';

  @override
  String get quizAboutCompanions => 'The Companions';

  @override
  String get quizAboutSeerah => 'The Seerah';

  @override
  String quizYourAnswer(String answer) {
    return 'Your answer: $answer';
  }

  @override
  String get quizTileTitle => 'Test your knowledge';

  @override
  String get quizTileSubtitle =>
      'New questions every round on the Prophets, the Seerah and the Companions';

  @override
  String quizQKunyaMale(String subject) {
    return 'Whose kunya is “$subject”?';
  }

  @override
  String quizQKunyaFemale(String subject) {
    return 'Whose kunya is “$subject”?';
  }

  @override
  String quizQKunyaOf(String subject) {
    return 'What is $subject\'s kunya?';
  }

  @override
  String quizQTitleMale(String subject) {
    return 'Who was called “$subject”?';
  }

  @override
  String quizQTitleFemale(String subject) {
    return 'Who was called “$subject”?';
  }

  @override
  String quizQDeathMale(String subject) {
    return 'Where did $subject die?';
  }

  @override
  String quizQDeathFemale(String subject) {
    return 'Where did $subject die?';
  }

  @override
  String quizQMember(String subject) {
    return 'Which of these is among $subject?';
  }

  @override
  String quizQFather(String subject) {
    return 'Who is $subject\'s father?';
  }

  @override
  String quizQMother(String subject) {
    return 'Who is $subject\'s mother?';
  }

  @override
  String quizQStory(String subject) {
    return 'Which of these Companions appears in the story “$subject”?';
  }

  @override
  String quizQEventYear(String subject) {
    return 'In which year was “$subject”?';
  }

  @override
  String get quizQEarliestEvent => 'Which of these came first?';

  @override
  String quizQEventPlace(String subject) {
    return 'Where was “$subject”?';
  }

  @override
  String quizQEventAtPlace(String subject) {
    return 'Which of these took place in $subject?';
  }

  @override
  String get quizQEarliestChapter =>
      'Which of these chapters comes first in the Seerah?';

  @override
  String quizOutOf(String total) {
    return 'of $total';
  }

  @override
  String get homeThisMonthKicker => 'This month';

  @override
  String homeThisMonthTitle(String month) {
    return 'In $month in the Seerah';
  }

  @override
  String homeThisMonthNote(String day, String month, String year) {
    return 'Today is $day $month $year AH by the Umm al-Qura calendar; it may differ by a day from the month\'s start by moon sighting where you are.';
  }

  @override
  String get visitTitle => 'Places of Madinah and Makkah';

  @override
  String get visitMadinah => 'Madinah';

  @override
  String get visitMakkah => 'Makkah';

  @override
  String get visitIntro =>
      'Places of the Seerah and the Companions\' lives in and around Madinah and Makkah, with what happened there and its sources. This page introduces their history; it is not a guide to the rites or to visiting.';

  @override
  String get visitLocating => 'Finding your location…';

  @override
  String get visitOpenSettings => 'Open settings';

  @override
  String get visitOrderedFromYou =>
      'The places are ordered by distance from you.';

  @override
  String visitNotInCity(String city) {
    return 'You are not in $city now, so the places are ordered by distance from the Haram.';
  }

  @override
  String get visitPrivacy =>
      'Your location is used on your device only, to order the list. It is never stored or sent anywhere.';

  @override
  String visitNoPlaces(String city) {
    return 'No places are recorded in $city yet.';
  }

  @override
  String get visitUnderOneKm => 'Less than a kilometre from you';

  @override
  String get exploreVisitBody =>
      'The Seerah\'s places in and around Madinah and Makkah on one map, which can be ordered by distance from you.';

  @override
  String get placeCompanions => 'Companions tied to this place';

  @override
  String placeVisitCity(String city) {
    return 'Other places in $city';
  }

  @override
  String get journeysTitle => 'Journeys';

  @override
  String get journeysIntro =>
      'Connected readings, one step at a time. Choose a journey and follow it at your own pace.';

  @override
  String get journeyPacing =>
      'Steps follow an order; you do not need to read on consecutive days.';

  @override
  String journeyLength(
    int stepCount,
    String steps,
    int minuteCount,
    String minutes,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      stepCount,
      locale: localeName,
      other: '$steps steps',
      one: '1 step',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minuteCount,
      locale: localeName,
      other: 'about $minutes minutes per step',
      one: 'about 1 minute per step',
    );
    return '$_temp0, $_temp1';
  }

  @override
  String journeyProgress(String done, int totalCount, String total) {
    String _temp0 = intl.Intl.pluralLogic(
      totalCount,
      locale: localeName,
      other: '$total steps',
      one: '1 step',
    );
    return 'Completed $done of $_temp0';
  }

  @override
  String get journeyStart => 'Start journey';

  @override
  String get journeyContinue => 'Continue journey';

  @override
  String get journeyPause => 'Pause';

  @override
  String get journeyResume => 'Resume journey';

  @override
  String get journeyPaused =>
      'This journey is paused. Resume when you are ready.';

  @override
  String get journeyRestart => 'Restart journey';

  @override
  String get journeyRestartMessage =>
      'This journey will start again. Reading and review history and progress in other journeys are kept.';

  @override
  String get journeyFinished =>
      'You finished this journey. Return to its readings whenever you like.';

  @override
  String journeyStepNumber(String number, String total) {
    return 'Step $number of $total';
  }

  @override
  String get journeyLocked => 'Complete the previous step first';

  @override
  String get journeySkipped =>
      'This step was skipped because a reading is no longer available. Your earlier progress is kept.';

  @override
  String get journeyReading => 'Step readings';

  @override
  String get journeyReadNext => 'Continue reading';

  @override
  String get journeyReadFirst => 'Start reading';

  @override
  String journeyMinutes(int count, String minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'About $minutes minutes of reading',
      one: 'About 1 minute of reading',
    );
    return '$_temp0';
  }

  @override
  String get journeyQuestions => 'Recall what you read';

  @override
  String get journeyReflection => 'Reflect';

  @override
  String get journeyReflectionOnly =>
      'No questions for this step; take your time with the reflection.';

  @override
  String get journeyCompleteStep => 'Complete step';

  @override
  String get journeyAnswerRecorded => 'Your answer was recorded';

  @override
  String journeyCorrectAnswer(String answer) {
    return 'Answer: $answer';
  }

  @override
  String get journeyUnavailable =>
      'This journey is unavailable in this edition.';

  @override
  String importJourneyCount(String count) {
    return 'Journeys to add or update: $count.';
  }

  @override
  String get nextStepTitle => 'Your next step';

  @override
  String get nextStepStartBody =>
      'Choose a journey, begin with a short reading, and return whenever you like.';

  @override
  String get reviewTitle => 'Review';

  @override
  String get reviewIntro => 'Questions from your readings, ready to revisit.';

  @override
  String get reviewStart => 'Start review';

  @override
  String reviewProgress(String number, String total) {
    return 'Review $number of $total';
  }

  @override
  String get reviewEmptyTitle => 'No reviews due now';

  @override
  String get reviewEmptyBody =>
      'Return to a journey or explore what you have learned.';

  @override
  String get reviewCompleteTitle => 'You finished this review';

  @override
  String get reviewCompleteBody =>
      'Your answers are saved. The questions will return when they are due again.';

  @override
  String get reviewReadPassage => 'Read the passage';

  @override
  String get reviewAlreadyAnswered =>
      'This question was updated since you opened it. The newer answer has been kept.';

  @override
  String get learnedTitle => 'What I have learned';

  @override
  String get learnedIntro =>
      'Topics you have encountered in review. Their status changes with your answers and does not fall when you miss a day.';

  @override
  String get learnedEmpty =>
      'Start a journey to see the topics you review here.';

  @override
  String get learnedMastered => 'Mastered';

  @override
  String get learnedLearning => 'Learning';

  @override
  String get learnedRevisit => 'Worth revisiting';

  @override
  String reviewDueCount(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n questions to review today',
      one: 'One question to review today',
    );
    return '$_temp0';
  }

  @override
  String get reminderGroup => 'Daily reading and reminder';

  @override
  String get reminderTitle => 'Daily reminder';

  @override
  String get reminderIntro =>
      'Choose a time for a reading or review. The reminder stays off until you enable it.';

  @override
  String get reminderSwitch => 'Enable reminder';

  @override
  String get reminderTime => 'Reminder time';

  @override
  String reminderOnAt(String time) {
    return 'Daily around $time';
  }

  @override
  String reminderOffAt(String time) {
    return 'Off. Time: $time';
  }

  @override
  String get reminderDenied =>
      'Notifications are not allowed. Allow them in device settings, then enable the reminder here.';

  @override
  String get reminderFailed => 'The reminder could not be updated. Try again.';

  @override
  String get reminderSystemSettings => 'Notification settings';

  @override
  String get reminderUnsupported =>
      'Reminders are not available on this device.';

  @override
  String get reminderTimingNote =>
      'Delivery may follow the selected time depending on device settings. The reminder stays set after the device restarts.';

  @override
  String get reminderNotificationTitle => 'Time for Suhba';

  @override
  String get reminderNotificationBody =>
      'A small step in your journey through the Seerah and the Companions, when it suits you.';

  @override
  String get reminderChannel => 'Reading reminders';

  @override
  String get reminderChannelDescription =>
      'An optional daily reminder to read or review.';

  @override
  String get shareCardTitle => 'A card from Suhba';

  @override
  String get shareCardSquare => 'Square';

  @override
  String get shareCardPaper => 'Paper';

  @override
  String get shareCardGreen => 'Green';

  @override
  String get shareCardNight => 'Night';

  @override
  String get shareCardAccent => 'Colour:';

  @override
  String get shareCardAccentGold => 'Gold';

  @override
  String get shareCardAccentGreen => 'Green';

  @override
  String get shareCardAccentPlain => 'Text colour';

  @override
  String get shareCardStory => 'Story';

  @override
  String get shareCardAction => 'Share card';

  @override
  String get shareCardFailed => 'Could not prepare the card. Try again.';

  @override
  String shareCardFooter(String store) {
    String _temp0 = intl.Intl.selectLogic(store, {
      'googlePlay': 'Suhba app • Seerah and Companions\nGoogle Play',
      'other': 'Suhba app • Seerah and Companions',
    });
    return '$_temp0';
  }

  @override
  String get shareCardOption => 'Card';

  @override
  String journeyNotStarted(int totalCount, String total) {
    String _temp0 = intl.Intl.pluralLogic(
      totalCount,
      locale: localeName,
      other: '$total steps',
      one: '1 step',
    );
    return 'Not started, $_temp0';
  }

  @override
  String timeMorning(String time) {
    return '$time AM';
  }

  @override
  String timeEvening(String time) {
    return '$time PM';
  }

  @override
  String get homeAllStories => 'All stories';

  @override
  String get homeTileContinue => 'Continue reading';

  @override
  String get homeTileJourney => 'Today\'s journey';

  @override
  String get homeTileReview => 'Review';

  @override
  String get homeTileMap => 'Map';

  @override
  String startHereLink(String title) {
    return 'New here? $title';
  }

  @override
  String get dailyPortionKicker => 'Today\'s reading';

  @override
  String get dailyPortionRead => 'Read';

  @override
  String get dailyPortionDone => 'I\'ve read it';

  @override
  String dailyPortionMarked(String title) {
    return 'Marked “$title” as read';
  }

  @override
  String reminderPortionBody(String title, String minutes) {
    return 'Today\'s reading: $title, $minutes';
  }

  @override
  String dailyPortionOf(String n, String total) {
    return 'Today\'s reading: $n of $total';
  }

  @override
  String get dailyPortionComplete => 'Today\'s reading is done';

  @override
  String dailyPortionTomorrow(String title) {
    return 'Tomorrow: $title';
  }

  @override
  String get dailyPortionReadAhead => 'Read it now';

  @override
  String dailyPortionBehind(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n chapters remain from earlier days.',
      one: 'One chapter remains from earlier days.',
    );
    return '$_temp0';
  }

  @override
  String get planContinueFromHere => 'Continue where I stopped';

  @override
  String get planCatchUp => 'Catch up gradually';

  @override
  String get planTitle => 'Daily Seerah reading';

  @override
  String get planNone => 'No plan';

  @override
  String planPace(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n chapters',
      one: '1 chapter',
    );
    return '$_temp0';
  }

  @override
  String get planNote =>
      'Seerah chapters a day. After a missed day you choose to continue where you stopped or to catch up gradually.';

  @override
  String citationEdition(String edition) {
    return 'Edition: $edition';
  }

  @override
  String citationNumbering(String scheme) {
    return 'Numbering: $scheme';
  }

  @override
  String readerLegendReported(String label, String explanation) {
    return '$label: $explanation';
  }

  @override
  String get listStatusNote =>
      'This mark is on items a qualified reviewer has not yet approved. See About for the method.';

  @override
  String get depthBrief => 'Short introduction';

  @override
  String get directoryOthers => 'Other companions';

  @override
  String get aboutCreditsTitle => 'Credits';

  @override
  String get aboutCreditQuranBody =>
      'Qur\'an text in the Uthmani script from the Tanzil project (tanzil.net), unchanged, under Creative Commons Attribution 3.0. The full notice is on the Sources page.';

  @override
  String get aboutCreditFontsTitle => 'Fonts';

  @override
  String get aboutCreditAmiri =>
      'Amiri, by Khaled Hosny, for the «صُحبة» wordmark and the few symbols Plex lacks, and Amiri Quran for the Qur\'anic verses. SIL Open Font License 1.1.';

  @override
  String get aboutCreditPlex =>
      'IBM Plex Sans Arabic, by IBM, designed by Mike Abbink and Bold Monday with Khajag Apelian and Wael Morcos, for all the app\'s text: reading and interface. SIL Open Font License 1.1.';

  @override
  String get aboutCreditSources => 'Sources';

  @override
  String get searchSuggestions => 'الهجرة، أبو بكر، بدر، خديجة';

  @override
  String get searchNoResultsTip =>
      'Try a single word, or the name without a title or kunya.';

  @override
  String get searchBrowseCompanions => 'Browse the companions';

  @override
  String get readerTone => 'Page';

  @override
  String get readerToneApp => 'Match the app';

  @override
  String get readerToneWarmPaper => 'Warm paper';

  @override
  String get readerToneWarmNight => 'Warm night';

  @override
  String get journeyStepContinue => 'Continue';

  @override
  String get progressJustStarted => 'Started';

  @override
  String profileResumeJustStarted(String title) {
    return '$title · started';
  }

  @override
  String profileNextDetail(String title) {
    return 'Next: $title';
  }

  @override
  String get continueNext => 'Next';

  @override
  String get homeTileStart => 'Start reading';

  @override
  String get welcomeStartHereTour => 'A short tour';

  @override
  String aboutVersion(String version) {
    return 'App version: $version';
  }

  @override
  String get aboutLicenses => 'Open-source licences';

  @override
  String get narrationListen => 'Listen';

  @override
  String get narrationResume => 'Continue listening';

  @override
  String get narrationPause => 'Pause listening';

  @override
  String get narrationClose => 'Close the player';

  @override
  String get narrationPrevious => 'Previous paragraph';

  @override
  String get narrationNext => 'Next paragraph';

  @override
  String get narrationSpeed => 'Reading speed';

  @override
  String get narrationFailed => 'The recording could not be played';

  @override
  String get narrationPosition => 'Position';

  @override
  String get narrationVoiceNote =>
      'A recorded, generated voice; it does not read Qur\'an verses';

  @override
  String get narrationReport => 'Report a mistake in the reading';

  @override
  String narrationReportPlace(String time) {
    return 'Recording, at $time';
  }

  @override
  String get aboutCreditVoiceTitle => 'Voice';

  @override
  String get aboutCreditVoiceBody =>
      'A generated voice, recorded in advance with Google Gemini and kept inside the app. It reads the app\'s own text, and never Qur\'an verses.';

  @override
  String get filmWatch => 'Watch the film';

  @override
  String get filmFullScreen => 'Full screen';

  @override
  String get filmClose => 'Leave full screen';

  @override
  String get filmReplay => 'Watch again';

  @override
  String get filmCaptions => 'Captions';

  @override
  String get narrationSayName => 'Hear the name';

  @override
  String get overviewFilmTitle => 'A tour of Suhba';

  @override
  String get overviewFilmHide => 'Hide the film from Home';

  @override
  String get seerahFilmTitle => 'A look at the Seerah';

  @override
  String get seerahFilm =>
      'The Seerah: the life of the Prophet Muhammad ﷺ from his birth to his death.\nHe was born in Makkah, and his people knew him for his honesty and trustworthiness.\nIn the cave of Hira the revelation came to him; he called to Allah and was patient under harm.\nThen he emigrated to Madinah, built the mosque, and made the Muhajirun and the Ansar brothers.\nThen he opened Makkah, and led the people in the Farewell Hajj.\nRead its chapters in order, or start wherever you like.';

  @override
  String get companionsFilmTitle => 'A look at the Companions';

  @override
  String get companionsFilm =>
      'The Companions: those who met the Prophet ﷺ believing in him, and died as Muslims.\nAmong them are the Muhajirun, who left their homes, and the Ansar, who gave shelter and support.\nAnd the rightly guided caliphs, the ten promised Paradise, and the Mothers of the Believers.\nThey memorised the Qur\'an, passed on the hadith, and carried the religion to people.\nChoose a name to know its story: read, listen or watch.';

  @override
  String get prophetsFilmTitle => 'A look at the prophets';

  @override
  String get prophetsFilm =>
      'The stories of the prophets, as they came in the Qur\'an and the authentic hadith.\nAllah named twenty-five of them in the Qur\'an: the first is Adam, peace be upon him, and the last is Muhammad ﷺ.\nTheir call was one: that people worship Allah alone.\nAllah saved Noah, peace be upon him, and those who believed with him in the ark.\nHe kept Abraham, peace be upon him, safe from the fire.\nAnd He parted the sea for Moses, peace be upon him, and his people.\nRead their stories in order, listen or watch.';

  @override
  String get overviewFilm =>
      'Suhba: the Seerah and the lives of the Companions in one app.\nRead the Seerah chapter by chapter, from Makkah to Madinah.\nMeet the Companions, men and women.\nRead, listen, or watch a short film.\nWith your family, stories to share.\nFree, without ads, and without the internet.\nWelcome to Suhba.';

  @override
  String get tabProphets => 'Prophets';

  @override
  String get prophetsSectionName => 'Stories of the Prophets';

  @override
  String get prophetsUnavailableTitle =>
      'The prophets\' stories are being prepared';

  @override
  String get prophetsUnavailableMessage =>
      'The stories of the prophets appear here once reviewed. Meanwhile, start with the Seerah.';

  @override
  String get prophetsChainKicker => 'From Adam to Muhammad ﷺ';

  @override
  String get prophetsChainTitle => 'The chain of prophets';

  @override
  String get prophetsChainNote =>
      'In the order common in books of the prophets\' stories; where a place in it is not established, the chain\'s chart says so.';

  @override
  String get prophetsVisualsKicker => 'Visuals';

  @override
  String get prophetsVisualsTitle => 'In pictures';

  @override
  String get prophetsMethodTitle => 'How these stories were written';

  @override
  String prophetsCount(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n prophets in this edition',
      one: 'One prophet in this edition',
    );
    return '$_temp0';
  }

  @override
  String get prophetsStart => 'Start the stories';

  @override
  String get homeProphetKicker => 'Prophet of the day';

  @override
  String get homeProphetTitle => 'From the stories of the Prophets';

  @override
  String get homeReadProphet => 'Read his story';

  @override
  String get homeAllProphets => 'All the prophets';

  @override
  String prophetPassages(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n passages',
      one: 'One passage',
    );
    return '$_temp0';
  }

  @override
  String prophetSentTo(String people) {
    return 'Sent to $people';
  }

  @override
  String prophetPassagesRead(String done, String total) {
    return '$done of $total read';
  }

  @override
  String get prophetsSealKicker => 'The seal of the prophets';

  @override
  String get prophetsSealTitle => 'Muhammad, the Messenger of Allah ﷺ';

  @override
  String get prophetsSealBody => 'His life ﷺ is in the Seerah section.';

  @override
  String get prophetNotFound => 'This prophet is not in this edition.';

  @override
  String prophetNumber(String n, String total) {
    return '$n of $total';
  }

  @override
  String get prophetSurahs => 'Surahs that tell his story';

  @override
  String surahName(String name) {
    return 'Surat $name';
  }

  @override
  String prophetContinue(String title) {
    return 'Continue: $title';
  }

  @override
  String get prophetStart => 'Start the story';

  @override
  String get prophetPassagesTitle => 'The story, passage by passage';

  @override
  String get prophetPrevious => 'Previous prophet';

  @override
  String get prophetNext => 'Next prophet';

  @override
  String get prophetSectionNotFound => 'This passage does not exist.';

  @override
  String prophetSectionOf(String name, String n, String total) {
    return '$name, passage $n of $total';
  }

  @override
  String get prophetPreviousPassage => 'Previous passage';

  @override
  String get prophetNextPassage => 'Next passage';

  @override
  String get savedProphets => 'Prophets';

  @override
  String get savedProphetSections => 'From the prophets\' stories';

  @override
  String get settingsLibrarySubtitle =>
      'Saved items, continue reading, journeys, review and reading history';

  @override
  String get searchKindProphets => 'Prophets\' stories';

  @override
  String get ramadanApproachingTitle => 'Ramadan is near';

  @override
  String ramadanDaysToGo(int count, String days) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$days days left',
      one: 'One day left',
    );
    return '$_temp0 by the Umm al-Qura calendar';
  }

  @override
  String get ramadanApproachingBody =>
      'Suhba is with you in it, with what the Seerah tells of Ramadan.';

  @override
  String ramadanDay(String day, String year) {
    return 'Day $day of Ramadan $year';
  }

  @override
  String get ramadanTitle => 'Ramadan Kareem';

  @override
  String get ramadanBody =>
      'The revelation of the Qur\'an began in it, and Badr and the conquest of Makkah were in it.';

  @override
  String get ramadanLastTenTitle => 'The last ten nights';

  @override
  String get ramadanLastTenBody =>
      'The Prophet ﷺ would retreat in them, and strive in them as in no other.';

  @override
  String eidDay(String day, String year) {
    return '$day Shawwal $year';
  }

  @override
  String get eidTitle => 'Eid Mubarak';

  @override
  String get eidBody =>
      'May God accept it from us and you. The people of Madinah had two days of play, and God gave them in their place al-Fitr and al-Adha.';

  @override
  String get ramadanReadSource => 'Read in the Seerah';

  @override
  String get ramadanMonthStories => 'This month\'s stories';

  @override
  String get ramadanHide => 'Hide until next year';

  @override
  String ramadanNotifyMe(String phase) {
    String _temp0 = intl.Intl.selectLogic(phase, {
      'approaching': 'Tell me when Ramadan begins',
      'ramadan': 'Tell me at the last ten and Eid',
      'lastTen': 'Tell me at Eid',
      'other': 'Tell me',
    });
    return '$_temp0';
  }

  @override
  String get ramadanNotifyOn =>
      'You will be told when Ramadan begins, on the eve of the last ten nights, and on the morning of Eid.';

  @override
  String get seasonSwitch => 'Ramadan and Eid';

  @override
  String get seasonSwitchNote =>
      'A notification when Ramadan begins, on the eve of the last ten nights, and on the morning of Eid, by the Umm al-Qura calendar.';

  @override
  String get seasonRamadanTitle => 'Ramadan Kareem';

  @override
  String get seasonRamadanBody =>
      'Welcome to the month of the Qur\'an. Read in Suhba what the Seerah tells of Ramadan.';

  @override
  String get seasonLastTenTitle => 'The last ten nights';

  @override
  String get seasonLastTenBody =>
      'The last ten nights begin tonight; the Prophet ﷺ would strive in them as in no other.';

  @override
  String get seasonEidTitle => 'Eid Mubarak';

  @override
  String get seasonEidBody => 'May God accept it from us and you.';

  @override
  String get seasonChannel => 'Ramadan and Eid';

  @override
  String get seasonChannelDescription =>
      'Notifications when Ramadan, its last ten nights and Eid begin.';

  @override
  String get updateKicker => 'Update available';

  @override
  String get updateTitle => 'A new version of Suhba';

  @override
  String get updateBody =>
      'A newer version than the one on your device is out. Update the app to get the latest additions and fixes.\n\nYour saved items and reading positions stay as they are.';

  @override
  String updateFrom(String store) {
    return 'Update from $store';
  }

  @override
  String get updateLater => 'Later';

  @override
  String get updateOpenFailed =>
      'The store could not be opened. Open it yourself and search for “Suhba”.';
}
