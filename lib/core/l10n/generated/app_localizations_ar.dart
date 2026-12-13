// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'صُحبة';

  @override
  String get designGalleryTitle => 'معرض نظام التصميم';

  @override
  String get themeModeSystem => 'حسب النظام';

  @override
  String get themeModeLight => 'المظهر الفاتح';

  @override
  String get themeModeDark => 'المظهر الداكن';

  @override
  String get changeThemeTooltip => 'تغيير المظهر';

  @override
  String get tabHome => 'الرئيسية';

  @override
  String get tabCompanions => 'الصحابة';

  @override
  String get tabSaved => 'مكتبتي';

  @override
  String get tabSettings => 'الإعدادات';

  @override
  String get underConstructionTitle => 'قيد الإنشاء';

  @override
  String get underConstructionMessage =>
      'ستُضاف هذه الشاشة في مرحلة لاحقة من التطوير.';

  @override
  String get notFoundTitle => 'الصفحة غير موجودة';

  @override
  String get notFoundMessage => 'قد يكون الرابط قديمًا أو غير صحيح.';

  @override
  String get goHome => 'العودة إلى الرئيسية';

  @override
  String get errorTitle => 'تعذّر عرض هذا المحتوى';

  @override
  String get errorMessage => 'حدث خطأ غير متوقع. حاول مرة أخرى.';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get loading => 'جارٍ التحميل';

  @override
  String get reliabilityEstablished => 'ثابت';

  @override
  String get reliabilityReported => 'رواية تاريخية';

  @override
  String get reliabilityDisputed => 'مختلف فيه';

  @override
  String get reliabilityUnknown => 'غير معروف';

  @override
  String reliabilitySemantics(String level) {
    return 'درجة الثبوت: $level';
  }

  @override
  String get reliabilityProvisional => 'تصنيف مبدئي بانتظار المراجعة';

  @override
  String dateHijriYear(String year) {
    return '$year هـ';
  }

  @override
  String dateBeforeHijraYear(String year) {
    return '$year قبل الهجرة';
  }

  @override
  String dateGregorianYear(String year) {
    return '$year م';
  }

  @override
  String dateHijriRange(String start, String end) {
    return '$start – $end هـ';
  }

  @override
  String dateBeforeHijraRange(String start, String end) {
    return '$start – $end قبل الهجرة';
  }

  @override
  String dateGregorianRange(String start, String end) {
    return '$start – $end م';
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
    return 'نحو سنة $date';
  }

  @override
  String dateWithGregorian(String hijri, String gregorian) {
    return '$hijri / $gregorian';
  }

  @override
  String get dateUnknown => 'غير معروف على وجه التحقيق';

  @override
  String hijriMonthName(String month) {
    String _temp0 = intl.Intl.selectLogic(month, {
      '1': 'المحرّم',
      '2': 'صفر',
      '3': 'ربيع الأول',
      '4': 'ربيع الآخر',
      '5': 'جمادى الأولى',
      '6': 'جمادى الآخرة',
      '7': 'رجب',
      '8': 'شعبان',
      '9': 'رمضان',
      '10': 'شوّال',
      '11': 'ذو القعدة',
      '12': 'ذو الحجة',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String quranRef(String surah, String ayah) {
    return '$surah: $ayah';
  }

  @override
  String quranRefRange(String surah, String from, String to) {
    return '$surah: $from–$to';
  }

  @override
  String percent(String value) {
    return '$value٪';
  }

  @override
  String get draftBadge => 'مسودة';

  @override
  String get draftBannerTitle => 'المحتوى قيد المراجعة';

  @override
  String get draftBannerMessage =>
      'لم يكتمل الاعتماد العلمي بعد. تفاصيل المنهج في «عن التطبيق».';

  @override
  String get directoryAll => 'الكل';

  @override
  String get directoryEmpty => 'لا يوجد صحابة في هذا التصنيف بعد.';

  @override
  String get companionNotFound => 'لم نجد هذا الصحابي.';

  @override
  String get backToDirectory => 'العودة إلى الصحابة';

  @override
  String get profileAtAGlance => 'في سطور';

  @override
  String get profileBirth => 'المولد';

  @override
  String get profileDeath => 'الوفاة';

  @override
  String get profileDeathPlace => 'مكان الوفاة';

  @override
  String get profileSectionsKicker => 'الفصول';

  @override
  String profileSectionsTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(gender, {
      'female': 'فصول سيرتها',
      'other': 'فصول سيرته',
    });
    return '$_temp0';
  }

  @override
  String get profileTimelineKicker => 'التسلسل';

  @override
  String get profileTimelineTitle => 'محطات من حياته';

  @override
  String get profileTimelineTitleFemale => 'محطات من حياتها';

  @override
  String get profileStoriesKicker => 'حكايات';

  @override
  String get profileStoriesTitle => 'قصص من السيرة';

  @override
  String get profileRelatedKicker => 'الصلات';

  @override
  String get profileRelatedTitle => 'ذوو صلة';

  @override
  String get profileReferencesKicker => 'المصادر';

  @override
  String profileReferencesTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(gender, {
      'female': 'مراجع سيرتها',
      'other': 'مراجع سيرته',
    });
    return '$_temp0';
  }

  @override
  String get relationFather => 'الأب';

  @override
  String get relationMother => 'الأم';

  @override
  String get relationChild => 'من الأبناء';

  @override
  String get relationSpouse => 'من الأزواج';

  @override
  String get relationSibling => 'من الإخوة';

  @override
  String get relationRelative => 'من الأقارب';

  @override
  String get relationTeacher => 'من شيوخه';

  @override
  String get relationStudent => 'من تلاميذه';

  @override
  String get relationBrotherhood => 'أخوه في المؤاخاة';

  @override
  String get citationsTitle => 'مصادر هذه المعلومة';

  @override
  String citationsButton(String count) {
    return 'عرض المصادر ($count)';
  }

  @override
  String get citationLocatorPending => 'الموضع بانتظار التحقق';

  @override
  String citationVolume(String volume) {
    return 'ج $volume';
  }

  @override
  String citationPage(String page) {
    return 'ص $page';
  }

  @override
  String citationHadithNumber(String number) {
    return 'رقم $number';
  }

  @override
  String citationAuthorDeath(String author, String year) {
    return '$author (ت $year هـ)';
  }

  @override
  String citationGrading(String grade, String gradedBy) {
    return '$grade — $gradedBy';
  }

  @override
  String get gradeSahih => 'صحيح';

  @override
  String get gradeHasan => 'حسن';

  @override
  String get gradeDaif => 'ضعيف';

  @override
  String get citationUnknownSource => 'مصدر غير معروف';

  @override
  String get citationDraftNotice => 'إحالات قيد المراجعة.';

  @override
  String get reliabilityExplainEstablished =>
      'من القرآن الكريم، أو حديث صحيح أو حسن، أو مما اتفق عليه المؤرخون.';

  @override
  String get reliabilityExplainReported =>
      'وردت في كتب السيرة والتاريخ، ولم يُحكم على إسنادها.';

  @override
  String get reliabilityExplainDisputed =>
      'تعدّدت فيه الروايات أو اختلف فيه أهل العلم.';

  @override
  String get reliabilityExplainUnknown => 'لم يثبت على وجه التحقيق.';

  @override
  String storyReadingMinutes(int count, String minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$minutes دقيقة قراءة',
      few: '$minutes دقائق قراءة',
      two: 'دقيقتا قراءة',
      one: 'دقيقة قراءة',
    );
    return '$_temp0';
  }

  @override
  String get profileAtAGlanceKicker => 'تعريف';

  @override
  String get readerNextSection => 'القسم التالي';

  @override
  String get readerPreviousSection => 'القسم السابق';

  @override
  String get readerSectionSources => 'مصادر هذا القسم';

  @override
  String get readerSettings => 'إعدادات القراءة';

  @override
  String readerTextSize(String size) {
    return 'حجم خط القراءة: $size';
  }

  @override
  String get readerTextSample => 'هذا نصٌّ لمعاينة حجم خط القراءة.';

  @override
  String get readerDigits => 'الأرقام';

  @override
  String get digitsArabicIndic => 'عربية (١٢٣)';

  @override
  String get digitsWestern => 'غربية (123)';

  @override
  String quranReference(String ref) {
    return 'قال الله تعالى — $ref';
  }

  @override
  String get quranTextPending => 'تعذّر عرض نص الآية الآن، والمرجع أعلاه.';

  @override
  String get hadithLabel => 'حديث';

  @override
  String get reportLabel => 'رواية';

  @override
  String get quoteTextPending => 'النص بانتظار نقله من المصدر المعتمد.';

  @override
  String get disputeLabel => 'مسألة مختلف فيها';

  @override
  String disputeShowOpinions(String count) {
    return 'عرض الأقوال ($count)';
  }

  @override
  String disputeOpinion(String n) {
    return 'القول $n';
  }

  @override
  String get lessonLabel => 'درس وعبرة';

  @override
  String lessonBasedOn(String title) {
    return 'مبنيّ على: $title';
  }

  @override
  String get glossaryTitle => 'المصطلحات';

  @override
  String get glossaryKicker => 'مصطلح';

  @override
  String get glossaryAll => 'كل المصطلحات';

  @override
  String get glossaryEmpty => 'لا مصطلحات في هذا الإصدار.';

  @override
  String get exploreGlossaryBody =>
      'معاني الكلمات التي تتكرر في السيرة، مع مصادرها.';

  @override
  String get sectionNotFound => 'لم نجد هذا القسم.';

  @override
  String get storyNotFound => 'لم نجد هذه القصة.';

  @override
  String get profileFullTimeline => 'الخط الزمني كاملًا';

  @override
  String get timelineTitle => 'الخط الزمني';

  @override
  String get eraPreIslam => 'قبل الإسلام';

  @override
  String get eraMakkan => 'العهد المكي';

  @override
  String get eraMadinan => 'العهد المدني';

  @override
  String get eraAfterProphet => 'بعد وفاة النبي ﷺ';

  @override
  String get eraKicker => 'المرحلة';

  @override
  String timelineOpenSection(String gender) {
    String _temp0 = intl.Intl.selectLogic(gender, {
      'female': 'اقرأ في سيرتها',
      'other': 'اقرأ في سيرته',
    });
    return '$_temp0';
  }

  @override
  String timelineEvent(String name) {
    return 'الحدث: $name';
  }

  @override
  String get storyChaptersKicker => 'الفصول';

  @override
  String get storyChaptersTitle => 'فصول القصة';

  @override
  String get storyStart => 'ابدأ القراءة';

  @override
  String storyChapterOf(String n, String total) {
    return 'الفصل $n من $total';
  }

  @override
  String get storyNextChapter => 'الفصل التالي';

  @override
  String get storyPreviousChapter => 'الفصل السابق';

  @override
  String get storyEnd => 'انتهت القصة';

  @override
  String get storyCompanions => 'صحابة في هذه القصة';

  @override
  String get bookmarkAdd => 'حفظ';

  @override
  String get bookmarkRemove => 'إزالة من المحفوظات';

  @override
  String get bookmarkSaved => 'حُفظ في المحفوظات';

  @override
  String get bookmarkRemoved => 'أُزيل من المحفوظات';

  @override
  String get continueKicker => 'تابع';

  @override
  String get continueTitle => 'تابع القراءة';

  @override
  String progressRead(String percent) {
    return 'قُرئ $percent';
  }

  @override
  String get savedKicker => 'المحفوظات';

  @override
  String get savedTitle => 'ما حفظته';

  @override
  String get savedCompanions => 'الصحابة';

  @override
  String get savedSections => 'من سِيَر الصحابة';

  @override
  String get savedStories => 'القصص';

  @override
  String get savedChapters => 'فصول القصص';

  @override
  String get savedEmptyTitle => 'لا توجد محفوظات بعد';

  @override
  String get savedEmptyMessage =>
      'احفظ ما تحب من سِيَر الصحابة وفصول السيرة النبوية والقصص لتجده هنا.';

  @override
  String get searchTooltip => 'بحث';

  @override
  String get searchHint => 'ابحث باسم أو لقب أو عنوان أو عبارة…';

  @override
  String get searchStart =>
      'ابحث في أسماء الصحابة وألقابهم وكناهم، وفي سِيَرهم والسيرة النبوية والقصص.';

  @override
  String searchNoResults(String query) {
    return 'لا نتائج لـ «$query»';
  }

  @override
  String get searchRecent => 'عمليات بحث سابقة';

  @override
  String get searchClear => 'مسح';

  @override
  String get searchKindCompanions => 'الصحابة';

  @override
  String get searchKindStories => 'القصص';

  @override
  String get searchKindSections => 'سِيَر الصحابة';

  @override
  String get searchKindChapters => 'فصول القصص';

  @override
  String homeFeaturedKicker(String gender) {
    String _temp0 = intl.Intl.selectLogic(gender, {
      'female': 'صحابية اليوم',
      'other': 'صحابي اليوم',
    });
    return '$_temp0';
  }

  @override
  String homeReadBiography(String gender) {
    String _temp0 = intl.Intl.selectLogic(gender, {
      'female': 'اقرأ سيرتها',
      'other': 'اقرأ سيرته',
    });
    return '$_temp0';
  }

  @override
  String get homeStoriesKicker => 'حكايات';

  @override
  String get homeStoriesTitle => 'قصص مختارة';

  @override
  String get settingsAppearance => 'المظهر';

  @override
  String get settingsHaptics => 'الاهتزاز عند اللمس';

  @override
  String get settingsHapticsHint =>
      'اهتزازات خفيفة عند التنقّل والحفظ وإجابات الاختبار';

  @override
  String get settingsHapticsPhoneOff =>
      'اهتزاز اللمس مُطفأ في إعدادات هاتفك، فشغّله منها ليعمل هنا';

  @override
  String get settingsReading => 'القراءة';

  @override
  String get settingsContent => 'المحتوى';

  @override
  String settingsContentVersion(String version) {
    return 'إصدار المحتوى: $version';
  }

  @override
  String get settingsChannelDraft => 'محتوى تجريبي (مسودة)';

  @override
  String get settingsChannelPublished => 'محتوى منشور';

  @override
  String get settingsChannelPreview =>
      'معاينة للمطوّر: يُعرض المحتوى كأنه معتمد، ولم يُراجَع بعد.';

  @override
  String get settingsAbout => 'عن التطبيق والمنهج';

  @override
  String get settingsSources => 'المصادر المعتمدة';

  @override
  String get settingsLicenses => 'التراخيص';

  @override
  String get feedbackTitle => 'أرسل ملاحظاتك';

  @override
  String get feedbackHint => 'خطأ، أو اقتراح، أو تصحيح في المحتوى';

  @override
  String get rateAppTitle => 'قيّم التطبيق';

  @override
  String get rateAppHint => 'في Google Play؛ تقييمك يعين غيرك على الوصول إليه';

  @override
  String get rateAppHintAppStore =>
      'في App Store؛ تقييمك يعين غيرك على الوصول إليه';

  @override
  String get supportTitle => 'ادعم صُحبة';

  @override
  String get supportHint => 'هدية اختيارية تعين على استمراره';

  @override
  String get supportIntro =>
      'إن نفعك تطبيق صُحبة، فدعمك يعين على استمراره وتحسينه، وعلى أن يبقى مجانيًا بلا إعلانات. لا يفتح الدعم محتوًى ولا ميزة؛ فكل شيء متاح للجميع. وإن كنت صغيرًا فاستأذن أهلك أولًا.';

  @override
  String supportPayment(String store) {
    return 'يُدفع المبلغ مرّة واحدة عن طريق $store، وليس اشتراكًا. للإيصال أو لاسترداد المبلغ افتح سجلّ مشترياتك في $store.';
  }

  @override
  String get supportGive => 'قدّم هدية';

  @override
  String get supportThanks =>
      'جزاك الله خيرًا! دعمك يعين على أن يبقى التطبيق مجانيًا للجميع.';

  @override
  String get supportPending =>
      'لم يؤكّد المتجر الدفع بعد. لا يلزمك أن تدفع مرّة أخرى، ويمكنك التحقق من حالته لاحقًا.';

  @override
  String get supportRecheck => 'تحقّق من حالة الدفع';

  @override
  String get supportFailed => 'لم يكتمل الدفع. حاول مرّة أخرى.';

  @override
  String get loadingApp => 'جارٍ تجهيز صُحبة';

  @override
  String get feedbackSubject => 'ملاحظات على تطبيق صُحبة';

  @override
  String get feedbackBody =>
      'ما الذي لاحظته؟\n\n\nفي أي شاشة أو نص؟\n\n\nنوع جهازك:\n';

  @override
  String feedbackCopied(String email) {
    return 'لا يوجد تطبيق بريد. نُسخ العنوان: $email';
  }

  @override
  String get feedbackSheetIntro =>
      'تصل رسالتك إلى مطوّر التطبيق عبر تطبيق البريد في جهازك، فتراها قبل إرسالها. لا يرسل التطبيق شيئًا بنفسه.';

  @override
  String get feedbackKindLabel => 'نوع الملاحظة';

  @override
  String get feedbackKindContent => 'خطأ في المحتوى';

  @override
  String get feedbackKindBug => 'مشكلة في التطبيق';

  @override
  String get feedbackKindIdea => 'اقتراح';

  @override
  String get feedbackKindThanks => 'شكر وتشجيع';

  @override
  String get feedbackMessageLabel => 'ملاحظتك';

  @override
  String get feedbackMessageHint => 'ما الذي لاحظته؟ وأين؟';

  @override
  String get feedbackAboutPassage => 'عن هذا النص';

  @override
  String get feedbackIncludeDetails => 'أرفق معلومات التطبيق';

  @override
  String feedbackDetailsHint(String details) {
    return '$details';
  }

  @override
  String get feedbackSend => 'اكتب الرسالة في البريد';

  @override
  String get feedbackCopyAddress => 'نسخ العنوان';

  @override
  String feedbackAddressCopied(String email) {
    return 'نُسخ العنوان: $email';
  }

  @override
  String feedbackMessageCopied(String email) {
    return 'لا يوجد تطبيق بريد. نُسخت رسالتك، فألصقها في رسالة إلى $email';
  }

  @override
  String get feedbackDetailsHeading => 'معلومات التطبيق';

  @override
  String feedbackDetailVersion(String version) {
    return 'الإصدار: $version';
  }

  @override
  String feedbackDetailContent(String version) {
    return 'المحتوى: $version';
  }

  @override
  String feedbackDetailSystem(String system) {
    return 'النظام: $system';
  }

  @override
  String feedbackDetailDisplay(String theme, String size) {
    return 'العرض: $theme، حجم الخط $size';
  }

  @override
  String get citationReportAction => 'أبلغ عن خطأ في هذا النص';

  @override
  String get aboutIntro =>
      'صُحبة تطبيق تعليمي يعرض سيرة النبي ﷺ وسِيَر أصحابه وقصصهم، معزوّةً كلها إلى مصادرها.';

  @override
  String get aboutMethodTitle => 'المنهج';

  @override
  String get aboutMethodBody =>
      'يسير التطبيق على منهج أهل السنة والجماعة في عرض السيرة والتاريخ، ويعزو كل معلومة إلى مصدرها، ويميّز بين الثابت والمروي والمختلف فيه وما لم يثبت. وتركّز هذه النسخة على السيرة والفضائل والمآثر وأهم الأحداث، ولا تتناول تفاصيل الفتنة.';

  @override
  String get aboutReliabilityTitle => 'درجات الثبوت';

  @override
  String get aboutReviewTitle => 'حالة المراجعة';

  @override
  String get aboutReviewDraft =>
      'لم يعتمد المحتوى مختص مؤهل بعد. تشير «مراجعة أولية» إلى فحص تحريري ومقارنة أخبار بمصادرها، ولا تعني التحقق الكامل من كل خبر أو اعتماد أسانيد جميع الروايات. وتشير «مسودة» إلى محتوى لم يخضع لهذه المراجعة بعد. يبقى الاعتماد النهائي لمختص مؤهل.';

  @override
  String get aboutReviewPublished =>
      'راجع فريق التحرير المحتوى المنشور قبل نشره: طابق كل خبر بمصدره، وبيّن درجة ثبوته، وتحقّق من نصوص الآيات والأحاديث المنقولة. وهي مراجعة تحريرية، لا اعتماد من عالم مختص، ولا حكم على أسانيد جميع الروايات؛ فإن وجدت خطأ فأخبرنا من «أرسل ملاحظاتك» في الإعدادات.';

  @override
  String get aboutImagesTitle => 'الصور';

  @override
  String get aboutImagesBody =>
      'لا يتضمن التطبيق صورًا أو رسومًا للصحابة أو للنبي ﷺ، وتُستخدم بدلًا منها الزخارف الهندسية والخط العربي. ولا توجد صور فوتوغرافية فيه حاليًا.';

  @override
  String get aboutPrivacyTitle => 'الخصوصية';

  @override
  String get aboutPrivacyBody =>
      'لا حساب في التطبيق ولا إعلانات، وكل المحتوى مضمَّن فيه ويعمل دون اتصال.\n\nولا يرسل بيانات عن استخدامك إلا إن وافقت حين يسألك، ويمكنك تغيير اختيارك من الإعدادات. إن وافقت، يرسل إلى خدمة Firebase من Google ما تفتحه وما تتمّه في التطبيق، وتقارير الأعطال، مع نوع جهازك وبلدك أو مدينتك على وجه التقريب ورقم عشوائي لهذه النسخة. ولا يرسل اسمك ولا ما تكتبه، ولا تُستعمل البيانات في الإعلانات.\n\nوعند فتحه يسأل متجر جهازك هل صدر إصدار أحدث: على Android يتولى ذلك تطبيق Google Play، وعلى iPhone يتصل التطبيق بخدمة Apple العامة ليعرف رقم آخر إصدار، ولا يرسل إليها شيئًا من بياناتك في التطبيق.\n\nتُحفظ العناصر المحفوظة ومواضع القراءة والاستماع والإعدادات ونتائج الاختبارات على جهازك فقط. يمكنك مسح المحفوظات ومواضع القراءة من الإعدادات، ويُزال كل شيء بحذف التطبيق. وقد يضمّنها نظام جهازك في نسخه الاحتياطية بحسب إعداداتك.\n\nلا يطلب التطبيق إذن الموقع ولا يقرأ موقعك.\n\nعند مشاركة نص أو تصدير بياناتك يُسلَّم المحتوى إلى نافذة المشاركة في نظام جهازك، وأنت من يختار وجهته. وعند الاستيراد لا يقرأ التطبيق إلا الملف الذي تختاره.\n\nوعند «أرسل ملاحظاتك» يُفتح تطبيق البريد في جهازك برسالة إلى المطوّر، تكتبها وترسلها بنفسك.\n\nوحين تفتح الإعدادات يسأل التطبيق متجر جهازك عن مبالغ «ادعم صُحبة». الدفع، إن اخترته، يكون في نافذة المتجر نفسه، فلا يرى التطبيق بطاقتك ولا حسابك.';

  @override
  String get sourceTypeQuran => 'القرآن الكريم';

  @override
  String get sourceTypeHadith => 'كتب الحديث';

  @override
  String get sourceTypeBiographical => 'كتب التراجم';

  @override
  String get sourceTypeHistory => 'كتب التاريخ';

  @override
  String get sourceTypeSira => 'كتب السيرة';

  @override
  String get sourceTypeTafsir => 'كتب التفسير';

  @override
  String get sourceTypeOther => 'مصادر أخرى';

  @override
  String get savedLoadErrorMessage =>
      'تعذّر تحميل المحفوظات. لم يُحذف شيء منها؛ حاول مرة أخرى.';

  @override
  String get savedItemLoading => 'جارٍ التحميل…';

  @override
  String get savedItemLoadError => 'تعذّر تحميل هذا العنصر';

  @override
  String get savedItemUnavailableTitle => 'لم يعد هذا العنصر متاحًا';

  @override
  String get savedItemUnavailableMessage =>
      'حُذف من المحتوى في تحديث سابق، ويمكنك إزالته من المحفوظات.';

  @override
  String get bookmarkUpdateFailed => 'تعذّر حفظ التغيير. حاول مرة أخرى.';

  @override
  String get progressSaveFailed => 'تعذّر حفظ موضع القراءة.';

  @override
  String get readerPassageChanged =>
      'تغيّر هذا النص منذ قراءتك الأخيرة، فعرضناه من أوله.';

  @override
  String get readerRestorePosition => 'موضعي السابق';

  @override
  String get errorUnsupportedContent =>
      'هذا المحتوى بصيغة أحدث مما يقرؤه هذا الإصدار من التطبيق. حدّث التطبيق لعرضه.';

  @override
  String get readerMarkComplete => 'أنهيتُ القراءة';

  @override
  String get readerCompleted => 'أتممتَ قراءة هذا النص.';

  @override
  String get readerReadAgain => 'اقرأه من جديد';

  @override
  String profileStartReading(String gender) {
    String _temp0 = intl.Intl.selectLogic(gender, {
      'female': 'ابدأ قراءة سيرتها',
      'other': 'ابدأ قراءة سيرته',
    });
    return '$_temp0';
  }

  @override
  String get profileContinueReading => 'تابع القراءة';

  @override
  String get profileBiographyFinishedMale => 'أتممتَ قراءة سيرته.';

  @override
  String get profileBiographyFinishedFemale => 'أتممتَ قراءة سيرتها.';

  @override
  String get profileReadFromStart => 'اقرأها من البداية';

  @override
  String get profileBiographyNotWrittenMale =>
      'لم تُكتب سيرته المفصّلة بعد؛ يعرض هذا الملف تعريفًا موجزًا ومصادره.';

  @override
  String get profileBiographyNotWrittenFemale =>
      'لم تُكتب سيرتها المفصّلة بعد؛ يعرض هذا الملف تعريفًا موجزًا ومصادره.';

  @override
  String get passageFinished => 'مكتمل';

  @override
  String get readerSectionContents => 'فهرس الأقسام';

  @override
  String get readerChapterContents => 'فهرس الفصول';

  @override
  String get readerReadingNow => 'تقرؤه الآن';

  @override
  String profileSectionCount(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n قسمًا',
      few: '$n أقسام',
      two: 'قسمان',
      one: 'قسم واحد',
    );
    return '$_temp0';
  }

  @override
  String profileResumeDetail(String title, String percent) {
    return '$title، قُرئ $percent';
  }

  @override
  String get searchScopeAll => 'الكل';

  @override
  String get searchScopeCompanions => 'أسماء الصحابة';

  @override
  String get searchScopeBiographies => 'سِيَر الصحابة';

  @override
  String get searchScopeStories => 'القصص';

  @override
  String get searchIncomplete =>
      'تعذّر تحميل بعض المحتوى، فقد تكون النتائج ناقصة.';

  @override
  String get searchFilterLabel => 'تصفية النتائج';

  @override
  String searchNoResultsIncomplete(String query) {
    return 'لا نتائج لـ «$query» فيما أمكن تحميله من المحتوى.';
  }

  @override
  String searchWithin(String name) {
    return 'في: $name';
  }

  @override
  String get undo => 'تراجع';

  @override
  String get historyTitle => 'سجل القراءة';

  @override
  String get historyEmpty => 'لم تُتمّ قراءة شيء بعد.';

  @override
  String get historyReset => 'إعادة تعيين التقدّم';

  @override
  String get continueRemove => 'إزالة من «تابع القراءة»';

  @override
  String get bookmarkRemovedUndo => 'أُزيل من المحفوظات.';

  @override
  String get usageDataTitle => 'ساعد في تحسين «صُحبة»';

  @override
  String get usageDataSent =>
      'إن وافقت، يرسل التطبيق إلى خدمة Firebase من Google: الصفحات التي تفتحها، وما تتمّه من قراءة واستماع ورحلات واختبارات، وتقريرًا حين يقع عطل. ويصحب ذلك نوع جهازك وإصدار نظامه وبلدك أو مدينتك على وجه التقريب، ورقم عشوائي لهذه النسخة من التطبيق.';

  @override
  String get usageDataNotSent =>
      'ولا يرسل اسمك ولا بريدك ولا ما تكتبه في البحث، ولا تُستعمل هذه البيانات في الإعلانات.';

  @override
  String get usageDataChoice =>
      'يعمل التطبيق كاملًا وإن لم توافق، ويمكنك تغيير اختيارك من الإعدادات متى شئت.';

  @override
  String get usageDataAgree => 'أوافق';

  @override
  String get usageDataRefuse => 'لا أوافق';

  @override
  String get usageDataYearTitle => 'في أي سنة وُلدت؟';

  @override
  String get usageDataYearWhy =>
      'نحتاج إليها قبل إرسال أي بيانات. لا يحفظها التطبيق ولا يرسلها.';

  @override
  String get usageDataYearLabel => 'سنة الميلاد (الميلادية)';

  @override
  String get usageDataBack => 'رجوع';

  @override
  String get usageDataContinue => 'متابعة';

  @override
  String get usageDataSetting => 'بيانات الاستخدام وتقارير الأعطال';

  @override
  String get usageDataSettingHint =>
      'تُرسل إلى Firebase من Google لتحسين التطبيق، دون اسمك ولا ما تكتبه';

  @override
  String get settingsYourData => 'بيانات القراءة على هذا الجهاز';

  @override
  String get settingsClearHistory => 'مسح سجل القراءة';

  @override
  String get settingsClearSaved => 'مسح المحفوظات';

  @override
  String get settingsClearLearning => 'مسح سجل المراجعة والرحلات';

  @override
  String settingsLearningCounts(String reviews, String journeys) {
    return 'أسئلة المراجعة: $reviews، الرحلات: $journeys';
  }

  @override
  String get clearLearningTitle => 'مسح سجل المراجعة والرحلات؟';

  @override
  String get clearLearningMessage =>
      'ستُحذف إجاباتك ومواعيد مراجعتها وتقدّمك في الرحلات من هذا الجهاز، ولا يمكن التراجع عن ذلك. لن تتأثر المحفوظات ولا سجل القراءة ولا الإعدادات.';

  @override
  String get learningCleared => 'مُسح سجل المراجعة والرحلات.';

  @override
  String get settingsNothingToClear => 'لا شيء لمسحه';

  @override
  String get clearHistoryTitle => 'مسح سجل القراءة؟';

  @override
  String get clearSavedTitle => 'مسح المحفوظات؟';

  @override
  String get clearConfirm => 'مسح';

  @override
  String get cancel => 'إلغاء';

  @override
  String get historyCleared => 'مُسح سجل القراءة.';

  @override
  String get savedCleared => 'مُسحت المحفوظات.';

  @override
  String historyResetDone(String title) {
    return 'أُعيد تعيين تقدّمك في «$title».';
  }

  @override
  String historyFinishedOn(String date) {
    return 'أُتمّت في $date';
  }

  @override
  String countTexts(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n نصًّا',
      few: '$n نصوص',
      two: 'نصّان',
      one: 'نص واحد',
    );
    return '$_temp0';
  }

  @override
  String countItems(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n عنصرًا',
      few: '$n عناصر',
      two: 'عنصران',
      one: 'عنصر واحد',
    );
    return '$_temp0';
  }

  @override
  String clearHistoryMessage(String what) {
    return 'سيُحذف موضع القراءة وعلامة الإتمام لـ$what من هذا الجهاز، ولا يمكن التراجع عن ذلك. لن تتأثر المحفوظات ولا الإعدادات.';
  }

  @override
  String clearSavedMessage(String what) {
    return 'سيُحذف $what من المحفوظات على هذا الجهاز، ولا يمكن التراجع عن ذلك. لن يتأثر سجل القراءة ولا الإعدادات.';
  }

  @override
  String get tabSeerah => 'السيرة';

  @override
  String get tabExplore => 'استكشف';

  @override
  String get timelineHijrahMark => 'الهجرة';

  @override
  String get timelineUndated => 'بلا تاريخ محدد';

  @override
  String mapSemantics(String count) {
    return 'خريطة تخطيطية لـ$count مواضع، وتليها قائمة بها';
  }

  @override
  String get mapZoomIn => 'تكبير الخريطة';

  @override
  String get mapZoomOut => 'تصغير الخريطة';

  @override
  String get mapNorth => 'الشمال';

  @override
  String get mapLegendIdentified => 'موضع معروف';

  @override
  String get mapLegendApproximate => 'موضع تقريبي';

  @override
  String get mapLegendUncertain => 'موضع مختلف فيه';

  @override
  String get mapApproximatePath => 'صلة بين محطتين، لا الطريق الفعلي';

  @override
  String get mapSchematicNote =>
      'خريطة تخطيطية للتوضيح، وليست رسمًا مساحيًّا دقيقًا.';

  @override
  String get mapSpreadNote =>
      'ورُسمت المواضع المتقاربة متباعدةً قليلًا لتظهر، مع حفظ جهاتها.';

  @override
  String get relationCompanion => 'صاحبه';

  @override
  String sequenceStep(String n) {
    return 'الخطوة $n';
  }

  @override
  String get sequenceOrderUncertain => 'موضعها من الترتيب غير قطعي';

  @override
  String get sceneIllustration => 'رسم توضيحي';

  @override
  String get visualTypeTimeline => 'خط زمني';

  @override
  String get visualTypeMap => 'خريطة';

  @override
  String get visualTypeRelationships => 'صلات';

  @override
  String get visualTypeSequence => 'تسلسل الأحداث';

  @override
  String get visualTypePeriods => 'مراحل زمنية';

  @override
  String get visualTypePlacePanel => 'بطاقة مكان';

  @override
  String get visualNotFound => 'هذا الرسم غير متاح في هذا الإصدار.';

  @override
  String get visualShowChart => 'الرسم';

  @override
  String get visualShowList => 'قائمة';

  @override
  String get visualNotes => 'ملاحظات على الدقة';

  @override
  String get visualSources => 'مصادر الرسم';

  @override
  String get visualOpen => 'عرض كامل';

  @override
  String get mapRouteTitle => 'محطات الطريق';

  @override
  String mapRouteLeg(String from, String to) {
    return 'من $from إلى $to';
  }

  @override
  String visualRelationOf(String relation, String person) {
    return '$relation، $person';
  }

  @override
  String get seerahSectionName => 'السيرة النبوية';

  @override
  String get seerahUnavailable => 'السيرة النبوية غير متاحة في هذا الإصدار.';

  @override
  String get seerahJourneyKicker => 'الرحلة';

  @override
  String get seerahJourneyTitle => 'فصول السيرة بالترتيب';

  @override
  String seerahJourneyNote(String n) {
    return '$n فصلًا من المولد إلى الوفاة، مقسّمة على مراحل الزمن.';
  }

  @override
  String get seerahOpenTimeline => 'السيرة على خط الزمن';

  @override
  String get seerahOpenMap => 'أماكن السيرة على الخريطة';

  @override
  String get seerahTopicsKicker => 'موضوعات';

  @override
  String get seerahTopicsTitle => 'من شمائله وهديه ﷺ';

  @override
  String get seerahEventsKicker => 'الأرشيف';

  @override
  String get seerahEventsTitle => 'أحداث فارقة';

  @override
  String get seerahPlacesKicker => 'الأطلس';

  @override
  String get seerahPlacesTitle => 'أماكن السيرة';

  @override
  String get seerahCompanionsKicker => 'الصحبة';

  @override
  String get seerahCompanionsTitle => 'صحابة في هذه السيرة';

  @override
  String get seerahMethodKicker => 'المنهج';

  @override
  String get seerahMethodTitle => 'كيف كُتبت هذه السيرة';

  @override
  String get seerahAllSources => 'كل المصادر';

  @override
  String seerahContinue(String title) {
    return 'تابع: $title';
  }

  @override
  String get seerahStart => 'ابدأ السيرة';

  @override
  String get seerahOpenSection => 'افتح السيرة النبوية';

  @override
  String seerahProgressRead(int count, String read, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'قرأتَ $read من $n فصلًا',
      few: 'قرأتَ $read من $n فصول',
      two: 'قرأتَ $read من فصلين',
      one: 'قرأتَ $read من فصل واحد',
    );
    return '$_temp0';
  }

  @override
  String get seerahProgressNone => 'لم تبدأ بعد';

  @override
  String get seerahProgressDone => 'أتممتَ السيرة';

  @override
  String get seerahReadAgain => 'اقرأها من جديد';

  @override
  String get seerahScrollHint => 'اثنا عشر فصلًا';

  @override
  String seerahChapterLabel(String number, String date) {
    return 'الفصل $number، $date';
  }

  @override
  String seerahVisualCount(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n رسمًا',
      few: '$n رسوم',
      two: 'رسمان',
      one: 'رسم توضيحي',
    );
    return '$_temp0';
  }

  @override
  String get coverageSample =>
      'هذا نص تجريبي مختصر، ولم يُكتب بالتفصيل المقصود بعد.';

  @override
  String get coverageSkeleton => 'لم يُكتب هذا النص بعد.';

  @override
  String get coverageSampleShort => 'نص تجريبي';

  @override
  String get seerahFeatureKicker => 'حدث فارق';

  @override
  String get seerahFeatureRead => 'اقرأ الفصل';

  @override
  String get seerahChapterNotFound => 'هذا الفصل غير موجود.';

  @override
  String get seerahTopicNotFound => 'هذا الموضوع غير موجود.';

  @override
  String seerahChapterOf(String number, String total, String date) {
    return 'الفصل $number من $total، $date';
  }

  @override
  String seerahTopicOf(String number, String total) {
    return 'موضوع $number من $total';
  }

  @override
  String get seerahContents => 'فصول السيرة';

  @override
  String get seerahPreviousChapter => 'الفصل السابق';

  @override
  String get seerahNextChapter => 'الفصل التالي';

  @override
  String get seerahPreviousTopic => 'الموضوع السابق';

  @override
  String get seerahNextTopic => 'الموضوع التالي';

  @override
  String get seerahTimelineTitle => 'السيرة على خط الزمن';

  @override
  String get relatedEvents => 'أحداث في هذا الفصل';

  @override
  String get relatedPlaces => 'أماكن';

  @override
  String get relatedCompanions => 'صحابة ذوو صلة';

  @override
  String get relatedChapters => 'من فصول السيرة';

  @override
  String get eventTypeHijrah => 'هجرة';

  @override
  String get eventTypeBattle => 'غزوة';

  @override
  String get eventTypeTreaty => 'صلح';

  @override
  String get eventTypePledge => 'بيعة';

  @override
  String get eventTypeAppointment => 'ولاية';

  @override
  String get eventTypeDeath => 'وفاة';

  @override
  String get eventTypeRevelation => 'وحي';

  @override
  String get eventTypeMigration => 'هجرة جماعية';

  @override
  String get eventTypeCommunity => 'بناء المجتمع';

  @override
  String get eventTypeOther => 'حدث';

  @override
  String get eventPageTitle => 'حدث من السيرة';

  @override
  String get eventNotFound => 'هذا الحدث غير موجود.';

  @override
  String get eventContext => 'ما قبله';

  @override
  String get eventOutcome => 'ما بعده';

  @override
  String get eventParticipants => 'ممن شهده';

  @override
  String get eventInSeerah => 'في السيرة النبوية';

  @override
  String get placePageTitle => 'مكان من السيرة';

  @override
  String get placeNotFound => 'هذا المكان غير موجود.';

  @override
  String placeToday(String name) {
    return 'اليوم: $name';
  }

  @override
  String get placeOnMap => 'على الخريطة';

  @override
  String get placeEvents => 'أحداث في هذا المكان';

  @override
  String get placeVisuals => 'رسوم تعرض هذا المكان';

  @override
  String get visualPageTitle => 'رسم توضيحي';

  @override
  String get exploreAll => 'الكل';

  @override
  String get exploreEvents => 'الأحداث';

  @override
  String get explorePlaces => 'الأماكن';

  @override
  String get exploreVisuals => 'الرسوم';

  @override
  String get exploreStories => 'القصص';

  @override
  String get exploreIntro =>
      'أرشيف الأحداث، وأماكن السيرة، والرسوم التوضيحية، والقصص: ادخل من أيها شئت.';

  @override
  String get exploreEventsKicker => 'الأرشيف';

  @override
  String get exploreEventsTitle => 'سجل الأحداث';

  @override
  String get exploreEventsNote =>
      'مرتبة بتواريخها كما سجّلتها المصادر، بدقتها.';

  @override
  String get exploreBeforeHijrah => 'قبل الهجرة';

  @override
  String get exploreAfterHijrah => 'بعد الهجرة';

  @override
  String get exploreVisualsKicker => 'رسوم توضيحية';

  @override
  String get exploreVisualsTitle => 'خرائط وخطوط زمنية وصلات';

  @override
  String get explorePlacesKicker => 'الأطلس';

  @override
  String get explorePlacesTitle => 'أماكن السيرة';

  @override
  String get exploreStoriesKicker => 'حكايات';

  @override
  String get exploreStoriesTitle => 'قصص من السيرة';

  @override
  String get savedSeerahChapters => 'من فصول السيرة';

  @override
  String get savedSeerahTopics => 'من موضوعات السيرة';

  @override
  String homeDiscoverTitle(String gender) {
    String _temp0 = intl.Intl.selectLogic(gender, {
      'female': 'تعرّف على صحابية',
      'other': 'تعرّف على صحابي',
    });
    return '$_temp0';
  }

  @override
  String get searchKindSeerahChapters => 'فصول السيرة النبوية';

  @override
  String get searchKindSeerahTopics => 'موضوعات السيرة';

  @override
  String get searchKindEvents => 'أحداث';

  @override
  String get searchKindPlaces => 'أماكن';

  @override
  String get searchScopeSeerah => 'السيرة النبوية';

  @override
  String get searchScopeArchive => 'الأحداث والأماكن';

  @override
  String get profileConnectionsKicker => 'في السيرة';

  @override
  String get profileConnectionsTitle => 'في فصول السيرة وأحداثها';

  @override
  String get profileEvents => 'من الأحداث المشتركة';

  @override
  String get profileVisuals => 'رسوم توضيحية';

  @override
  String get quranTextSource => 'الرسم العثماني من مشروع تنزيل';

  @override
  String get sourcesQuranTextTitle => 'نص القرآن الكريم';

  @override
  String sourcesQuranTextBody(String url) {
    return 'تُعرض الآيات بالرسم العثماني من مشروع تنزيل ($url)، كما هي دون أي تغيير، برخصة المشاع الإبداعي: نسب المصنَّف ٣٫٠. يحفظ التطبيق الآيات المقتبسة فقط، ويعرضها دون اتصال بالإنترنت.';
  }

  @override
  String get sourcesQuranNotice => 'نص الترخيص';

  @override
  String get relationsTitle => 'الصلات والأنساب';

  @override
  String get relationsIntro =>
      'من يتصل بمن من أهل السيرة: النسب والمصاهرة والصحبة والمؤاخاة، ومع كل صلة مصدرها. تظهر كل صلة عند الطرفين.';

  @override
  String relationsFilteredTitle(String name) {
    return 'صلات $name';
  }

  @override
  String get relationsShowEveryone => 'عرض صلات الجميع';

  @override
  String get relationsIncomplete =>
      'تعذّر تحميل بعض الملفات، فقد تكون هذه القائمة ناقصة.';

  @override
  String get relationsEmpty => 'لا صلات مسجّلة هنا بعد.';

  @override
  String get relationCategoryKinship => 'النسب والقرابة';

  @override
  String get relationCategoryMarriage => 'الزواج';

  @override
  String get relationCategoryCompanionship => 'الصحبة والمؤاخاة';

  @override
  String get relationCategoryLearning => 'العلم والرواية';

  @override
  String relationsOpenProfile(String name) {
    return 'فتح صفحة $name';
  }

  @override
  String get exploreRelationsKicker => 'صلات';

  @override
  String get exploreRelationsTitle => 'الأنساب والمصاهرات والصحبة';

  @override
  String get exploreRelationsBody =>
      'تصفّح صلات أهل السيرة بعضهم ببعض، مجمّعة بحسب نوعها، ومع كل صلة مصدرها.';

  @override
  String get profileAllRelations => 'كل صلاته في مستكشف الصلات';

  @override
  String get citationShareAction => 'مشاركة المقطع مع مصادره';

  @override
  String get shareSourcesHeading => 'المصادر:';

  @override
  String shareReliability(String label) {
    return 'درجة الخبر: $label';
  }

  @override
  String get shareDraftNotice =>
      'المحتوى قيد المراجعة ولم يكتمل اعتماده العلمي.';

  @override
  String shareFromApp(String appName) {
    return 'من تطبيق $appName';
  }

  @override
  String get settingsExport => 'تصدير بيانات القراءة';

  @override
  String get settingsExportSubtitle =>
      'ملف بالمحفوظات ومواضع القراءة وتقدّم الرحلات وسجل المراجعة، تحفظه أو تنقله إلى جهاز آخر.';

  @override
  String get settingsImport => 'استيراد بيانات القراءة';

  @override
  String get settingsImportSubtitle =>
      'يضيف ما في الملف إلى ما على هذا الجهاز، ويخبرك أولًا إن كان سيستبدل تقدّم رحلة.';

  @override
  String exportSubject(String appName) {
    return 'بيانات القراءة من $appName';
  }

  @override
  String importReviewCount(String count) {
    return 'سجلات مراجعة ستُضاف أو تُحدَّث: $count.';
  }

  @override
  String get importConfirmTitle => 'استيراد بيانات القراءة';

  @override
  String importConfirmMessage(String items, String texts) {
    return 'سيُضاف من المحفوظات: $items، ومن مواضع القراءة: $texts.';
  }

  @override
  String get importKeepsAll =>
      'ويبقى ما سواه على هذا الجهاز كما هو، ولا يُحذف شيء.';

  @override
  String get importKeepsRest => 'ويبقى ما سوى ذلك على هذا الجهاز كما هو.';

  @override
  String importReplacesJourneys(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'بدأت هذه الرحلات من جديد على جهاز آخر. سيحلّ التقدّم الموجود في الملف محلّ تقدّمك الحالي فيها:',
      two:
          'بدأت هاتين الرحلتين من جديد على جهاز آخر. سيحلّ التقدّم الموجود في الملف محلّ تقدّمك الحالي فيهما:',
      one:
          'بدأت هذه الرحلة من جديد على جهاز آخر. سيحلّ التقدّم الموجود في الملف محلّ تقدّمك الحالي فيها:',
    );
    return '$_temp0';
  }

  @override
  String importReplacedSteps(String journey, int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ستفقد $n خطوة',
      few: 'ستفقد $n خطوات',
      two: 'ستفقد خطوتين',
      one: 'ستفقد خطوة واحدة',
    );
    return '$journey: $_temp0';
  }

  @override
  String get importUnknownJourney => 'رحلة ليست في هذا الإصدار';

  @override
  String get importReplaceQuestion => 'هل تريد المتابعة؟';

  @override
  String get importReplace => 'استبدال ومتابعة';

  @override
  String get importExportFirst => 'تصدير بياناتي أولًا';

  @override
  String get importConfirm => 'استيراد';

  @override
  String get importNothingNew =>
      'لا جديد في هذا الملف؛ كل ما فيه موجود على هذا الجهاز.';

  @override
  String get importDone => 'تم الاستيراد.';

  @override
  String get importDoneUnchecked =>
      'تم الاستيراد، وتعذّر التحقق من بعض ما فيه الآن. سيُعاد التحقق عند فتح التطبيق مرّة أخرى.';

  @override
  String get importFailed => 'تعذّر الاستيراد، ولم يتغيّر شيء على هذا الجهاز.';

  @override
  String get exportFailed => 'تعذّر تصدير البيانات.';

  @override
  String exportTooLarge(String limit) {
    return 'بياناتك أكبر من أن تُحفظ في ملف واحد يمكن استيراده (الحدّ $limit ميغابايت)، فلم يُصدَّر شيء. بياناتك على هذا الجهاز كما هي.';
  }

  @override
  String get importRefusedTitle => 'تعذّر استيراد الملف';

  @override
  String get importRefusedNotJson => 'هذا ليس ملف بيانات صالحًا.';

  @override
  String importRefusedTooLarge(String limit) {
    return 'هذا الملف أكبر مما يُقبل (الحدّ $limit ميغابايت)، فلم يُستورد شيء.';
  }

  @override
  String get importRefusedNotAnExport =>
      'هذا الملف ليس تصديرًا لبيانات القراءة من هذا التطبيق.';

  @override
  String get importRefusedNewer =>
      'صُدّر هذا الملف من إصدار أحدث من التطبيق؛ حدّث التطبيق ثم أعد المحاولة.';

  @override
  String importRefusedInvalid(String where) {
    return 'في الملف سجل غير صالح ($where)، فلم يُستورد شيء.';
  }

  @override
  String get dialogOk => 'حسنًا';

  @override
  String get importReadFailed => 'تعذّر فتح الملف، ولم يتغير شيء.';

  @override
  String get settingsTemporary =>
      'تعذّر فتح إعداداتك المحفوظة. القراءة متاحة، لكن ما تغيّره الآن في الإعدادات لن يبقى بعد إغلاق التطبيق.';

  @override
  String get settingsTemporaryRetry => 'إعادة المحاولة';

  @override
  String get settingsTemporaryStill =>
      'ما زال فتح الإعدادات المحفوظة متعذّرًا.';

  @override
  String get settingsRestored => 'عادت إعداداتك المحفوظة.';

  @override
  String get themeShortSystem => 'تلقائي';

  @override
  String get themeShortLight => 'فاتح';

  @override
  String get themeShortDark => 'داكن';

  @override
  String get draftBadgePreliminary => 'مراجعة أولية';

  @override
  String get welcomeSkip => 'تخطَّ';

  @override
  String get welcomeNext => 'التالي';

  @override
  String get welcomeStart => 'ابدأ';

  @override
  String welcomePageLabel(String current, String total) {
    return 'الصفحة $current من $total';
  }

  @override
  String get welcome1Kicker => 'مرحبًا بك';

  @override
  String get welcome1Body =>
      'قصص الأنبياء، وسيرة النبي ﷺ، وسِيَر أصحابه وقصصهم، مرويّةً على ترتيب الزمن، ومعزوّةً كلّها إلى مصادرها.';

  @override
  String get welcomeProphetsKicker => 'قصص الأنبياء';

  @override
  String get welcomeProphetsTitle => 'من آدم إلى عيسى';

  @override
  String get welcomeProphetsBody =>
      'قصص الأنبياء عليهم السلام كما يرويها القرآن والحديث الصحيح، مع رسوم توضيحية تقرّب القصص. وخاتمهم محمد ﷺ، سيرته في الصفحة التالية.';

  @override
  String get welcomeProphetsNewTitle => 'قصص الأنبياء';

  @override
  String get welcomeProphetsNewBody =>
      'من آدم إلى عيسى عليهم السلام، كما يرويها القرآن والحديث الصحيح، مع رسوم توضيحية ورحلة «مع الأنبياء». تجدها في تبويب «الأنبياء»، وانتقلت «مكتبتي» إلى الإعدادات.';

  @override
  String get welcome2Kicker => 'السيرة النبوية';

  @override
  String get welcome2Title => 'من مكة إلى المدينة';

  @override
  String get welcome2Body =>
      'فصول السيرة على ترتيب الزمن، مع خطّ زمني للأحداث، وأطلس للأماكن، ورسوم توضيحية تقرّب المشاهد.';

  @override
  String get welcome3Kicker => 'الصحابة';

  @override
  String get welcome3Title => 'سِيَر أصحابه وقصصهم';

  @override
  String get welcome3Body =>
      'سِيَر العشرة المبشّرين بالجنة، ونخبة من الصحابة والصحابيات: تقرؤها، أو تستمع إليها، أو تشاهدها في أفلام قصيرة. ومعها قصص من السيرة، وحكايات للصغار.';

  @override
  String get welcomeJourneysKicker => 'رحلتك';

  @override
  String get welcomeWhatsNewKicker => 'جديد في صُحبة';

  @override
  String get welcomeJourneysTitle => 'خطوة كل يوم';

  @override
  String get welcomeJourneysBody =>
      'رحلات قصيرة في السيرة وسِيَر الصحابة تقرؤها خطوةً بعد خطوة، وأسئلة مراجعة تعيد إليك ما قرأته في وقته، وتذكير يومي إن شئت.';

  @override
  String get welcome4Kicker => 'المنهج';

  @override
  String get welcome4Title => 'كلّ خبر بمصدره';

  @override
  String get welcome4Body =>
      'تُعزى الأخبار إلى كتب الحديث والسيرة، وتُبيَّن درجتها: ثابت، أو رواية تاريخية، أو مختلف فيه. والمحتوى في مراجعة أولية، ولا يُعتمد قبل أن يعتمده عالم مختص. ويعمل التطبيق كلّه دون اتصال.';

  @override
  String get welcome4BodyPublished =>
      'تُعزى الأخبار إلى كتب الحديث والسيرة، وتُبيَّن درجتها: ثابت، أو رواية تاريخية، أو مختلف فيه. وقد روجع المحتوى تحريريًا بمطابقة كل خبر بمصدره قبل نشره. ويعمل التطبيق كلّه دون اتصال.';

  @override
  String get quizTitle => 'اختبر معلوماتك';

  @override
  String get quizSubtitle =>
      'أسئلة جديدة في كل جولة، من قصص الأنبياء والسيرة والصحابة، وكل إجابة تُحيلك إلى موضعها.';

  @override
  String get quizModeMixed => 'جولة منوّعة';

  @override
  String get quizModeMixedHint => 'من الأنبياء والسيرة والصحابة معًا';

  @override
  String get quizModeCompanions => 'الصحابة';

  @override
  String get quizModeCompanionsHint => 'الكنى والألقاب والأنساب والقصص';

  @override
  String get quizModeSeerah => 'السيرة النبوية';

  @override
  String get quizModeSeerahHint => 'الأحداث وتواريخها وأماكنها وترتيبها';

  @override
  String get quizModeProphets => 'قصص الأنبياء';

  @override
  String get quizModeProphetsHint => 'ألقابهم وأقوامهم وترتيب قصصهم';

  @override
  String get quizAboutProphets => 'عن الأنبياء';

  @override
  String quizQProphetByEpithet(String subject) {
    return 'مَن هو «$subject»؟';
  }

  @override
  String quizQEpithetOfProphet(String subject) {
    return 'بماذا يُعرف $subject؟';
  }

  @override
  String quizQPeopleOfProphet(String subject) {
    return 'إلى مَن أُرسل $subject؟';
  }

  @override
  String quizQProphetOfPeople(String subject) {
    return 'مَن أُرسل إلى $subject؟';
  }

  @override
  String quizQEarliestStoryStep(String subject) {
    return 'أيّ هذه كان أولًا في قصة $subject؟';
  }

  @override
  String quizBest(String score, String total) {
    return 'أفضل نتيجة: $score من $total';
  }

  @override
  String get quizNoBest => 'لم تُلعب بعد';

  @override
  String get quizNote =>
      'تُولَّد الأسئلة في كل مرة من محتوى التطبيق نفسه، وهو في مراجعة أولية.';

  @override
  String get quizNotePublished =>
      'تُولَّد الأسئلة في كل مرة من محتوى التطبيق نفسه.';

  @override
  String quizProgress(String current, String total) {
    return 'السؤال $current من $total';
  }

  @override
  String quizStreak(String count) {
    return '$count متتالية';
  }

  @override
  String get quizCorrect => 'أحسنت!';

  @override
  String get quizWrong => 'ليست هذه';

  @override
  String quizAnswerWas(String answer) {
    return 'الإجابة الصحيحة: $answer';
  }

  @override
  String get quizReadMore => 'اقرأ المزيد';

  @override
  String get quizNext => 'التالي';

  @override
  String get quizSeeResult => 'النتيجة';

  @override
  String quizScore(String score, String total) {
    return '$score من $total';
  }

  @override
  String get quizResult3 => 'ما شاء الله، معرفة راسخة!';

  @override
  String get quizResult2 => 'أحسنت، معرفة طيبة.';

  @override
  String get quizResult1 => 'بداية طيبة، والقراءة تزيدك.';

  @override
  String get quizResult0 => 'لا بأس، اقرأ ثم أعد المحاولة.';

  @override
  String get quizNewBest => 'أفضل نتيجة لك حتى الآن';

  @override
  String get quizPlayAgain => 'جولة جديدة';

  @override
  String get quizReview => 'راجع إجاباتك';

  @override
  String get quizDone => 'إنهاء';

  @override
  String get quizAboutCompanions => 'عن الصحابة';

  @override
  String get quizAboutSeerah => 'عن السيرة';

  @override
  String quizYourAnswer(String answer) {
    return 'إجابتك: $answer';
  }

  @override
  String get quizTileTitle => 'اختبر معلوماتك';

  @override
  String get quizTileSubtitle =>
      'أسئلة جديدة في كل جولة من الأنبياء والسيرة والصحابة';

  @override
  String quizQKunyaMale(String subject) {
    return 'مَن كنيتُه «$subject»؟';
  }

  @override
  String quizQKunyaFemale(String subject) {
    return 'مَن كنيتُها «$subject»؟';
  }

  @override
  String quizQKunyaOf(String subject) {
    return 'ما كنية $subject؟';
  }

  @override
  String quizQTitleMale(String subject) {
    return 'مَن لُقِّب بـ«$subject»؟';
  }

  @override
  String quizQTitleFemale(String subject) {
    return 'مَن لُقِّبت بـ«$subject»؟';
  }

  @override
  String quizQDeathMale(String subject) {
    return 'أين توفي $subject؟';
  }

  @override
  String quizQDeathFemale(String subject) {
    return 'أين توفيت $subject؟';
  }

  @override
  String quizQMember(String subject) {
    return 'أيّ هؤلاء يُعدّ في «$subject»؟';
  }

  @override
  String quizQFather(String subject) {
    return 'مَن والد $subject؟';
  }

  @override
  String quizQMother(String subject) {
    return 'مَن أمّ $subject؟';
  }

  @override
  String quizQStory(String subject) {
    return 'مَن مِن هؤلاء الصحابة ورد ذكرُه في قصة «$subject»؟';
  }

  @override
  String quizQEventYear(String subject) {
    return 'في أيّ سنة كان حدث «$subject»؟';
  }

  @override
  String get quizQEarliestEvent => 'أيّ هذه الأحداث كان أولًا؟';

  @override
  String quizQEventPlace(String subject) {
    return 'أين كان حدث «$subject»؟';
  }

  @override
  String quizQEventAtPlace(String subject) {
    return 'أيّ هذه الأحداث كان في $subject؟';
  }

  @override
  String get quizQEarliestChapter => 'أيّ هذه الفصول يأتي أولًا في السيرة؟';

  @override
  String quizOutOf(String total) {
    return 'من $total';
  }

  @override
  String get homeThisMonthKicker => 'هذا الشهر';

  @override
  String homeThisMonthTitle(String month) {
    return 'في $month من السيرة';
  }

  @override
  String homeThisMonthNote(String day, String month, String year) {
    return 'اليوم $day $month $year هـ بتقويم أم القرى، وقد يختلف يومًا عن بداية الشهر برؤية الهلال في بلدك.';
  }

  @override
  String get visitTitle => 'أماكن المدينة ومكة';

  @override
  String get visitMadinah => 'المدينة';

  @override
  String get visitMakkah => 'مكة';

  @override
  String get visitIntro =>
      'أماكن من السيرة وحياة الصحابة في المدينة ومكة وما حولهما، مع ما جرى فيها ومصادره. الصفحة تعرّف بتاريخ هذه الأماكن، وليست دليلًا للمناسك ولا لآداب الزيارة.';

  @override
  String get visitLocating => 'جارٍ تحديد موقعك…';

  @override
  String get visitOpenSettings => 'فتح الإعدادات';

  @override
  String get visitOrderedFromYou => 'الأماكن مرتبة بحسب قربها منك.';

  @override
  String visitNotInCity(String city) {
    return 'لست في $city الآن، فالأماكن مرتبة بحسب قربها من الحرم.';
  }

  @override
  String get visitPrivacy =>
      'يُستعمل موقعك على جهازك فقط لترتيب القائمة، ولا يُحفظ ولا يُرسل إلى أي جهة.';

  @override
  String visitNoPlaces(String city) {
    return 'لا أماكن مسجّلة في $city بعد.';
  }

  @override
  String get visitUnderOneKm => 'على أقل من كيلومتر منك';

  @override
  String get exploreVisitBody =>
      'أماكن السيرة في المدينة ومكة وما حولهما على خريطة واحدة، ويمكن ترتيبها بحسب قربها منك.';

  @override
  String get placeCompanions => 'صحابة ارتبط ذكرهم بالمكان';

  @override
  String placeVisitCity(String city) {
    return 'أماكن أخرى في $city';
  }

  @override
  String get journeysTitle => 'الرحلات';

  @override
  String get journeysIntro =>
      'قراءات مترابطة، خطوة بعد خطوة. اختر رحلة وسِر فيها بالوتيرة التي تناسبك.';

  @override
  String get journeyPacing =>
      'الخطوات بالترتيب، ولا يلزم أن تقرأها في أيام متتالية.';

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
      other: '$steps خطوة',
      few: '$steps خطوات',
      two: 'خطوتان',
      one: 'خطوة واحدة',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minuteCount,
      locale: localeName,
      other: 'نحو $minutes دقيقة للخطوة',
      few: 'نحو $minutes دقائق للخطوة',
      two: 'نحو دقيقتين للخطوة',
      one: 'نحو دقيقة للخطوة',
    );
    return '$_temp0، $_temp1';
  }

  @override
  String journeyProgress(String done, int totalCount, String total) {
    String _temp0 = intl.Intl.pluralLogic(
      totalCount,
      locale: localeName,
      other: '$total خطوة',
      few: '$total خطوات',
      two: 'خطوتين',
      one: 'خطوة واحدة',
    );
    return 'أنجزت $done من $_temp0';
  }

  @override
  String get journeyStart => 'ابدأ الرحلة';

  @override
  String get journeyContinue => 'تابع الرحلة';

  @override
  String get journeyPause => 'إيقاف مؤقت';

  @override
  String get journeyResume => 'استئناف الرحلة';

  @override
  String get journeyPaused =>
      'الرحلة متوقفة مؤقتًا. استأنفها حين تكون مستعدًا.';

  @override
  String get journeyRestart => 'ابدأ الرحلة من جديد';

  @override
  String get journeyRestartMessage =>
      'سيُعاد تقدّم هذه الرحلة إلى البداية. يبقى سجل القراءة والمراجعة، وتقدّم الرحلات الأخرى محفوظًا.';

  @override
  String get journeyFinished =>
      'أتممت الرحلة. يمكنك العودة إلى قراءاتها متى شئت.';

  @override
  String journeyStepNumber(String number, String total) {
    return 'الخطوة $number من $total';
  }

  @override
  String get journeyLocked => 'أكمل الخطوة السابقة أولًا';

  @override
  String get journeySkipped =>
      'تُخطّيت هذه الخطوة لأن إحدى قراءاتها لم تعد متاحة. تقدّمك السابق محفوظ.';

  @override
  String get journeyReading => 'قراءة الخطوة';

  @override
  String get journeyReadNext => 'تابع القراءة';

  @override
  String get journeyReadFirst => 'ابدأ القراءة';

  @override
  String journeyMinutes(int count, String minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'نحو $minutes دقيقة قراءة',
      few: 'نحو $minutes دقائق قراءة',
      two: 'نحو دقيقتَي قراءة',
      one: 'نحو دقيقة قراءة',
    );
    return '$_temp0';
  }

  @override
  String get journeyQuestions => 'استرجع ما قرأت';

  @override
  String get journeyReflection => 'للتأمل';

  @override
  String get journeyReflectionOnly =>
      'لا أسئلة لهذه الخطوة؛ خذ وقتك مع سؤال التأمل.';

  @override
  String get journeyCompleteStep => 'أكملت الخطوة';

  @override
  String get journeyAnswerRecorded => 'سُجّلت إجابتك';

  @override
  String journeyCorrectAnswer(String answer) {
    return 'الإجابة: $answer';
  }

  @override
  String get journeyUnavailable => 'هذه الرحلة غير متاحة في هذا الإصدار.';

  @override
  String importJourneyCount(String count) {
    return 'رحلات ستُضاف أو يُحدَّث تقدّمها: $count.';
  }

  @override
  String get nextStepTitle => 'خطوتك التالية';

  @override
  String get nextStepStartBody =>
      'اختر رحلة وابدأ بقراءة قصيرة، ثم عد متى شئت.';

  @override
  String get reviewTitle => 'مراجعة';

  @override
  String get reviewIntro => 'أسئلة من قراءاتك، تعود إليها في وقتها.';

  @override
  String get reviewStart => 'ابدأ المراجعة';

  @override
  String reviewProgress(String number, String total) {
    return 'المراجعة $number من $total';
  }

  @override
  String get reviewEmptyTitle => 'لا توجد أسئلة مستحقة الآن';

  @override
  String get reviewEmptyBody => 'يمكنك العودة إلى رحلة أو إلى ما تعلّمته.';

  @override
  String get reviewCompleteTitle => 'أتممت هذه المراجعة';

  @override
  String get reviewCompleteBody =>
      'سُجّلت إجاباتك. ستعود الأسئلة في موعدها التالي.';

  @override
  String get reviewReadPassage => 'اقرأ الموضع';

  @override
  String get reviewAlreadyAnswered =>
      'تغيّر سجل هذا السؤال منذ فتحه؛ احتفظنا بالإجابة الأحدث.';

  @override
  String get learnedTitle => 'ما تعلّمتُه';

  @override
  String get learnedIntro =>
      'موضوعات مررت بها في المراجعة. تتغير حالتها مع إجاباتك، ولا تتراجع إن فاتك يوم.';

  @override
  String get learnedEmpty => 'ابدأ برحلة، وتظهر هنا الموضوعات التي تراجعها.';

  @override
  String get learnedMastered => 'راسخة';

  @override
  String get learnedLearning => 'قيد التعلّم';

  @override
  String get learnedRevisit => 'تستحق المراجعة';

  @override
  String reviewDueCount(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n سؤالًا للمراجعة اليوم',
      few: '$n أسئلة للمراجعة اليوم',
      two: 'سؤالان للمراجعة اليوم',
      one: 'سؤال واحد للمراجعة اليوم',
    );
    return '$_temp0';
  }

  @override
  String get reminderGroup => 'الورد والتذكير';

  @override
  String get reminderTitle => 'تذكير يومي';

  @override
  String get reminderIntro =>
      'اختر وقتًا يناسبك لقراءة خطوة أو مراجعتها. يبقى التذكير متوقفًا حتى تفعّله.';

  @override
  String get reminderSwitch => 'تفعيل التذكير';

  @override
  String get reminderTime => 'وقت التذكير';

  @override
  String reminderOnAt(String time) {
    return 'يوميًا نحو $time';
  }

  @override
  String reminderOffAt(String time) {
    return 'متوقف. الوقت: $time';
  }

  @override
  String get reminderDenied =>
      'لم يُسمح بالإشعارات. يمكنك السماح بها من إعدادات الجهاز، ثم تفعيل التذكير هنا.';

  @override
  String get reminderFailed => 'تعذّر ضبط التذكير. أعد المحاولة.';

  @override
  String get reminderSystemSettings => 'إعدادات الإشعارات';

  @override
  String get reminderUnsupported => 'التذكير غير متاح على هذا الجهاز.';

  @override
  String get reminderTimingNote =>
      'قد يصل التذكير بعد الوقت المختار بحسب إعدادات الجهاز. ويبقى التذكير مضبوطًا بعد إعادة تشغيل الجهاز.';

  @override
  String get reminderNotificationTitle => 'موعدك مع صُحبة';

  @override
  String get reminderNotificationBody =>
      'خطوة صغيرة في رحلتك مع السيرة والصحابة، متى تيسّر لك.';

  @override
  String get reminderChannel => 'التذكير بالقراءة';

  @override
  String get reminderChannelDescription =>
      'تذكير يومي اختياري بالقراءة أو المراجعة.';

  @override
  String get shareCardTitle => 'بطاقة من صُحبة';

  @override
  String get shareCardSquare => 'مربع';

  @override
  String get shareCardPaper => 'ورقي';

  @override
  String get shareCardGreen => 'أخضر';

  @override
  String get shareCardNight => 'ليلي';

  @override
  String get shareCardAccent => 'اللون:';

  @override
  String get shareCardAccentGold => 'ذهبي';

  @override
  String get shareCardAccentGreen => 'أخضر';

  @override
  String get shareCardAccentPlain => 'بلون النص';

  @override
  String get shareCardStory => 'قصة';

  @override
  String get shareCardAction => 'مشاركة البطاقة';

  @override
  String get shareCardFailed => 'تعذّر تجهيز البطاقة. حاول مرة أخرى.';

  @override
  String shareCardFooter(String store) {
    String _temp0 = intl.Intl.selectLogic(store, {
      'googlePlay': 'تطبيق صُحبة • السيرة والصحابة\nGoogle Play',
      'other': 'تطبيق صُحبة • السيرة والصحابة',
    });
    return '$_temp0';
  }

  @override
  String get shareCardOption => 'بطاقة';

  @override
  String journeyNotStarted(int totalCount, String total) {
    String _temp0 = intl.Intl.pluralLogic(
      totalCount,
      locale: localeName,
      other: '$total خطوة',
      few: '$total خطوات',
      two: 'خطوتان',
      one: 'خطوة واحدة',
    );
    return 'لم تبدأ بعد، $_temp0';
  }

  @override
  String timeMorning(String time) {
    return '$time صباحًا';
  }

  @override
  String timeEvening(String time) {
    return '$time مساءً';
  }

  @override
  String get homeAllStories => 'كل القصص';

  @override
  String get homeTileContinue => 'تابع القراءة';

  @override
  String get homeTileJourney => 'رحلة اليوم';

  @override
  String get homeTileReview => 'المراجعة';

  @override
  String get homeTileMap => 'الخريطة';

  @override
  String startHereLink(String title) {
    return 'جديد هنا؟ $title';
  }

  @override
  String get dailyPortionKicker => 'ورد اليوم';

  @override
  String get dailyPortionRead => 'اقرأ';

  @override
  String get dailyPortionDone => 'قرأتُه';

  @override
  String dailyPortionMarked(String title) {
    return 'عُلّم «$title» مقروءًا';
  }

  @override
  String reminderPortionBody(String title, String minutes) {
    return 'ورد اليوم: $title، $minutes';
  }

  @override
  String dailyPortionOf(String n, String total) {
    return 'ورد اليوم: $n من $total';
  }

  @override
  String get dailyPortionComplete => 'تمّ ورد اليوم';

  @override
  String dailyPortionTomorrow(String title) {
    return 'وغدًا: $title';
  }

  @override
  String get dailyPortionReadAhead => 'اقرأه الآن';

  @override
  String dailyPortionBehind(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بقي من الأيام الماضية $n فصلًا.',
      few: 'بقي من الأيام الماضية $n فصول.',
      two: 'بقي من الأيام الماضية فصلان.',
      one: 'بقي من الأيام الماضية فصل واحد.',
    );
    return '$_temp0';
  }

  @override
  String get planContinueFromHere => 'تابع من حيث توقفت';

  @override
  String get planCatchUp => 'تدارك تدريجيًا';

  @override
  String get planTitle => 'الورد اليومي من السيرة';

  @override
  String get planNone => 'بلا خطة';

  @override
  String planPace(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n فصلًا',
      few: '$n فصول',
      two: 'فصلان',
      one: 'فصل',
    );
    return '$_temp0';
  }

  @override
  String get planNote =>
      'عدد فصول السيرة في اليوم. إن فات يوم، تختار أن تتابع من حيث توقفت أو أن تتدارك تدريجيًا.';

  @override
  String citationEdition(String edition) {
    return 'الطبعة: $edition';
  }

  @override
  String citationNumbering(String scheme) {
    return 'الترقيم: $scheme';
  }

  @override
  String readerLegendReported(String label, String explanation) {
    return '$label: $explanation';
  }

  @override
  String get listStatusNote =>
      'تدل هذه العلامة على ما لم يعتمده المراجع المختص بعد. تفاصيل المنهج في «عن التطبيق».';

  @override
  String get depthBrief => 'تعريف موجز';

  @override
  String get directoryOthers => 'صحابة آخرون';

  @override
  String get aboutCreditsTitle => 'شكر وإسناد';

  @override
  String get aboutCreditQuranBody =>
      'الآيات بالرسم العثماني من مشروع تنزيل (tanzil.net)، منقولة كما هي دون تغيير، برخصة المشاع الإبداعي: نسب المصنَّف ٣٫٠. نص الترخيص كاملًا في صفحة المصادر.';

  @override
  String get aboutCreditFontsTitle => 'الخطوط';

  @override
  String get aboutCreditAmiri =>
      'خط الأميري (Amiri)، من تصميم خالد حسني، لاسم «صُحبة» في الشعار وللرموز القليلة التي لا يتضمنها خط بلكس، وخط الأميري قرآن (Amiri Quran) لنص الآيات. برخصة الخطوط المفتوحة SIL OFL 1.1.';

  @override
  String get aboutCreditPlex =>
      'خط بلكس العربي (IBM Plex Sans Arabic) من شركة IBM، صمّمه مايك أبينك واستوديو بولد مندي مع خاجاك أبيليان ووائل مرقص، لكل نصوص التطبيق: القراءة والواجهة. برخصة الخطوط المفتوحة SIL OFL 1.1.';

  @override
  String get aboutCreditSources => 'المصادر';

  @override
  String get searchSuggestions => 'الهجرة، أبو بكر، بدر، خديجة';

  @override
  String get searchNoResultsTip => 'جرّب كلمة واحدة، أو الاسم دون لقب أو كنية.';

  @override
  String get searchBrowseCompanions => 'تصفّح الصحابة';

  @override
  String get readerTone => 'لون الصفحة';

  @override
  String get readerToneApp => 'حسب المظهر';

  @override
  String get readerToneWarmPaper => 'ورقي دافئ';

  @override
  String get readerToneWarmNight => 'ليلي دافئ';

  @override
  String get journeyStepContinue => 'تابع';

  @override
  String get progressJustStarted => 'بدأتَ القراءة';

  @override
  String profileResumeJustStarted(String title) {
    return '$title، بدأتَ القراءة';
  }

  @override
  String profileNextDetail(String title) {
    return 'التالي: $title';
  }

  @override
  String get continueNext => 'التالي';

  @override
  String get homeTileStart => 'ابدأ القراءة';

  @override
  String get welcomeStartHereTour => 'جولة تعريفية قصيرة';

  @override
  String aboutVersion(String version) {
    return 'إصدار التطبيق: $version';
  }

  @override
  String get aboutLicenses => 'تراخيص البرمجيات مفتوحة المصدر';

  @override
  String get narrationListen => 'استمع';

  @override
  String get narrationResume => 'تابع الاستماع';

  @override
  String get narrationPause => 'أوقف الاستماع مؤقتًا';

  @override
  String get narrationClose => 'أغلق الاستماع';

  @override
  String get narrationPrevious => 'الفقرة السابقة';

  @override
  String get narrationNext => 'الفقرة التالية';

  @override
  String get narrationSpeed => 'سرعة القراءة';

  @override
  String get narrationFailed => 'تعذّر تشغيل الصوت';

  @override
  String get narrationPosition => 'موضع الاستماع';

  @override
  String get narrationVoiceNote => 'قراءة آلية مسجّلة، ولا تُقرأ الآيات بها';

  @override
  String get narrationReport => 'أبلغ عن خطأ في القراءة';

  @override
  String narrationReportPlace(String time) {
    return 'التسجيل الصوتي، عند $time';
  }

  @override
  String get aboutCreditVoiceTitle => 'القراءة الصوتية';

  @override
  String get aboutCreditVoiceBody =>
      'صوت آلي مولَّد بتقنية Gemini من Google، سُجّل مسبقًا ويُحفظ داخل التطبيق. يقرأ نصوص التطبيق كما هي، ولا تُقرأ به الآيات القرآنية.';

  @override
  String get filmWatch => 'شاهد الفيلم';

  @override
  String get filmFullScreen => 'ملء الشاشة';

  @override
  String get filmClose => 'أغلق ملء الشاشة';

  @override
  String get filmReplay => 'أعد المشاهدة';

  @override
  String get filmCaptions => 'الكلام مكتوبًا على الشاشة';

  @override
  String get narrationSayName => 'استمع إلى الاسم';

  @override
  String get overviewFilmTitle => 'جولة في صُحبة';

  @override
  String get overviewFilmHide => 'أخفِ الفيلم';

  @override
  String get seerahFilmTitle => 'جولة في السيرة';

  @override
  String get seerahFilm =>
      'السيرة النبوية: حياة النبي محمد ﷺ من مولده إلى وفاته.\nوُلد في مكة، وعرفه قومه بالصدق والأمانة.\nوفي غار حراء نزل عليه الوحي، فدعا إلى الله وصبر على الأذى.\nثم هاجر إلى المدينة، فبنى المسجد وآخى بين المهاجرين والأنصار.\nثم فتح مكة، وحجّ بالناس حجة الوداع.\nاقرأ فصولها بالترتيب، أو ابدأ بما تشاء.';

  @override
  String get companionsFilmTitle => 'جولة مع الصحابة';

  @override
  String get companionsFilm =>
      'الصحابة: من لقي النبي ﷺ مؤمنًا به ومات على الإسلام.\nمنهم المهاجرون الذين تركوا ديارهم، والأنصار الذين آووا ونصروا.\nومنهم الخلفاء الراشدون، والعشرة المبشرون بالجنة، وأمهات المؤمنين.\nحفظوا القرآن، ورووا الحديث، وحملوا الدين إلى الناس.\nاختر اسمًا لتعرف سيرته: اقرأ، أو استمع، أو شاهد.';

  @override
  String get prophetsFilmTitle => 'جولة مع الأنبياء';

  @override
  String get prophetsFilm =>
      'قصص الأنبياء: أخبارهم كما جاءت في القرآن والحديث الصحيح.\nسمّى الله منهم في القرآن خمسة وعشرين، أولهم آدم عليه السلام، وآخرهم محمد ﷺ.\nودعوتهم واحدة: أن يعبد الناس الله وحده.\nنجّى الله نوحًا عليه السلام ومن آمن معه في السفينة.\nوسلّم إبراهيم عليه السلام من النار.\nوشقّ البحر لموسى عليه السلام وقومه.\nاقرأ قصصهم بالترتيب، أو استمع، أو شاهد.';

  @override
  String get overviewFilm =>
      'صُحبة: السيرة النبوية وسِيَر الصحابة في تطبيق واحد.\nاقرأ السيرة فصلًا فصلًا، من مكة إلى المدينة.\nوتعرّف على حياة الصحابة والصحابيات.\nاقرأ، أو استمع، أو شاهد فيلمًا قصيرًا.\nومع أهلك حكايات تجتمعون عليها.\nمجانًا، بلا إعلانات، وبلا حاجة إلى الإنترنت.\nأهلًا بك في صُحبة.';

  @override
  String get tabProphets => 'الأنبياء';

  @override
  String get prophetsSectionName => 'قصص الأنبياء';

  @override
  String get prophetsUnavailableTitle => 'قصص الأنبياء قيد الإعداد';

  @override
  String get prophetsUnavailableMessage =>
      'تُنشر قصص الأنبياء هنا بعد مراجعتها. وإلى ذلك الحين، ابدأ بالسيرة النبوية.';

  @override
  String get prophetsChainKicker => 'من آدم إلى محمد ﷺ';

  @override
  String get prophetsChainTitle => 'سلسلة الأنبياء';

  @override
  String get prophetsChainNote =>
      'على الترتيب الشائع في كتب قصص الأنبياء، وما لم يثبت موضعه منه مبيَّن في رسم السلسلة.';

  @override
  String get prophetsVisualsKicker => 'رسوم توضيحية';

  @override
  String get prophetsVisualsTitle => 'بالرسم';

  @override
  String get prophetsMethodTitle => 'كيف كُتبت هذه القصص';

  @override
  String prophetsCount(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n نبيًّا في هذا الإصدار',
      few: '$n أنبياء في هذا الإصدار',
      two: 'نبيّان في هذا الإصدار',
      one: 'نبي واحد في هذا الإصدار',
    );
    return '$_temp0';
  }

  @override
  String get prophetsStart => 'ابدأ القصص';

  @override
  String get homeProphetKicker => 'نبي اليوم';

  @override
  String get homeProphetTitle => 'من قصص الأنبياء';

  @override
  String get homeReadProphet => 'اقرأ قصته';

  @override
  String get homeAllProphets => 'كل الأنبياء';

  @override
  String prophetPassages(int count, String n) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n مقطعًا',
      few: '$n مقاطع',
      two: 'مقطعان',
      one: 'مقطع واحد',
    );
    return '$_temp0';
  }

  @override
  String prophetSentTo(String people) {
    return 'أُرسل إلى $people';
  }

  @override
  String prophetPassagesRead(String done, String total) {
    return 'قرأت $done من $total';
  }

  @override
  String get prophetsSealKicker => 'خاتم النبيين';

  @override
  String get prophetsSealTitle => 'محمد رسول الله ﷺ';

  @override
  String get prophetsSealBody => 'سيرته ﷺ في قسم السيرة النبوية.';

  @override
  String get prophetNotFound => 'هذا النبي غير موجود في هذا الإصدار.';

  @override
  String prophetNumber(String n, String total) {
    return '$n من $total';
  }

  @override
  String get prophetSurahs => 'سور ذُكرت فيها قصته';

  @override
  String surahName(String name) {
    return 'سورة $name';
  }

  @override
  String prophetContinue(String title) {
    return 'تابع: $title';
  }

  @override
  String get prophetStart => 'ابدأ القصة';

  @override
  String get prophetPassagesTitle => 'القصة مقطعًا مقطعًا';

  @override
  String get prophetPrevious => 'النبي السابق';

  @override
  String get prophetNext => 'النبي التالي';

  @override
  String get prophetSectionNotFound => 'هذا المقطع غير موجود.';

  @override
  String prophetSectionOf(String name, String n, String total) {
    return '$name، المقطع $n من $total';
  }

  @override
  String get prophetPreviousPassage => 'المقطع السابق';

  @override
  String get prophetNextPassage => 'المقطع التالي';

  @override
  String get savedProphets => 'الأنبياء';

  @override
  String get savedProphetSections => 'من قصص الأنبياء';

  @override
  String get settingsLibrarySubtitle =>
      'المحفوظات، ومتابعة القراءة، والرحلات، والمراجعة، وسجل القراءة';

  @override
  String get searchKindProphets => 'قصص الأنبياء';

  @override
  String get ramadanApproachingTitle => 'رمضان على الأبواب';

  @override
  String ramadanDaysToGo(int count, String days) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بقي $days يومًا',
      few: 'بقيت $days أيام',
      two: 'بقي يومان',
      one: 'بقي يوم واحد',
    );
    return '$_temp0 بتقويم أم القرى';
  }

  @override
  String get ramadanApproachingBody =>
      'صُحبة معك فيه بقصص ما كان في رمضان من السيرة.';

  @override
  String ramadanDay(String day, String year) {
    return 'اليوم $day من رمضان $year';
  }

  @override
  String get ramadanTitle => 'رمضان كريم';

  @override
  String get ramadanBody => 'فيه بدأ نزول القرآن، وفيه كانت غزوة بدر وفتح مكة.';

  @override
  String get ramadanLastTenTitle => 'العشر الأواخر';

  @override
  String get ramadanLastTenBody =>
      'كان النبي ﷺ يعتكف فيها، ويجتهد فيها ما لا يجتهد في غيرها.';

  @override
  String eidDay(String day, String year) {
    return '$day شوّال $year';
  }

  @override
  String get eidTitle => 'عيد مبارك';

  @override
  String get eidBody =>
      'تقبّل الله منا ومنكم. وكان لأهل المدينة يومان يلعبون فيهما، فأبدلهم الله بهما الفطر والأضحى.';

  @override
  String get ramadanReadSource => 'اقرأ في السيرة';

  @override
  String get ramadanMonthStories => 'قصص هذا الشهر';

  @override
  String get ramadanHide => 'أخفِ حتى العام القادم';

  @override
  String ramadanNotifyMe(String phase) {
    String _temp0 = intl.Intl.selectLogic(phase, {
      'approaching': 'نبّهني عند دخول رمضان',
      'ramadan': 'نبّهني بالعشر الأواخر والعيد',
      'lastTen': 'نبّهني بالعيد',
      'other': 'نبّهني',
    });
    return '$_temp0';
  }

  @override
  String get ramadanNotifyOn =>
      'سيصلك تنبيه عند دخول رمضان، وليلة العشر الأواخر، وصباح العيد.';

  @override
  String get seasonSwitch => 'رمضان والعيد';

  @override
  String get seasonSwitchNote =>
      'تنبيه عند دخول رمضان، وليلة العشر الأواخر، وصباح العيد، بتقويم أم القرى.';

  @override
  String get seasonRamadanTitle => 'رمضان كريم';

  @override
  String get seasonRamadanBody =>
      'أهلًا بشهر القرآن. اقرأ في صُحبة ما كان في رمضان من السيرة.';

  @override
  String get seasonLastTenTitle => 'العشر الأواخر';

  @override
  String get seasonLastTenBody =>
      'من الليلة تبدأ العشر الأواخر، وكان النبي ﷺ يجتهد فيها ما لا يجتهد في غيرها.';

  @override
  String get seasonEidTitle => 'عيد مبارك';

  @override
  String get seasonEidBody => 'تقبّل الله منا ومنكم، وكل عام وأنتم بخير.';

  @override
  String get seasonChannel => 'رمضان والعيد';

  @override
  String get seasonChannelDescription =>
      'تنبيه عند دخول رمضان والعشر الأواخر والعيد.';

  @override
  String get updateKicker => 'تحديث متاح';

  @override
  String get updateTitle => 'إصدار جديد من صُحبة';

  @override
  String get updateBody =>
      'نُشر إصدار أحدث من الذي على جهازك. حدّث التطبيق لتصلك آخر الإضافات والإصلاحات.\n\nوتبقى محفوظاتك ومواضع قراءتك كما هي.';

  @override
  String updateFrom(String store) {
    return 'حدّث من $store';
  }

  @override
  String get updateLater => 'لاحقًا';

  @override
  String get updateOpenFailed =>
      'تعذّر فتح المتجر. افتحه بنفسك وابحث عن «صُحبة».';
}
