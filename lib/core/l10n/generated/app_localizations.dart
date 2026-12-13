import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// Working app name, shown in the app bar and the task switcher.
  ///
  /// In ar, this message translates to:
  /// **'صُحبة'**
  String get appTitle;

  /// Title of the developer-facing design system gallery.
  ///
  /// In ar, this message translates to:
  /// **'معرض نظام التصميم'**
  String get designGalleryTitle;

  /// Theme option that follows the device setting.
  ///
  /// In ar, this message translates to:
  /// **'حسب النظام'**
  String get themeModeSystem;

  /// Light theme option.
  ///
  /// In ar, this message translates to:
  /// **'المظهر الفاتح'**
  String get themeModeLight;

  /// Dark theme option.
  ///
  /// In ar, this message translates to:
  /// **'المظهر الداكن'**
  String get themeModeDark;

  /// Tooltip and accessibility label of the button that cycles the theme mode.
  ///
  /// In ar, this message translates to:
  /// **'تغيير المظهر'**
  String get changeThemeTooltip;

  /// Bottom navigation: home tab.
  ///
  /// In ar, this message translates to:
  /// **'الرئيسية'**
  String get tabHome;

  /// Bottom navigation: companions directory tab.
  ///
  /// In ar, this message translates to:
  /// **'الصحابة'**
  String get tabCompanions;

  /// Bottom navigation: the reader's own tab (continue reading and saved items). Kept short so it never wraps in the bar.
  ///
  /// In ar, this message translates to:
  /// **'مكتبتي'**
  String get tabSaved;

  /// Bottom navigation: settings tab.
  ///
  /// In ar, this message translates to:
  /// **'الإعدادات'**
  String get tabSettings;

  /// Placeholder title for screens not built yet.
  ///
  /// In ar, this message translates to:
  /// **'قيد الإنشاء'**
  String get underConstructionTitle;

  /// Placeholder message for screens not built yet.
  ///
  /// In ar, this message translates to:
  /// **'ستُضاف هذه الشاشة في مرحلة لاحقة من التطوير.'**
  String get underConstructionMessage;

  /// Title shown for an unknown route or deep link.
  ///
  /// In ar, this message translates to:
  /// **'الصفحة غير موجودة'**
  String get notFoundTitle;

  /// Explanation shown for an unknown route.
  ///
  /// In ar, this message translates to:
  /// **'قد يكون الرابط قديمًا أو غير صحيح.'**
  String get notFoundMessage;

  /// Button that returns to the home tab.
  ///
  /// In ar, this message translates to:
  /// **'العودة إلى الرئيسية'**
  String get goHome;

  /// Title of the generic error view.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر عرض هذا المحتوى'**
  String get errorTitle;

  /// Message of the generic error view.
  ///
  /// In ar, this message translates to:
  /// **'حدث خطأ غير متوقع. حاول مرة أخرى.'**
  String get errorMessage;

  /// Retry button.
  ///
  /// In ar, this message translates to:
  /// **'إعادة المحاولة'**
  String get retry;

  /// Accessibility label for loading placeholders.
  ///
  /// In ar, this message translates to:
  /// **'جارٍ التحميل'**
  String get loading;

  /// Reliability level: established in the sources.
  ///
  /// In ar, this message translates to:
  /// **'ثابت'**
  String get reliabilityEstablished;

  /// Reliability level: a historical report.
  ///
  /// In ar, this message translates to:
  /// **'رواية تاريخية'**
  String get reliabilityReported;

  /// Reliability level: disputed.
  ///
  /// In ar, this message translates to:
  /// **'مختلف فيه'**
  String get reliabilityDisputed;

  /// Reliability level: not reliably documented.
  ///
  /// In ar, this message translates to:
  /// **'غير معروف'**
  String get reliabilityUnknown;

  /// Screen-reader label of a reliability badge.
  ///
  /// In ar, this message translates to:
  /// **'درجة الثبوت: {level}'**
  String reliabilitySemantics(String level);

  /// Shown on reliability badges of unreviewed (draft) content.
  ///
  /// In ar, this message translates to:
  /// **'تصنيف مبدئي بانتظار المراجعة'**
  String get reliabilityProvisional;

  /// A year after the Hijrah.
  ///
  /// In ar, this message translates to:
  /// **'{year} هـ'**
  String dateHijriYear(String year);

  /// A year before the Hijrah.
  ///
  /// In ar, this message translates to:
  /// **'{year} قبل الهجرة'**
  String dateBeforeHijraYear(String year);

  /// A Gregorian year.
  ///
  /// In ar, this message translates to:
  /// **'{year} م'**
  String dateGregorianYear(String year);

  /// A span of years after the Hijrah.
  ///
  /// In ar, this message translates to:
  /// **'{start} – {end} هـ'**
  String dateHijriRange(String start, String end);

  /// A span of years before the Hijrah.
  ///
  /// In ar, this message translates to:
  /// **'{start} – {end} قبل الهجرة'**
  String dateBeforeHijraRange(String start, String end);

  /// A span of Gregorian years.
  ///
  /// In ar, this message translates to:
  /// **'{start} – {end} م'**
  String dateGregorianRange(String start, String end);

  /// A span between two fully formatted dates (e.g. across the Hijrah).
  ///
  /// In ar, this message translates to:
  /// **'{start} – {end}'**
  String dateSpan(String start, String end);

  /// Day, Hijri month name and formatted year.
  ///
  /// In ar, this message translates to:
  /// **'{day} {month} {year}'**
  String dateDayMonthYear(String day, String month, String year);

  /// Hijri month name and formatted year.
  ///
  /// In ar, this message translates to:
  /// **'{month} {year}'**
  String dateMonthYear(String month, String year);

  /// An approximate date.
  ///
  /// In ar, this message translates to:
  /// **'نحو سنة {date}'**
  String dateApprox(String date);

  /// Hijri date followed by the Gregorian year.
  ///
  /// In ar, this message translates to:
  /// **'{hijri} / {gregorian}'**
  String dateWithGregorian(String hijri, String gregorian);

  /// A date that is not reliably documented.
  ///
  /// In ar, this message translates to:
  /// **'غير معروف على وجه التحقيق'**
  String get dateUnknown;

  /// Hijri month name by number (1–12).
  ///
  /// In ar, this message translates to:
  /// **'{month, select, 1{المحرّم} 2{صفر} 3{ربيع الأول} 4{ربيع الآخر} 5{جمادى الأولى} 6{جمادى الآخرة} 7{رجب} 8{شعبان} 9{رمضان} 10{شوّال} 11{ذو القعدة} 12{ذو الحجة} other{}}'**
  String hijriMonthName(String month);

  /// A Qur'an reference to one ayah.
  ///
  /// In ar, this message translates to:
  /// **'{surah}: {ayah}'**
  String quranRef(String surah, String ayah);

  /// A Qur'an reference to a run of ayahs.
  ///
  /// In ar, this message translates to:
  /// **'{surah}: {from}–{to}'**
  String quranRefRange(String surah, String from, String to);

  /// A percentage.
  ///
  /// In ar, this message translates to:
  /// **'{value}٪'**
  String percent(String value);

  /// Label on every item whose content has not been approved by a qualified reviewer.
  ///
  /// In ar, this message translates to:
  /// **'مسودة'**
  String get draftBadge;

  /// Banner shown while the app runs on unreviewed (draft) content.
  ///
  /// In ar, this message translates to:
  /// **'المحتوى قيد المراجعة'**
  String get draftBannerTitle;

  /// Explanation under the draft banner.
  ///
  /// In ar, this message translates to:
  /// **'لم يكتمل الاعتماد العلمي بعد. تفاصيل المنهج في «عن التطبيق».'**
  String get draftBannerMessage;

  /// Category filter: show every companion.
  ///
  /// In ar, this message translates to:
  /// **'الكل'**
  String get directoryAll;

  /// Empty state of a filtered directory.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد صحابة في هذا التصنيف بعد.'**
  String get directoryEmpty;

  /// Shown for an unknown companion link.
  ///
  /// In ar, this message translates to:
  /// **'لم نجد هذا الصحابي.'**
  String get companionNotFound;

  /// Button on the companion-not-found state.
  ///
  /// In ar, this message translates to:
  /// **'العودة إلى الصحابة'**
  String get backToDirectory;

  /// Profile section title for key facts.
  ///
  /// In ar, this message translates to:
  /// **'في سطور'**
  String get profileAtAGlance;

  /// Fact label.
  ///
  /// In ar, this message translates to:
  /// **'المولد'**
  String get profileBirth;

  /// Fact label.
  ///
  /// In ar, this message translates to:
  /// **'الوفاة'**
  String get profileDeath;

  /// Fact label.
  ///
  /// In ar, this message translates to:
  /// **'مكان الوفاة'**
  String get profileDeathPlace;

  /// Kicker above the list of biography sections.
  ///
  /// In ar, this message translates to:
  /// **'الفصول'**
  String get profileSectionsKicker;

  /// Profile: title over the biography's sections (review F11).
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{فصول سيرتها} other{فصول سيرته}}'**
  String profileSectionsTitle(String gender);

  /// Kicker above the timeline preview.
  ///
  /// In ar, this message translates to:
  /// **'التسلسل'**
  String get profileTimelineKicker;

  /// Title of the timeline preview (male).
  ///
  /// In ar, this message translates to:
  /// **'محطات من حياته'**
  String get profileTimelineTitle;

  /// Title of the timeline preview (female).
  ///
  /// In ar, this message translates to:
  /// **'محطات من حياتها'**
  String get profileTimelineTitleFemale;

  /// Kicker above the stories list.
  ///
  /// In ar, this message translates to:
  /// **'حكايات'**
  String get profileStoriesKicker;

  /// Title of the stories list.
  ///
  /// In ar, this message translates to:
  /// **'قصص من السيرة'**
  String get profileStoriesTitle;

  /// Kicker above related people.
  ///
  /// In ar, this message translates to:
  /// **'الصلات'**
  String get profileRelatedKicker;

  /// Title of the related people list.
  ///
  /// In ar, this message translates to:
  /// **'ذوو صلة'**
  String get profileRelatedTitle;

  /// Kicker above the reference list.
  ///
  /// In ar, this message translates to:
  /// **'المصادر'**
  String get profileReferencesKicker;

  /// Profile: title over the biography's references (review F11).
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{مراجع سيرتها} other{مراجع سيرته}}'**
  String profileReferencesTitle(String gender);

  /// Relation label.
  ///
  /// In ar, this message translates to:
  /// **'الأب'**
  String get relationFather;

  /// Relation label.
  ///
  /// In ar, this message translates to:
  /// **'الأم'**
  String get relationMother;

  /// Relation label.
  ///
  /// In ar, this message translates to:
  /// **'من الأبناء'**
  String get relationChild;

  /// Relation label.
  ///
  /// In ar, this message translates to:
  /// **'من الأزواج'**
  String get relationSpouse;

  /// Relation label.
  ///
  /// In ar, this message translates to:
  /// **'من الإخوة'**
  String get relationSibling;

  /// Relation label.
  ///
  /// In ar, this message translates to:
  /// **'من الأقارب'**
  String get relationRelative;

  /// Relation label.
  ///
  /// In ar, this message translates to:
  /// **'من شيوخه'**
  String get relationTeacher;

  /// Relation label.
  ///
  /// In ar, this message translates to:
  /// **'من تلاميذه'**
  String get relationStudent;

  /// Relation label.
  ///
  /// In ar, this message translates to:
  /// **'أخوه في المؤاخاة'**
  String get relationBrotherhood;

  /// Title of the citation sheet.
  ///
  /// In ar, this message translates to:
  /// **'مصادر هذه المعلومة'**
  String get citationsTitle;

  /// Screen-reader label of a citation marker.
  ///
  /// In ar, this message translates to:
  /// **'عرض المصادر ({count})'**
  String citationsButton(String count);

  /// Shown when a citation's volume/page/number has not been checked.
  ///
  /// In ar, this message translates to:
  /// **'الموضع بانتظار التحقق'**
  String get citationLocatorPending;

  /// Citation volume.
  ///
  /// In ar, this message translates to:
  /// **'ج {volume}'**
  String citationVolume(String volume);

  /// Citation page.
  ///
  /// In ar, this message translates to:
  /// **'ص {page}'**
  String citationPage(String page);

  /// Hadith number.
  ///
  /// In ar, this message translates to:
  /// **'رقم {number}'**
  String citationHadithNumber(String number);

  /// Author with death year.
  ///
  /// In ar, this message translates to:
  /// **'{author} (ت {year} هـ)'**
  String citationAuthorDeath(String author, String year);

  /// A hadith grading and who made it.
  ///
  /// In ar, this message translates to:
  /// **'{grade} — {gradedBy}'**
  String citationGrading(String grade, String gradedBy);

  /// Hadith grade.
  ///
  /// In ar, this message translates to:
  /// **'صحيح'**
  String get gradeSahih;

  /// Hadith grade.
  ///
  /// In ar, this message translates to:
  /// **'حسن'**
  String get gradeHasan;

  /// Hadith grade.
  ///
  /// In ar, this message translates to:
  /// **'ضعيف'**
  String get gradeDaif;

  /// Fallback when a cited source is missing.
  ///
  /// In ar, this message translates to:
  /// **'مصدر غير معروف'**
  String get citationUnknownSource;

  /// Notice in the citation sheet for draft content.
  ///
  /// In ar, this message translates to:
  /// **'إحالات قيد المراجعة.'**
  String get citationDraftNotice;

  /// Explains the established level.
  ///
  /// In ar, this message translates to:
  /// **'من القرآن الكريم، أو حديث صحيح أو حسن، أو مما اتفق عليه المؤرخون.'**
  String get reliabilityExplainEstablished;

  /// Explains the reported level.
  ///
  /// In ar, this message translates to:
  /// **'وردت في كتب السيرة والتاريخ، ولم يُحكم على إسنادها.'**
  String get reliabilityExplainReported;

  /// Explains the disputed level.
  ///
  /// In ar, this message translates to:
  /// **'تعدّدت فيه الروايات أو اختلف فيه أهل العلم.'**
  String get reliabilityExplainDisputed;

  /// Explains the unknown level.
  ///
  /// In ar, this message translates to:
  /// **'لم يثبت على وجه التحقيق.'**
  String get reliabilityExplainUnknown;

  /// Reading time; count drives the plural form, minutes is the formatted number.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =1{دقيقة قراءة} =2{دقيقتا قراءة} few{{minutes} دقائق قراءة} other{{minutes} دقيقة قراءة}}'**
  String storyReadingMinutes(int count, String minutes);

  /// Kicker above the key facts of a profile.
  ///
  /// In ar, this message translates to:
  /// **'تعريف'**
  String get profileAtAGlanceKicker;

  /// Reader navigation.
  ///
  /// In ar, this message translates to:
  /// **'القسم التالي'**
  String get readerNextSection;

  /// Reader navigation.
  ///
  /// In ar, this message translates to:
  /// **'القسم السابق'**
  String get readerPreviousSection;

  /// Heading of the source list at the end of a section.
  ///
  /// In ar, this message translates to:
  /// **'مصادر هذا القسم'**
  String get readerSectionSources;

  /// Title and tooltip of the reading settings sheet.
  ///
  /// In ar, this message translates to:
  /// **'إعدادات القراءة'**
  String get readerSettings;

  /// Slider label; size is the formatted point size.
  ///
  /// In ar, this message translates to:
  /// **'حجم خط القراءة: {size}'**
  String readerTextSize(String size);

  /// Preview sentence in the reading settings.
  ///
  /// In ar, this message translates to:
  /// **'هذا نصٌّ لمعاينة حجم خط القراءة.'**
  String get readerTextSample;

  /// Label of the digit style choice.
  ///
  /// In ar, this message translates to:
  /// **'الأرقام'**
  String get readerDigits;

  /// Arabic-Indic digits option.
  ///
  /// In ar, this message translates to:
  /// **'عربية (١٢٣)'**
  String get digitsArabicIndic;

  /// Western digits option.
  ///
  /// In ar, this message translates to:
  /// **'غربية (123)'**
  String get digitsWestern;

  /// Heading of a Qur'an quotation; ref is e.g. التوبة: ٤٠.
  ///
  /// In ar, this message translates to:
  /// **'قال الله تعالى — {ref}'**
  String quranReference(String ref);

  /// Shown only if the bundled Qur'an text cannot be loaded.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر عرض نص الآية الآن، والمرجع أعلاه.'**
  String get quranTextPending;

  /// Kicker of a hadith quotation.
  ///
  /// In ar, this message translates to:
  /// **'حديث'**
  String get hadithLabel;

  /// Kicker of a historical report quotation.
  ///
  /// In ar, this message translates to:
  /// **'رواية'**
  String get reportLabel;

  /// Shown when a quotation's exact wording has not been copied from the source yet.
  ///
  /// In ar, this message translates to:
  /// **'النص بانتظار نقله من المصدر المعتمد.'**
  String get quoteTextPending;

  /// Kicker of a dispute note.
  ///
  /// In ar, this message translates to:
  /// **'مسألة مختلف فيها'**
  String get disputeLabel;

  /// Expands a dispute note.
  ///
  /// In ar, this message translates to:
  /// **'عرض الأقوال ({count})'**
  String disputeShowOpinions(String count);

  /// Label of one opinion.
  ///
  /// In ar, this message translates to:
  /// **'القول {n}'**
  String disputeOpinion(String n);

  /// Kicker of an editorial lesson.
  ///
  /// In ar, this message translates to:
  /// **'درس وعبرة'**
  String get lessonLabel;

  /// Link under a lesson to the passage it is drawn from.
  ///
  /// In ar, this message translates to:
  /// **'مبنيّ على: {title}'**
  String lessonBasedOn(String title);

  /// The glossary page and its Explore entry.
  ///
  /// In ar, this message translates to:
  /// **'المصطلحات'**
  String get glossaryTitle;

  /// Kicker of a term sheet.
  ///
  /// In ar, this message translates to:
  /// **'مصطلح'**
  String get glossaryKicker;

  /// Opens the glossary from a term sheet.
  ///
  /// In ar, this message translates to:
  /// **'كل المصطلحات'**
  String get glossaryAll;

  /// Glossary empty state.
  ///
  /// In ar, this message translates to:
  /// **'لا مصطلحات في هذا الإصدار.'**
  String get glossaryEmpty;

  /// Explore entry body for the glossary.
  ///
  /// In ar, this message translates to:
  /// **'معاني الكلمات التي تتكرر في السيرة، مع مصادرها.'**
  String get exploreGlossaryBody;

  /// Unknown section link.
  ///
  /// In ar, this message translates to:
  /// **'لم نجد هذا القسم.'**
  String get sectionNotFound;

  /// Unknown story link.
  ///
  /// In ar, this message translates to:
  /// **'لم نجد هذه القصة.'**
  String get storyNotFound;

  /// Button from the profile to the timeline.
  ///
  /// In ar, this message translates to:
  /// **'الخط الزمني كاملًا'**
  String get profileFullTimeline;

  /// Timeline screen title.
  ///
  /// In ar, this message translates to:
  /// **'الخط الزمني'**
  String get timelineTitle;

  /// Timeline era.
  ///
  /// In ar, this message translates to:
  /// **'قبل الإسلام'**
  String get eraPreIslam;

  /// Timeline era.
  ///
  /// In ar, this message translates to:
  /// **'العهد المكي'**
  String get eraMakkan;

  /// Timeline era.
  ///
  /// In ar, this message translates to:
  /// **'العهد المدني'**
  String get eraMadinan;

  /// Timeline era.
  ///
  /// In ar, this message translates to:
  /// **'بعد وفاة النبي ﷺ'**
  String get eraAfterProphet;

  /// Kicker above each era of the timeline.
  ///
  /// In ar, this message translates to:
  /// **'المرحلة'**
  String get eraKicker;

  /// Timeline entry: opens the linked section of the companion's biography (review F11).
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{اقرأ في سيرتها} other{اقرأ في سيرته}}'**
  String timelineOpenSection(String gender);

  /// Names the historical event linked to a timeline entry.
  ///
  /// In ar, this message translates to:
  /// **'الحدث: {name}'**
  String timelineEvent(String name);

  /// Kicker above a story's chapter list.
  ///
  /// In ar, this message translates to:
  /// **'الفصول'**
  String get storyChaptersKicker;

  /// Title of a story's chapter list.
  ///
  /// In ar, this message translates to:
  /// **'فصول القصة'**
  String get storyChaptersTitle;

  /// Opens the first chapter.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ القراءة'**
  String get storyStart;

  /// Chapter position.
  ///
  /// In ar, this message translates to:
  /// **'الفصل {n} من {total}'**
  String storyChapterOf(String n, String total);

  /// Reader navigation.
  ///
  /// In ar, this message translates to:
  /// **'الفصل التالي'**
  String get storyNextChapter;

  /// Reader navigation.
  ///
  /// In ar, this message translates to:
  /// **'الفصل السابق'**
  String get storyPreviousChapter;

  /// Shown after the last chapter.
  ///
  /// In ar, this message translates to:
  /// **'انتهت القصة'**
  String get storyEnd;

  /// Heading of the companions linked to a story.
  ///
  /// In ar, this message translates to:
  /// **'صحابة في هذه القصة'**
  String get storyCompanions;

  /// Tooltip: save this item.
  ///
  /// In ar, this message translates to:
  /// **'حفظ'**
  String get bookmarkAdd;

  /// Tooltip: unsave this item.
  ///
  /// In ar, this message translates to:
  /// **'إزالة من المحفوظات'**
  String get bookmarkRemove;

  /// Snackbar after saving.
  ///
  /// In ar, this message translates to:
  /// **'حُفظ في المحفوظات'**
  String get bookmarkSaved;

  /// Snackbar after unsaving.
  ///
  /// In ar, this message translates to:
  /// **'أُزيل من المحفوظات'**
  String get bookmarkRemoved;

  /// Kicker above continue reading.
  ///
  /// In ar, this message translates to:
  /// **'تابع'**
  String get continueKicker;

  /// Title of the continue-reading list.
  ///
  /// In ar, this message translates to:
  /// **'تابع القراءة'**
  String get continueTitle;

  /// Reading progress; percent is formatted.
  ///
  /// In ar, this message translates to:
  /// **'قُرئ {percent}'**
  String progressRead(String percent);

  /// Kicker above saved items.
  ///
  /// In ar, this message translates to:
  /// **'المحفوظات'**
  String get savedKicker;

  /// Title above saved items.
  ///
  /// In ar, this message translates to:
  /// **'ما حفظته'**
  String get savedTitle;

  /// Saved group.
  ///
  /// In ar, this message translates to:
  /// **'الصحابة'**
  String get savedCompanions;

  /// Saved group.
  ///
  /// In ar, this message translates to:
  /// **'من سِيَر الصحابة'**
  String get savedSections;

  /// Saved group.
  ///
  /// In ar, this message translates to:
  /// **'القصص'**
  String get savedStories;

  /// Saved group.
  ///
  /// In ar, this message translates to:
  /// **'فصول القصص'**
  String get savedChapters;

  /// Empty saved screen title.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد محفوظات بعد'**
  String get savedEmptyTitle;

  /// Empty saved screen message.
  ///
  /// In ar, this message translates to:
  /// **'احفظ ما تحب من سِيَر الصحابة وفصول السيرة النبوية والقصص لتجده هنا.'**
  String get savedEmptyMessage;

  /// Search button tooltip.
  ///
  /// In ar, this message translates to:
  /// **'بحث'**
  String get searchTooltip;

  /// Search field hint.
  ///
  /// In ar, this message translates to:
  /// **'ابحث باسم أو لقب أو عنوان أو عبارة…'**
  String get searchHint;

  /// Shown before typing.
  ///
  /// In ar, this message translates to:
  /// **'ابحث في أسماء الصحابة وألقابهم وكناهم، وفي سِيَرهم والسيرة النبوية والقصص.'**
  String get searchStart;

  /// No search results.
  ///
  /// In ar, this message translates to:
  /// **'لا نتائج لـ «{query}»'**
  String searchNoResults(String query);

  /// Heading of recent queries (kept in memory only).
  ///
  /// In ar, this message translates to:
  /// **'عمليات بحث سابقة'**
  String get searchRecent;

  /// Clears the search field.
  ///
  /// In ar, this message translates to:
  /// **'مسح'**
  String get searchClear;

  /// Search result group.
  ///
  /// In ar, this message translates to:
  /// **'الصحابة'**
  String get searchKindCompanions;

  /// Search result group.
  ///
  /// In ar, this message translates to:
  /// **'القصص'**
  String get searchKindStories;

  /// Search result group.
  ///
  /// In ar, this message translates to:
  /// **'سِيَر الصحابة'**
  String get searchKindSections;

  /// Search result group.
  ///
  /// In ar, this message translates to:
  /// **'فصول القصص'**
  String get searchKindChapters;

  /// Home: kicker over the featured companion, by gender (review F11).
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{صحابية اليوم} other{صحابي اليوم}}'**
  String homeFeaturedKicker(String gender);

  /// Home: button opening the featured companion's biography. Not "السيرة", which means the Prophetic Seerah (review F11).
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{اقرأ سيرتها} other{اقرأ سيرته}}'**
  String homeReadBiography(String gender);

  /// Kicker above stories.
  ///
  /// In ar, this message translates to:
  /// **'حكايات'**
  String get homeStoriesKicker;

  /// Title above stories.
  ///
  /// In ar, this message translates to:
  /// **'قصص مختارة'**
  String get homeStoriesTitle;

  /// Settings group.
  ///
  /// In ar, this message translates to:
  /// **'المظهر'**
  String get settingsAppearance;

  /// Settings switch: light vibrations on taps, choices and quiz answers.
  ///
  /// In ar, this message translates to:
  /// **'الاهتزاز عند اللمس'**
  String get settingsHaptics;

  /// Subtitle under the touch feedback switch.
  ///
  /// In ar, this message translates to:
  /// **'اهتزازات خفيفة عند التنقّل والحفظ وإجابات الاختبار'**
  String get settingsHapticsHint;

  /// Under the touch feedback switch when it is on here but off in the phone's own settings.
  ///
  /// In ar, this message translates to:
  /// **'اهتزاز اللمس مُطفأ في إعدادات هاتفك، فشغّله منها ليعمل هنا'**
  String get settingsHapticsPhoneOff;

  /// Settings group.
  ///
  /// In ar, this message translates to:
  /// **'القراءة'**
  String get settingsReading;

  /// Settings group.
  ///
  /// In ar, this message translates to:
  /// **'المحتوى'**
  String get settingsContent;

  /// Bundled content version.
  ///
  /// In ar, this message translates to:
  /// **'إصدار المحتوى: {version}'**
  String settingsContentVersion(String version);

  /// Content channel.
  ///
  /// In ar, this message translates to:
  /// **'محتوى تجريبي (مسودة)'**
  String get settingsChannelDraft;

  /// Content channel.
  ///
  /// In ar, this message translates to:
  /// **'محتوى منشور'**
  String get settingsChannelPublished;

  /// Settings content channel line in the debug-only preview where all content reads as approved.
  ///
  /// In ar, this message translates to:
  /// **'معاينة للمطوّر: يُعرض المحتوى كأنه معتمد، ولم يُراجَع بعد.'**
  String get settingsChannelPreview;

  /// Opens the about page.
  ///
  /// In ar, this message translates to:
  /// **'عن التطبيق والمنهج'**
  String get settingsAbout;

  /// Opens the sources directory.
  ///
  /// In ar, this message translates to:
  /// **'المصادر المعتمدة'**
  String get settingsSources;

  /// Opens the licence page.
  ///
  /// In ar, this message translates to:
  /// **'التراخيص'**
  String get settingsLicenses;

  /// Settings tile that opens the mail app to send feedback.
  ///
  /// In ar, this message translates to:
  /// **'أرسل ملاحظاتك'**
  String get feedbackTitle;

  /// Subtitle of the feedback tile.
  ///
  /// In ar, this message translates to:
  /// **'خطأ، أو اقتراح، أو تصحيح في المحتوى'**
  String get feedbackHint;

  /// Settings tile that opens the app's store page (Google Play or the App Store) to rate it.
  ///
  /// In ar, this message translates to:
  /// **'قيّم التطبيق'**
  String get rateAppTitle;

  /// Subtitle of the rate-the-app tile.
  ///
  /// In ar, this message translates to:
  /// **'في Google Play؛ تقييمك يعين غيرك على الوصول إليه'**
  String get rateAppHint;

  /// Subtitle of the rate-the-app tile on iOS and macOS.
  ///
  /// In ar, this message translates to:
  /// **'في App Store؛ تقييمك يعين غيرك على الوصول إليه'**
  String get rateAppHintAppStore;

  /// Settings tile, and title of its sheet: an optional gift to the developer.
  ///
  /// In ar, this message translates to:
  /// **'ادعم صُحبة'**
  String get supportTitle;

  /// Subtitle of the support tile.
  ///
  /// In ar, this message translates to:
  /// **'هدية اختيارية تعين على استمراره'**
  String get supportHint;

  /// Support sheet: what a gift is for; it unlocks nothing; children ask their parents first.
  ///
  /// In ar, this message translates to:
  /// **'إن نفعك تطبيق صُحبة، فدعمك يعين على استمراره وتحسينه، وعلى أن يبقى مجانيًا بلا إعلانات. لا يفتح الدعم محتوًى ولا ميزة؛ فكل شيء متاح للجميع. وإن كنت صغيرًا فاستأذن أهلك أولًا.'**
  String get supportIntro;

  /// Support sheet: how it is paid.
  ///
  /// In ar, this message translates to:
  /// **'يُدفع المبلغ مرّة واحدة عن طريق {store}، وليس اشتراكًا. للإيصال أو لاسترداد المبلغ افتح سجلّ مشترياتك في {store}.'**
  String supportPayment(String store);

  /// Support sheet: opens the store's payment sheet.
  ///
  /// In ar, this message translates to:
  /// **'قدّم هدية'**
  String get supportGive;

  /// Support sheet, after a gift is paid.
  ///
  /// In ar, this message translates to:
  /// **'جزاك الله خيرًا! دعمك يعين على أن يبقى التطبيق مجانيًا للجميع.'**
  String get supportThanks;

  /// Support sheet: the store has not confirmed the payment yet.
  ///
  /// In ar, this message translates to:
  /// **'لم يؤكّد المتجر الدفع بعد. لا يلزمك أن تدفع مرّة أخرى، ويمكنك التحقق من حالته لاحقًا.'**
  String get supportPending;

  /// The gift sheet: asks the store again about a payment it has not confirmed.
  ///
  /// In ar, this message translates to:
  /// **'تحقّق من حالة الدفع'**
  String get supportRecheck;

  /// Support sheet: the payment failed.
  ///
  /// In ar, this message translates to:
  /// **'لم يكتمل الدفع. حاول مرّة أخرى.'**
  String get supportFailed;

  /// Accessibility label of the opening screen while the app loads.
  ///
  /// In ar, this message translates to:
  /// **'جارٍ تجهيز صُحبة'**
  String get loadingApp;

  /// Subject line of the feedback email.
  ///
  /// In ar, this message translates to:
  /// **'ملاحظات على تطبيق صُحبة'**
  String get feedbackSubject;

  /// Pre-filled body of the feedback email: short prompts for the user to answer.
  ///
  /// In ar, this message translates to:
  /// **'ما الذي لاحظته؟\n\n\nفي أي شاشة أو نص؟\n\n\nنوع جهازك:\n'**
  String get feedbackBody;

  /// Shown when no mail app opens; the address was copied instead.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد تطبيق بريد. نُسخ العنوان: {email}'**
  String feedbackCopied(String email);

  /// Feedback sheet: how the message is sent (the user's own mail app).
  ///
  /// In ar, this message translates to:
  /// **'تصل رسالتك إلى مطوّر التطبيق عبر تطبيق البريد في جهازك، فتراها قبل إرسالها. لا يرسل التطبيق شيئًا بنفسه.'**
  String get feedbackSheetIntro;

  /// Feedback sheet: label above the kind choices.
  ///
  /// In ar, this message translates to:
  /// **'نوع الملاحظة'**
  String get feedbackKindLabel;

  /// Feedback kind: a mistake in the content.
  ///
  /// In ar, this message translates to:
  /// **'خطأ في المحتوى'**
  String get feedbackKindContent;

  /// Feedback kind: something in the app does not work.
  ///
  /// In ar, this message translates to:
  /// **'مشكلة في التطبيق'**
  String get feedbackKindBug;

  /// Feedback kind: a suggestion.
  ///
  /// In ar, this message translates to:
  /// **'اقتراح'**
  String get feedbackKindIdea;

  /// Feedback kind: thanks and encouragement.
  ///
  /// In ar, this message translates to:
  /// **'شكر وتشجيع'**
  String get feedbackKindThanks;

  /// Feedback sheet: label of the message field.
  ///
  /// In ar, this message translates to:
  /// **'ملاحظتك'**
  String get feedbackMessageLabel;

  /// Feedback sheet: hint inside the message field.
  ///
  /// In ar, this message translates to:
  /// **'ما الذي لاحظته؟ وأين؟'**
  String get feedbackMessageHint;

  /// Feedback sheet: label above the passage being reported.
  ///
  /// In ar, this message translates to:
  /// **'عن هذا النص'**
  String get feedbackAboutPassage;

  /// Feedback sheet: switch to append app details to the message.
  ///
  /// In ar, this message translates to:
  /// **'أرفق معلومات التطبيق'**
  String get feedbackIncludeDetails;

  /// Feedback sheet: the exact details that will be appended.
  ///
  /// In ar, this message translates to:
  /// **'{details}'**
  String feedbackDetailsHint(String details);

  /// Feedback sheet: button that opens the mail app with the message.
  ///
  /// In ar, this message translates to:
  /// **'اكتب الرسالة في البريد'**
  String get feedbackSend;

  /// Feedback sheet: copies the feedback email address.
  ///
  /// In ar, this message translates to:
  /// **'نسخ العنوان'**
  String get feedbackCopyAddress;

  /// Snack bar after copying the feedback address.
  ///
  /// In ar, this message translates to:
  /// **'نُسخ العنوان: {email}'**
  String feedbackAddressCopied(String email);

  /// Shown when no mail app opens; the whole message was copied.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد تطبيق بريد. نُسخت رسالتك، فألصقها في رسالة إلى {email}'**
  String feedbackMessageCopied(String email);

  /// Heading of the details block in the feedback email.
  ///
  /// In ar, this message translates to:
  /// **'معلومات التطبيق'**
  String get feedbackDetailsHeading;

  /// Feedback email detail: app version.
  ///
  /// In ar, this message translates to:
  /// **'الإصدار: {version}'**
  String feedbackDetailVersion(String version);

  /// Feedback email detail: content version.
  ///
  /// In ar, this message translates to:
  /// **'المحتوى: {version}'**
  String feedbackDetailContent(String version);

  /// Feedback email detail: operating system.
  ///
  /// In ar, this message translates to:
  /// **'النظام: {system}'**
  String feedbackDetailSystem(String system);

  /// Feedback email detail: theme and reading size.
  ///
  /// In ar, this message translates to:
  /// **'العرض: {theme}، حجم الخط {size}'**
  String feedbackDetailDisplay(String theme, String size);

  /// Sources sheet: opens the feedback sheet about this passage.
  ///
  /// In ar, this message translates to:
  /// **'أبلغ عن خطأ في هذا النص'**
  String get citationReportAction;

  /// About: introduction.
  ///
  /// In ar, this message translates to:
  /// **'صُحبة تطبيق تعليمي يعرض سيرة النبي ﷺ وسِيَر أصحابه وقصصهم، معزوّةً كلها إلى مصادرها.'**
  String get aboutIntro;

  /// About section.
  ///
  /// In ar, this message translates to:
  /// **'المنهج'**
  String get aboutMethodTitle;

  /// About: methodology.
  ///
  /// In ar, this message translates to:
  /// **'يسير التطبيق على منهج أهل السنة والجماعة في عرض السيرة والتاريخ، ويعزو كل معلومة إلى مصدرها، ويميّز بين الثابت والمروي والمختلف فيه وما لم يثبت. وتركّز هذه النسخة على السيرة والفضائل والمآثر وأهم الأحداث، ولا تتناول تفاصيل الفتنة.'**
  String get aboutMethodBody;

  /// About section.
  ///
  /// In ar, this message translates to:
  /// **'درجات الثبوت'**
  String get aboutReliabilityTitle;

  /// About section.
  ///
  /// In ar, this message translates to:
  /// **'حالة المراجعة'**
  String get aboutReviewTitle;

  /// About: draft status.
  ///
  /// In ar, this message translates to:
  /// **'لم يعتمد المحتوى مختص مؤهل بعد. تشير «مراجعة أولية» إلى فحص تحريري ومقارنة أخبار بمصادرها، ولا تعني التحقق الكامل من كل خبر أو اعتماد أسانيد جميع الروايات. وتشير «مسودة» إلى محتوى لم يخضع لهذه المراجعة بعد. يبقى الاعتماد النهائي لمختص مؤهل.'**
  String get aboutReviewDraft;

  /// About: published status.
  ///
  /// In ar, this message translates to:
  /// **'راجع فريق التحرير المحتوى المنشور قبل نشره: طابق كل خبر بمصدره، وبيّن درجة ثبوته، وتحقّق من نصوص الآيات والأحاديث المنقولة. وهي مراجعة تحريرية، لا اعتماد من عالم مختص، ولا حكم على أسانيد جميع الروايات؛ فإن وجدت خطأ فأخبرنا من «أرسل ملاحظاتك» في الإعدادات.'**
  String get aboutReviewPublished;

  /// About section.
  ///
  /// In ar, this message translates to:
  /// **'الصور'**
  String get aboutImagesTitle;

  /// About: images policy.
  ///
  /// In ar, this message translates to:
  /// **'لا يتضمن التطبيق صورًا أو رسومًا للصحابة أو للنبي ﷺ، وتُستخدم بدلًا منها الزخارف الهندسية والخط العربي. ولا توجد صور فوتوغرافية فيه حاليًا.'**
  String get aboutImagesBody;

  /// About section.
  ///
  /// In ar, this message translates to:
  /// **'الخصوصية'**
  String get aboutPrivacyTitle;

  /// About: privacy policy, in short. Must stay true to what the app does; keep in step with site/privacy.html.
  ///
  /// In ar, this message translates to:
  /// **'لا حساب في التطبيق ولا إعلانات، وكل المحتوى مضمَّن فيه ويعمل دون اتصال.\n\nولا يرسل بيانات عن استخدامك إلا إن وافقت حين يسألك، ويمكنك تغيير اختيارك من الإعدادات. إن وافقت، يرسل إلى خدمة Firebase من Google ما تفتحه وما تتمّه في التطبيق، وتقارير الأعطال، مع نوع جهازك وبلدك أو مدينتك على وجه التقريب ورقم عشوائي لهذه النسخة. ولا يرسل اسمك ولا ما تكتبه، ولا تُستعمل البيانات في الإعلانات.\n\nوعند فتحه يسأل متجر جهازك هل صدر إصدار أحدث: على Android يتولى ذلك تطبيق Google Play، وعلى iPhone يتصل التطبيق بخدمة Apple العامة ليعرف رقم آخر إصدار، ولا يرسل إليها شيئًا من بياناتك في التطبيق.\n\nتُحفظ العناصر المحفوظة ومواضع القراءة والاستماع والإعدادات ونتائج الاختبارات على جهازك فقط. يمكنك مسح المحفوظات ومواضع القراءة من الإعدادات، ويُزال كل شيء بحذف التطبيق. وقد يضمّنها نظام جهازك في نسخه الاحتياطية بحسب إعداداتك.\n\nلا يطلب التطبيق إذن الموقع ولا يقرأ موقعك.\n\nعند مشاركة نص أو تصدير بياناتك يُسلَّم المحتوى إلى نافذة المشاركة في نظام جهازك، وأنت من يختار وجهته. وعند الاستيراد لا يقرأ التطبيق إلا الملف الذي تختاره.\n\nوعند «أرسل ملاحظاتك» يُفتح تطبيق البريد في جهازك برسالة إلى المطوّر، تكتبها وترسلها بنفسك.\n\nوحين تفتح الإعدادات يسأل التطبيق متجر جهازك عن مبالغ «ادعم صُحبة». الدفع، إن اخترته، يكون في نافذة المتجر نفسه، فلا يرى التطبيق بطاقتك ولا حسابك.'**
  String get aboutPrivacyBody;

  /// Source group.
  ///
  /// In ar, this message translates to:
  /// **'القرآن الكريم'**
  String get sourceTypeQuran;

  /// Source group.
  ///
  /// In ar, this message translates to:
  /// **'كتب الحديث'**
  String get sourceTypeHadith;

  /// Source group.
  ///
  /// In ar, this message translates to:
  /// **'كتب التراجم'**
  String get sourceTypeBiographical;

  /// Source group.
  ///
  /// In ar, this message translates to:
  /// **'كتب التاريخ'**
  String get sourceTypeHistory;

  /// Source group.
  ///
  /// In ar, this message translates to:
  /// **'كتب السيرة'**
  String get sourceTypeSira;

  /// Source group.
  ///
  /// In ar, this message translates to:
  /// **'كتب التفسير'**
  String get sourceTypeTafsir;

  /// Source group.
  ///
  /// In ar, this message translates to:
  /// **'مصادر أخرى'**
  String get sourceTypeOther;

  /// Saved screen: the saved items or positions failed to load.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تحميل المحفوظات. لم يُحذف شيء منها؛ حاول مرة أخرى.'**
  String get savedLoadErrorMessage;

  /// Saved item placeholder while its content loads.
  ///
  /// In ar, this message translates to:
  /// **'جارٍ التحميل…'**
  String get savedItemLoading;

  /// Saved item whose content failed to load (it is kept).
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تحميل هذا العنصر'**
  String get savedItemLoadError;

  /// Saved item whose target was removed from the content.
  ///
  /// In ar, this message translates to:
  /// **'لم يعد هذا العنصر متاحًا'**
  String get savedItemUnavailableTitle;

  /// Explains an unavailable saved item.
  ///
  /// In ar, this message translates to:
  /// **'حُذف من المحتوى في تحديث سابق، ويمكنك إزالته من المحفوظات.'**
  String get savedItemUnavailableMessage;

  /// Snackbar when saving or removing a bookmark fails.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر حفظ التغيير. حاول مرة أخرى.'**
  String get bookmarkUpdateFailed;

  /// Snackbar when saving the reading position fails.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر حفظ موضع القراءة.'**
  String get progressSaveFailed;

  /// Reader notice: the saved position belongs to an older version of the text.
  ///
  /// In ar, this message translates to:
  /// **'تغيّر هذا النص منذ قراءتك الأخيرة، فعرضناه من أوله.'**
  String get readerPassageChanged;

  /// Snackbar action: jump to the position saved for the older text.
  ///
  /// In ar, this message translates to:
  /// **'موضعي السابق'**
  String get readerRestorePosition;

  /// Error message when bundled content is in a format this app version cannot read.
  ///
  /// In ar, this message translates to:
  /// **'هذا المحتوى بصيغة أحدث مما يقرؤه هذا الإصدار من التطبيق. حدّث التطبيق لعرضه.'**
  String get errorUnsupportedContent;

  /// Button at the end of a passage: mark it as read.
  ///
  /// In ar, this message translates to:
  /// **'أنهيتُ القراءة'**
  String get readerMarkComplete;

  /// Shown at the end of a passage that is marked as read.
  ///
  /// In ar, this message translates to:
  /// **'أتممتَ قراءة هذا النص.'**
  String get readerCompleted;

  /// Button: forget the progress of a finished passage and start over.
  ///
  /// In ar, this message translates to:
  /// **'اقرأه من جديد'**
  String get readerReadAgain;

  /// Profile: button that opens the first section (review F11).
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{ابدأ قراءة سيرتها} other{ابدأ قراءة سيرته}}'**
  String profileStartReading(String gender);

  /// Profile: resume the biography.
  ///
  /// In ar, this message translates to:
  /// **'تابع القراءة'**
  String get profileContinueReading;

  /// Profile: every section of his biography is finished.
  ///
  /// In ar, this message translates to:
  /// **'أتممتَ قراءة سيرته.'**
  String get profileBiographyFinishedMale;

  /// Profile: every section of her biography is finished.
  ///
  /// In ar, this message translates to:
  /// **'أتممتَ قراءة سيرتها.'**
  String get profileBiographyFinishedFemale;

  /// Profile: open the first section of a finished biography.
  ///
  /// In ar, this message translates to:
  /// **'اقرأها من البداية'**
  String get profileReadFromStart;

  /// Profile of a companion without a written biography. Promises no date.
  ///
  /// In ar, this message translates to:
  /// **'لم تُكتب سيرته المفصّلة بعد؛ يعرض هذا الملف تعريفًا موجزًا ومصادره.'**
  String get profileBiographyNotWrittenMale;

  /// Profile of a companion without a written biography. Promises no date.
  ///
  /// In ar, this message translates to:
  /// **'لم تُكتب سيرتها المفصّلة بعد؛ يعرض هذا الملف تعريفًا موجزًا ومصادره.'**
  String get profileBiographyNotWrittenFemale;

  /// Marker (and its spoken label) for a finished section or chapter.
  ///
  /// In ar, this message translates to:
  /// **'مكتمل'**
  String get passageFinished;

  /// Reader app bar button and sheet title: the biography's sections.
  ///
  /// In ar, this message translates to:
  /// **'فهرس الأقسام'**
  String get readerSectionContents;

  /// Reader app bar button and sheet title: the story's chapters.
  ///
  /// In ar, this message translates to:
  /// **'فهرس الفصول'**
  String get readerChapterContents;

  /// Contents sheet: marks the passage currently open.
  ///
  /// In ar, this message translates to:
  /// **'تقرؤه الآن'**
  String get readerReadingNow;

  /// Number of sections in a biography; n is the formatted number.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =1{قسم واحد} =2{قسمان} few{{n} أقسام} other{{n} قسمًا}}'**
  String profileSectionCount(int count, String n);

  /// Profile: the section to resume and how much of it was read (percent is formatted).
  ///
  /// In ar, this message translates to:
  /// **'{title}، قُرئ {percent}'**
  String profileResumeDetail(String title, String percent);

  /// Search filter chip: every kind of result.
  ///
  /// In ar, this message translates to:
  /// **'الكل'**
  String get searchScopeAll;

  /// Search filter chip: companions only.
  ///
  /// In ar, this message translates to:
  /// **'أسماء الصحابة'**
  String get searchScopeCompanions;

  /// Search filter chip: biography sections only.
  ///
  /// In ar, this message translates to:
  /// **'سِيَر الصحابة'**
  String get searchScopeBiographies;

  /// Search filter chip: stories and their chapters.
  ///
  /// In ar, this message translates to:
  /// **'القصص'**
  String get searchScopeStories;

  /// Search: some files failed to load; results may be missing.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تحميل بعض المحتوى، فقد تكون النتائج ناقصة.'**
  String get searchIncomplete;

  /// Spoken label of the search filter chips.
  ///
  /// In ar, this message translates to:
  /// **'تصفية النتائج'**
  String get searchFilterLabel;

  /// Search: nothing found, but some content failed to load.
  ///
  /// In ar, this message translates to:
  /// **'لا نتائج لـ «{query}» فيما أمكن تحميله من المحتوى.'**
  String searchNoResultsIncomplete(String query);

  /// Search filter chip: results within one companion's biography or one story; tap to remove.
  ///
  /// In ar, this message translates to:
  /// **'في: {name}'**
  String searchWithin(String name);

  /// Snack bar action: put back what was just removed.
  ///
  /// In ar, this message translates to:
  /// **'تراجع'**
  String get undo;

  /// Title of the finished-reading screen, and links to it.
  ///
  /// In ar, this message translates to:
  /// **'سجل القراءة'**
  String get historyTitle;

  /// Reading history with nothing finished.
  ///
  /// In ar, this message translates to:
  /// **'لم تُتمّ قراءة شيء بعد.'**
  String get historyEmpty;

  /// Button: forget the progress of one passage.
  ///
  /// In ar, this message translates to:
  /// **'إعادة تعيين التقدّم'**
  String get historyReset;

  /// Button on an unfinished passage: forget its position.
  ///
  /// In ar, this message translates to:
  /// **'إزالة من «تابع القراءة»'**
  String get continueRemove;

  /// Snack bar after removing a saved item (with undo).
  ///
  /// In ar, this message translates to:
  /// **'أُزيل من المحفوظات.'**
  String get bookmarkRemovedUndo;

  /// Full-screen question after the welcome screens: whether usage data and crash reports may be sent. Its title.
  ///
  /// In ar, this message translates to:
  /// **'ساعد في تحسين «صُحبة»'**
  String get usageDataTitle;

  /// The question: what is sent. Must stay true to lib/core/analytics and site/privacy.html.
  ///
  /// In ar, this message translates to:
  /// **'إن وافقت، يرسل التطبيق إلى خدمة Firebase من Google: الصفحات التي تفتحها، وما تتمّه من قراءة واستماع ورحلات واختبارات، وتقريرًا حين يقع عطل. ويصحب ذلك نوع جهازك وإصدار نظامه وبلدك أو مدينتك على وجه التقريب، ورقم عشوائي لهذه النسخة من التطبيق.'**
  String get usageDataSent;

  /// The question: what is not sent.
  ///
  /// In ar, this message translates to:
  /// **'ولا يرسل اسمك ولا بريدك ولا ما تكتبه في البحث، ولا تُستعمل هذه البيانات في الإعلانات.'**
  String get usageDataNotSent;

  /// The question: refusing costs nothing, and it can be changed.
  ///
  /// In ar, this message translates to:
  /// **'يعمل التطبيق كاملًا وإن لم توافق، ويمكنك تغيير اختيارك من الإعدادات متى شئت.'**
  String get usageDataChoice;

  /// The question: button that agrees.
  ///
  /// In ar, this message translates to:
  /// **'أوافق'**
  String get usageDataAgree;

  /// The question: button that refuses.
  ///
  /// In ar, this message translates to:
  /// **'لا أوافق'**
  String get usageDataRefuse;

  /// After agreeing to send usage data: a neutral age question. Must not say which ages count.
  ///
  /// In ar, this message translates to:
  /// **'في أي سنة وُلدت؟'**
  String get usageDataYearTitle;

  /// The age question: why it is asked.
  ///
  /// In ar, this message translates to:
  /// **'نحتاج إليها قبل إرسال أي بيانات. لا يحفظها التطبيق ولا يرسلها.'**
  String get usageDataYearWhy;

  /// The age question: the field, a Gregorian year.
  ///
  /// In ar, this message translates to:
  /// **'سنة الميلاد (الميلادية)'**
  String get usageDataYearLabel;

  /// The age question: returns to the question before it.
  ///
  /// In ar, this message translates to:
  /// **'رجوع'**
  String get usageDataBack;

  /// The age question: submits the year.
  ///
  /// In ar, this message translates to:
  /// **'متابعة'**
  String get usageDataContinue;

  /// Settings switch: changes the answer to the question.
  ///
  /// In ar, this message translates to:
  /// **'بيانات الاستخدام وتقارير الأعطال'**
  String get usageDataSetting;

  /// Settings switch: explanation.
  ///
  /// In ar, this message translates to:
  /// **'تُرسل إلى Firebase من Google لتحسين التطبيق، دون اسمك ولا ما تكتبه'**
  String get usageDataSettingHint;

  /// Settings group: the reader's own data.
  ///
  /// In ar, this message translates to:
  /// **'بيانات القراءة على هذا الجهاز'**
  String get settingsYourData;

  /// Settings: delete every reading position and finished mark.
  ///
  /// In ar, this message translates to:
  /// **'مسح سجل القراءة'**
  String get settingsClearHistory;

  /// Settings: delete every saved item.
  ///
  /// In ar, this message translates to:
  /// **'مسح المحفوظات'**
  String get settingsClearSaved;

  /// Settings: delete review history and journey progress.
  ///
  /// In ar, this message translates to:
  /// **'مسح سجل المراجعة والرحلات'**
  String get settingsClearLearning;

  /// Subtitle: how much review and journey data there is.
  ///
  /// In ar, this message translates to:
  /// **'أسئلة المراجعة: {reviews}، الرحلات: {journeys}'**
  String settingsLearningCounts(String reviews, String journeys);

  /// Confirmation dialog title.
  ///
  /// In ar, this message translates to:
  /// **'مسح سجل المراجعة والرحلات؟'**
  String get clearLearningTitle;

  /// Confirmation dialog message.
  ///
  /// In ar, this message translates to:
  /// **'ستُحذف إجاباتك ومواعيد مراجعتها وتقدّمك في الرحلات من هذا الجهاز، ولا يمكن التراجع عن ذلك. لن تتأثر المحفوظات ولا سجل القراءة ولا الإعدادات.'**
  String get clearLearningMessage;

  /// Snack bar after clearing review and journey data.
  ///
  /// In ar, this message translates to:
  /// **'مُسح سجل المراجعة والرحلات.'**
  String get learningCleared;

  /// Subtitle when there is no data of that kind.
  ///
  /// In ar, this message translates to:
  /// **'لا شيء لمسحه'**
  String get settingsNothingToClear;

  /// Confirmation dialog title.
  ///
  /// In ar, this message translates to:
  /// **'مسح سجل القراءة؟'**
  String get clearHistoryTitle;

  /// Confirmation dialog title.
  ///
  /// In ar, this message translates to:
  /// **'مسح المحفوظات؟'**
  String get clearSavedTitle;

  /// Confirmation dialog: the destructive button.
  ///
  /// In ar, this message translates to:
  /// **'مسح'**
  String get clearConfirm;

  /// Dialog: cancel.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء'**
  String get cancel;

  /// Snack bar after clearing the history.
  ///
  /// In ar, this message translates to:
  /// **'مُسح سجل القراءة.'**
  String get historyCleared;

  /// Snack bar after clearing saved items.
  ///
  /// In ar, this message translates to:
  /// **'مُسحت المحفوظات.'**
  String get savedCleared;

  /// Snack bar after resetting one passage (with undo).
  ///
  /// In ar, this message translates to:
  /// **'أُعيد تعيين تقدّمك في «{title}».'**
  String historyResetDone(String title);

  /// When a passage was finished; date is formatted.
  ///
  /// In ar, this message translates to:
  /// **'أُتمّت في {date}'**
  String historyFinishedOn(String date);

  /// Number of passages with saved progress; n is formatted.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =1{نص واحد} =2{نصّان} few{{n} نصوص} other{{n} نصًّا}}'**
  String countTexts(int count, String n);

  /// Number of saved items; n is formatted.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =1{عنصر واحد} =2{عنصران} few{{n} عناصر} other{{n} عنصرًا}}'**
  String countItems(int count, String n);

  /// Confirmation dialog body; what is the formatted count.
  ///
  /// In ar, this message translates to:
  /// **'سيُحذف موضع القراءة وعلامة الإتمام لـ{what} من هذا الجهاز، ولا يمكن التراجع عن ذلك. لن تتأثر المحفوظات ولا الإعدادات.'**
  String clearHistoryMessage(String what);

  /// Confirmation dialog body; what is the formatted count.
  ///
  /// In ar, this message translates to:
  /// **'سيُحذف {what} من المحفوظات على هذا الجهاز، ولا يمكن التراجع عن ذلك. لن يتأثر سجل القراءة ولا الإعدادات.'**
  String clearSavedMessage(String what);

  /// Navigation: the Prophetic Seerah section.
  ///
  /// In ar, this message translates to:
  /// **'السيرة'**
  String get tabSeerah;

  /// Navigation: events, places, visuals and stories.
  ///
  /// In ar, this message translates to:
  /// **'استكشف'**
  String get tabExplore;

  /// Marker for year 1 AH on a proportional time axis.
  ///
  /// In ar, this message translates to:
  /// **'الهجرة'**
  String get timelineHijrahMark;

  /// Heading for timeline records whose date is not known; they are not placed on the axis.
  ///
  /// In ar, this message translates to:
  /// **'بلا تاريخ محدد'**
  String get timelineUndated;

  /// Screen-reader label of a schematic map; count is the formatted number.
  ///
  /// In ar, this message translates to:
  /// **'خريطة تخطيطية لـ{count} مواضع، وتليها قائمة بها'**
  String mapSemantics(String count);

  /// Map zoom-in button tooltip.
  ///
  /// In ar, this message translates to:
  /// **'تكبير الخريطة'**
  String get mapZoomIn;

  /// Map zoom-out button tooltip.
  ///
  /// In ar, this message translates to:
  /// **'تصغير الخريطة'**
  String get mapZoomOut;

  /// Small map badge, after a north arrow icon: north is up (maps are never mirrored).
  ///
  /// In ar, this message translates to:
  /// **'الشمال'**
  String get mapNorth;

  /// Map legend: the site is identified today.
  ///
  /// In ar, this message translates to:
  /// **'موضع معروف'**
  String get mapLegendIdentified;

  /// Map legend: only the area is known.
  ///
  /// In ar, this message translates to:
  /// **'موضع تقريبي'**
  String get mapLegendApproximate;

  /// Map legend: scholars differ on where it was.
  ///
  /// In ar, this message translates to:
  /// **'موضع مختلف فيه'**
  String get mapLegendUncertain;

  /// Map legend for dashed route legs.
  ///
  /// In ar, this message translates to:
  /// **'صلة بين محطتين، لا الطريق الفعلي'**
  String get mapApproximatePath;

  /// Note under every map.
  ///
  /// In ar, this message translates to:
  /// **'خريطة تخطيطية للتوضيح، وليست رسمًا مساحيًّا دقيقًا.'**
  String get mapSchematicNote;

  /// Under the schematic map, when places too close to tell apart were drawn further apart.
  ///
  /// In ar, this message translates to:
  /// **'ورُسمت المواضع المتقاربة متباعدةً قليلًا لتظهر، مع حفظ جهاتها.'**
  String get mapSpreadNote;

  /// Relation type: companionship (e.g. the Prophet ﷺ and Abu Bakr).
  ///
  /// In ar, this message translates to:
  /// **'صاحبه'**
  String get relationCompanion;

  /// Number of a step in a sequence explainer; n is the formatted number.
  ///
  /// In ar, this message translates to:
  /// **'الخطوة {n}'**
  String sequenceStep(String n);

  /// Shown on a sequence step whose order the sources do not settle.
  ///
  /// In ar, this message translates to:
  /// **'موضعها من الترتيب غير قطعي'**
  String get sequenceOrderUncertain;

  /// Label on a drawn landscape, so it is not taken for a photo of the place.
  ///
  /// In ar, this message translates to:
  /// **'رسم توضيحي'**
  String get sceneIllustration;

  /// Infographic type.
  ///
  /// In ar, this message translates to:
  /// **'خط زمني'**
  String get visualTypeTimeline;

  /// Infographic type.
  ///
  /// In ar, this message translates to:
  /// **'خريطة'**
  String get visualTypeMap;

  /// Infographic type.
  ///
  /// In ar, this message translates to:
  /// **'صلات'**
  String get visualTypeRelationships;

  /// Infographic type.
  ///
  /// In ar, this message translates to:
  /// **'تسلسل الأحداث'**
  String get visualTypeSequence;

  /// Infographic type.
  ///
  /// In ar, this message translates to:
  /// **'مراحل زمنية'**
  String get visualTypePeriods;

  /// Infographic type.
  ///
  /// In ar, this message translates to:
  /// **'بطاقة مكان'**
  String get visualTypePlacePanel;

  /// Shown where a passage refers to a visual that is not bundled.
  ///
  /// In ar, this message translates to:
  /// **'هذا الرسم غير متاح في هذا الإصدار.'**
  String get visualNotFound;

  /// Toggle: show the infographic as a chart.
  ///
  /// In ar, this message translates to:
  /// **'الرسم'**
  String get visualShowChart;

  /// Toggle: show the infographic as an equivalent text list.
  ///
  /// In ar, this message translates to:
  /// **'قائمة'**
  String get visualShowList;

  /// Heading for an infographic's uncertainty notes.
  ///
  /// In ar, this message translates to:
  /// **'ملاحظات على الدقة'**
  String get visualNotes;

  /// Label before the citation marker of an infographic.
  ///
  /// In ar, this message translates to:
  /// **'مصادر الرسم'**
  String get visualSources;

  /// Opens an inline infographic on its own page.
  ///
  /// In ar, this message translates to:
  /// **'عرض كامل'**
  String get visualOpen;

  /// Heading of a journey's legs in the map list view.
  ///
  /// In ar, this message translates to:
  /// **'محطات الطريق'**
  String get mapRouteTitle;

  /// One leg of a journey.
  ///
  /// In ar, this message translates to:
  /// **'من {from} إلى {to}'**
  String mapRouteLeg(String from, String to);

  /// Relation in list form: the relation label, then the other person; e.g. "من الأبناء، أبو بكر الصديق".
  ///
  /// In ar, this message translates to:
  /// **'{relation}، {person}'**
  String visualRelationOf(String relation, String person);

  /// Name of the Seerah section (app bar).
  ///
  /// In ar, this message translates to:
  /// **'السيرة النبوية'**
  String get seerahSectionName;

  /// Shown when the build has no Seerah section.
  ///
  /// In ar, this message translates to:
  /// **'السيرة النبوية غير متاحة في هذا الإصدار.'**
  String get seerahUnavailable;

  /// Kicker above the Seerah chapter list.
  ///
  /// In ar, this message translates to:
  /// **'الرحلة'**
  String get seerahJourneyKicker;

  /// Title of the Seerah chapter journey.
  ///
  /// In ar, this message translates to:
  /// **'فصول السيرة بالترتيب'**
  String get seerahJourneyTitle;

  /// Note under the journey title; n is the formatted chapter count.
  ///
  /// In ar, this message translates to:
  /// **'{n} فصلًا من المولد إلى الوفاة، مقسّمة على مراحل الزمن.'**
  String seerahJourneyNote(String n);

  /// Button opening the Seerah timeline.
  ///
  /// In ar, this message translates to:
  /// **'السيرة على خط الزمن'**
  String get seerahOpenTimeline;

  /// Button in the Seerah hub opening the Seerah map full screen.
  ///
  /// In ar, this message translates to:
  /// **'أماكن السيرة على الخريطة'**
  String get seerahOpenMap;

  /// Kicker above the thematic essays.
  ///
  /// In ar, this message translates to:
  /// **'موضوعات'**
  String get seerahTopicsKicker;

  /// Title of the thematic essays list.
  ///
  /// In ar, this message translates to:
  /// **'من شمائله وهديه ﷺ'**
  String get seerahTopicsTitle;

  /// Kicker above the featured events.
  ///
  /// In ar, this message translates to:
  /// **'الأرشيف'**
  String get seerahEventsKicker;

  /// Title of the featured events on the Seerah hub.
  ///
  /// In ar, this message translates to:
  /// **'أحداث فارقة'**
  String get seerahEventsTitle;

  /// Kicker above the featured places.
  ///
  /// In ar, this message translates to:
  /// **'الأطلس'**
  String get seerahPlacesKicker;

  /// Title of the featured places.
  ///
  /// In ar, this message translates to:
  /// **'أماكن السيرة'**
  String get seerahPlacesTitle;

  /// Kicker above related companions.
  ///
  /// In ar, this message translates to:
  /// **'الصحبة'**
  String get seerahCompanionsKicker;

  /// Title of the related companions on the Seerah hub.
  ///
  /// In ar, this message translates to:
  /// **'صحابة في هذه السيرة'**
  String get seerahCompanionsTitle;

  /// Kicker above the methodology note.
  ///
  /// In ar, this message translates to:
  /// **'المنهج'**
  String get seerahMethodKicker;

  /// Title of the methodology note.
  ///
  /// In ar, this message translates to:
  /// **'كيف كُتبت هذه السيرة'**
  String get seerahMethodTitle;

  /// Link to the sources directory.
  ///
  /// In ar, this message translates to:
  /// **'كل المصادر'**
  String get seerahAllSources;

  /// Button resuming the Seerah at a chapter; title is the chapter title.
  ///
  /// In ar, this message translates to:
  /// **'تابع: {title}'**
  String seerahContinue(String title);

  /// Button starting the Seerah at chapter one.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ السيرة'**
  String get seerahStart;

  /// Button on Home opening the Seerah section.
  ///
  /// In ar, this message translates to:
  /// **'افتح السيرة النبوية'**
  String get seerahOpenSection;

  /// Seerah progress beside the ring: chapters finished out of all chapters. count is the total.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =1{قرأتَ {read} من فصل واحد} =2{قرأتَ {read} من فصلين} few{قرأتَ {read} من {n} فصول} other{قرأتَ {read} من {n} فصلًا}}'**
  String seerahProgressRead(int count, String read, String n);

  /// Seerah progress before any chapter is finished (Q4).
  ///
  /// In ar, this message translates to:
  /// **'لم تبدأ بعد'**
  String get seerahProgressNone;

  /// Seerah progress once every chapter is finished.
  ///
  /// In ar, this message translates to:
  /// **'أتممتَ السيرة'**
  String get seerahProgressDone;

  /// Button once the Seerah is finished: opens chapter one; nothing is reset.
  ///
  /// In ar, this message translates to:
  /// **'اقرأها من جديد'**
  String get seerahReadAgain;

  /// Small hint under the Seerah opening that more follows below.
  ///
  /// In ar, this message translates to:
  /// **'اثنا عشر فصلًا'**
  String get seerahScrollHint;

  /// Chapter number and time label in lists.
  ///
  /// In ar, this message translates to:
  /// **'الفصل {number}، {date}'**
  String seerahChapterLabel(String number, String date);

  /// Number of visuals in a chapter; n is the formatted number.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =1{رسم توضيحي} =2{رسمان} few{{n} رسوم} other{{n} رسمًا}}'**
  String seerahVisualCount(int count, String n);

  /// Note on passages the editor marked as samples.
  ///
  /// In ar, this message translates to:
  /// **'هذا نص تجريبي مختصر، ولم يُكتب بالتفصيل المقصود بعد.'**
  String get coverageSample;

  /// Note on skeleton items.
  ///
  /// In ar, this message translates to:
  /// **'لم يُكتب هذا النص بعد.'**
  String get coverageSkeleton;

  /// Short label on sample passages in lists.
  ///
  /// In ar, this message translates to:
  /// **'نص تجريبي'**
  String get coverageSampleShort;

  /// Kicker of the ink feature band.
  ///
  /// In ar, this message translates to:
  /// **'حدث فارق'**
  String get seerahFeatureKicker;

  /// Button opening the featured chapter.
  ///
  /// In ar, this message translates to:
  /// **'اقرأ الفصل'**
  String get seerahFeatureRead;

  /// Seerah chapter not found.
  ///
  /// In ar, this message translates to:
  /// **'هذا الفصل غير موجود.'**
  String get seerahChapterNotFound;

  /// Seerah topic not found.
  ///
  /// In ar, this message translates to:
  /// **'هذا الموضوع غير موجود.'**
  String get seerahTopicNotFound;

  /// Kicker in the chapter reader.
  ///
  /// In ar, this message translates to:
  /// **'الفصل {number} من {total}، {date}'**
  String seerahChapterOf(String number, String total, String date);

  /// Kicker in the topic reader.
  ///
  /// In ar, this message translates to:
  /// **'موضوع {number} من {total}'**
  String seerahTopicOf(String number, String total);

  /// Contents sheet title in the Seerah chapter reader.
  ///
  /// In ar, this message translates to:
  /// **'فصول السيرة'**
  String get seerahContents;

  /// Reader navigation.
  ///
  /// In ar, this message translates to:
  /// **'الفصل السابق'**
  String get seerahPreviousChapter;

  /// Reader navigation.
  ///
  /// In ar, this message translates to:
  /// **'الفصل التالي'**
  String get seerahNextChapter;

  /// Reader navigation.
  ///
  /// In ar, this message translates to:
  /// **'الموضوع السابق'**
  String get seerahPreviousTopic;

  /// Reader navigation.
  ///
  /// In ar, this message translates to:
  /// **'الموضوع التالي'**
  String get seerahNextTopic;

  /// Title of the Seerah timeline page.
  ///
  /// In ar, this message translates to:
  /// **'السيرة على خط الزمن'**
  String get seerahTimelineTitle;

  /// Related events heading.
  ///
  /// In ar, this message translates to:
  /// **'أحداث في هذا الفصل'**
  String get relatedEvents;

  /// Related places heading.
  ///
  /// In ar, this message translates to:
  /// **'أماكن'**
  String get relatedPlaces;

  /// Related companions heading.
  ///
  /// In ar, this message translates to:
  /// **'صحابة ذوو صلة'**
  String get relatedCompanions;

  /// Related Seerah chapters heading.
  ///
  /// In ar, this message translates to:
  /// **'من فصول السيرة'**
  String get relatedChapters;

  /// Event type.
  ///
  /// In ar, this message translates to:
  /// **'هجرة'**
  String get eventTypeHijrah;

  /// Event type.
  ///
  /// In ar, this message translates to:
  /// **'غزوة'**
  String get eventTypeBattle;

  /// Event type.
  ///
  /// In ar, this message translates to:
  /// **'صلح'**
  String get eventTypeTreaty;

  /// Event type.
  ///
  /// In ar, this message translates to:
  /// **'بيعة'**
  String get eventTypePledge;

  /// Event type.
  ///
  /// In ar, this message translates to:
  /// **'ولاية'**
  String get eventTypeAppointment;

  /// Event type.
  ///
  /// In ar, this message translates to:
  /// **'وفاة'**
  String get eventTypeDeath;

  /// Event type.
  ///
  /// In ar, this message translates to:
  /// **'وحي'**
  String get eventTypeRevelation;

  /// Event type (e.g. to Abyssinia).
  ///
  /// In ar, this message translates to:
  /// **'هجرة جماعية'**
  String get eventTypeMigration;

  /// Event type (mosque, brotherhood, delegations).
  ///
  /// In ar, this message translates to:
  /// **'بناء المجتمع'**
  String get eventTypeCommunity;

  /// Event type.
  ///
  /// In ar, this message translates to:
  /// **'حدث'**
  String get eventTypeOther;

  /// App bar of the event page.
  ///
  /// In ar, this message translates to:
  /// **'حدث من السيرة'**
  String get eventPageTitle;

  /// Event not found.
  ///
  /// In ar, this message translates to:
  /// **'هذا الحدث غير موجود.'**
  String get eventNotFound;

  /// Heading: what led to the event.
  ///
  /// In ar, this message translates to:
  /// **'ما قبله'**
  String get eventContext;

  /// Heading: what came of the event.
  ///
  /// In ar, this message translates to:
  /// **'ما بعده'**
  String get eventOutcome;

  /// Heading: participants of an event.
  ///
  /// In ar, this message translates to:
  /// **'ممن شهده'**
  String get eventParticipants;

  /// Heading: Seerah chapters that tell the event.
  ///
  /// In ar, this message translates to:
  /// **'في السيرة النبوية'**
  String get eventInSeerah;

  /// App bar of the place page.
  ///
  /// In ar, this message translates to:
  /// **'مكان من السيرة'**
  String get placePageTitle;

  /// Place not found.
  ///
  /// In ar, this message translates to:
  /// **'هذا المكان غير موجود.'**
  String get placeNotFound;

  /// Modern name of a place.
  ///
  /// In ar, this message translates to:
  /// **'اليوم: {name}'**
  String placeToday(String name);

  /// Heading of the place map.
  ///
  /// In ar, this message translates to:
  /// **'على الخريطة'**
  String get placeOnMap;

  /// Heading of events at a place.
  ///
  /// In ar, this message translates to:
  /// **'أحداث في هذا المكان'**
  String get placeEvents;

  /// Heading of visuals of a place.
  ///
  /// In ar, this message translates to:
  /// **'رسوم تعرض هذا المكان'**
  String get placeVisuals;

  /// App bar of a visual page.
  ///
  /// In ar, this message translates to:
  /// **'رسم توضيحي'**
  String get visualPageTitle;

  /// Explore filter.
  ///
  /// In ar, this message translates to:
  /// **'الكل'**
  String get exploreAll;

  /// Explore filter.
  ///
  /// In ar, this message translates to:
  /// **'الأحداث'**
  String get exploreEvents;

  /// Explore filter.
  ///
  /// In ar, this message translates to:
  /// **'الأماكن'**
  String get explorePlaces;

  /// Explore filter.
  ///
  /// In ar, this message translates to:
  /// **'الرسوم'**
  String get exploreVisuals;

  /// Explore filter.
  ///
  /// In ar, this message translates to:
  /// **'القصص'**
  String get exploreStories;

  /// Intro line on Explore.
  ///
  /// In ar, this message translates to:
  /// **'أرشيف الأحداث، وأماكن السيرة، والرسوم التوضيحية، والقصص: ادخل من أيها شئت.'**
  String get exploreIntro;

  /// Explore section kicker.
  ///
  /// In ar, this message translates to:
  /// **'الأرشيف'**
  String get exploreEventsKicker;

  /// Explore section title.
  ///
  /// In ar, this message translates to:
  /// **'سجل الأحداث'**
  String get exploreEventsTitle;

  /// Note under the event archive.
  ///
  /// In ar, this message translates to:
  /// **'مرتبة بتواريخها كما سجّلتها المصادر، بدقتها.'**
  String get exploreEventsNote;

  /// Event archive group.
  ///
  /// In ar, this message translates to:
  /// **'قبل الهجرة'**
  String get exploreBeforeHijrah;

  /// Event archive group.
  ///
  /// In ar, this message translates to:
  /// **'بعد الهجرة'**
  String get exploreAfterHijrah;

  /// Explore section kicker.
  ///
  /// In ar, this message translates to:
  /// **'رسوم توضيحية'**
  String get exploreVisualsKicker;

  /// Explore section title.
  ///
  /// In ar, this message translates to:
  /// **'خرائط وخطوط زمنية وصلات'**
  String get exploreVisualsTitle;

  /// Explore section kicker.
  ///
  /// In ar, this message translates to:
  /// **'الأطلس'**
  String get explorePlacesKicker;

  /// Explore section title.
  ///
  /// In ar, this message translates to:
  /// **'أماكن السيرة'**
  String get explorePlacesTitle;

  /// Explore section kicker.
  ///
  /// In ar, this message translates to:
  /// **'حكايات'**
  String get exploreStoriesKicker;

  /// Explore section title.
  ///
  /// In ar, this message translates to:
  /// **'قصص من السيرة'**
  String get exploreStoriesTitle;

  /// Saved group: Seerah chapters.
  ///
  /// In ar, this message translates to:
  /// **'من فصول السيرة'**
  String get savedSeerahChapters;

  /// Saved group: Seerah themes.
  ///
  /// In ar, this message translates to:
  /// **'من موضوعات السيرة'**
  String get savedSeerahTopics;

  /// Home: title over the featured companion, by gender (review F11).
  ///
  /// In ar, this message translates to:
  /// **'{gender, select, female{تعرّف على صحابية} other{تعرّف على صحابي}}'**
  String homeDiscoverTitle(String gender);

  /// Search result group.
  ///
  /// In ar, this message translates to:
  /// **'فصول السيرة النبوية'**
  String get searchKindSeerahChapters;

  /// Search result group.
  ///
  /// In ar, this message translates to:
  /// **'موضوعات السيرة'**
  String get searchKindSeerahTopics;

  /// Search result group.
  ///
  /// In ar, this message translates to:
  /// **'أحداث'**
  String get searchKindEvents;

  /// Search result group.
  ///
  /// In ar, this message translates to:
  /// **'أماكن'**
  String get searchKindPlaces;

  /// Search scope filter.
  ///
  /// In ar, this message translates to:
  /// **'السيرة النبوية'**
  String get searchScopeSeerah;

  /// Search scope filter.
  ///
  /// In ar, this message translates to:
  /// **'الأحداث والأماكن'**
  String get searchScopeArchive;

  /// Profile section kicker: where the companion appears beyond their biography.
  ///
  /// In ar, this message translates to:
  /// **'في السيرة'**
  String get profileConnectionsKicker;

  /// Profile section title for Seerah chapters, events and visuals involving the companion (gender-neutral).
  ///
  /// In ar, this message translates to:
  /// **'في فصول السيرة وأحداثها'**
  String get profileConnectionsTitle;

  /// Profile: shared events the companion took part in (gender-neutral).
  ///
  /// In ar, this message translates to:
  /// **'من الأحداث المشتركة'**
  String get profileEvents;

  /// Profile: visuals that show the companion.
  ///
  /// In ar, this message translates to:
  /// **'رسوم توضيحية'**
  String get profileVisuals;

  /// Small source line under a quoted Qur'an passage.
  ///
  /// In ar, this message translates to:
  /// **'الرسم العثماني من مشروع تنزيل'**
  String get quranTextSource;

  /// Heading of the Qur'an text credit on the sources page.
  ///
  /// In ar, this message translates to:
  /// **'نص القرآن الكريم'**
  String get sourcesQuranTextTitle;

  /// Credit for the bundled Qur'an text; url is tanzil.net.
  ///
  /// In ar, this message translates to:
  /// **'تُعرض الآيات بالرسم العثماني من مشروع تنزيل ({url})، كما هي دون أي تغيير، برخصة المشاع الإبداعي: نسب المصنَّف ٣٫٠. يحفظ التطبيق الآيات المقتبسة فقط، ويعرضها دون اتصال بالإنترنت.'**
  String sourcesQuranTextBody(String url);

  /// Expands the Tanzil copyright notice.
  ///
  /// In ar, this message translates to:
  /// **'نص الترخيص'**
  String get sourcesQuranNotice;

  /// Title of the relationship explorer.
  ///
  /// In ar, this message translates to:
  /// **'الصلات والأنساب'**
  String get relationsTitle;

  /// Intro of the relationship explorer.
  ///
  /// In ar, this message translates to:
  /// **'من يتصل بمن من أهل السيرة: النسب والمصاهرة والصحبة والمؤاخاة، ومع كل صلة مصدرها. تظهر كل صلة عند الطرفين.'**
  String get relationsIntro;

  /// Explorer title when showing one person.
  ///
  /// In ar, this message translates to:
  /// **'صلات {name}'**
  String relationsFilteredTitle(String name);

  /// Clears the person filter in the relationship explorer.
  ///
  /// In ar, this message translates to:
  /// **'عرض صلات الجميع'**
  String get relationsShowEveryone;

  /// Shown when some companion files failed to load.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تحميل بعض الملفات، فقد تكون هذه القائمة ناقصة.'**
  String get relationsIncomplete;

  /// Empty state of the relationship explorer.
  ///
  /// In ar, this message translates to:
  /// **'لا صلات مسجّلة هنا بعد.'**
  String get relationsEmpty;

  /// Relation group.
  ///
  /// In ar, this message translates to:
  /// **'النسب والقرابة'**
  String get relationCategoryKinship;

  /// Relation group.
  ///
  /// In ar, this message translates to:
  /// **'الزواج'**
  String get relationCategoryMarriage;

  /// Relation group.
  ///
  /// In ar, this message translates to:
  /// **'الصحبة والمؤاخاة'**
  String get relationCategoryCompanionship;

  /// Relation group.
  ///
  /// In ar, this message translates to:
  /// **'العلم والرواية'**
  String get relationCategoryLearning;

  /// Semantic hint for a person heading that opens a profile.
  ///
  /// In ar, this message translates to:
  /// **'فتح صفحة {name}'**
  String relationsOpenProfile(String name);

  /// Explore: kicker above the relations entry.
  ///
  /// In ar, this message translates to:
  /// **'صلات'**
  String get exploreRelationsKicker;

  /// Explore: title of the relations entry.
  ///
  /// In ar, this message translates to:
  /// **'الأنساب والمصاهرات والصحبة'**
  String get exploreRelationsTitle;

  /// Explore: body of the relations entry.
  ///
  /// In ar, this message translates to:
  /// **'تصفّح صلات أهل السيرة بعضهم ببعض، مجمّعة بحسب نوعها، ومع كل صلة مصدرها.'**
  String get exploreRelationsBody;

  /// Profile: link to the relationship explorer filtered to this companion.
  ///
  /// In ar, this message translates to:
  /// **'كل صلاته في مستكشف الصلات'**
  String get profileAllRelations;

  /// Citation sheet: shares the passage as text with its sources.
  ///
  /// In ar, this message translates to:
  /// **'مشاركة المقطع مع مصادره'**
  String get citationShareAction;

  /// Shared text: heading of the source list.
  ///
  /// In ar, this message translates to:
  /// **'المصادر:'**
  String get shareSourcesHeading;

  /// Shared text: the claim's reliability.
  ///
  /// In ar, this message translates to:
  /// **'درجة الخبر: {label}'**
  String shareReliability(String label);

  /// Shared text: draft warning; always included for unreviewed content.
  ///
  /// In ar, this message translates to:
  /// **'المحتوى قيد المراجعة ولم يكتمل اعتماده العلمي.'**
  String get shareDraftNotice;

  /// Shared text: last line.
  ///
  /// In ar, this message translates to:
  /// **'من تطبيق {appName}'**
  String shareFromApp(String appName);

  /// Settings: export saved items and positions to a file.
  ///
  /// In ar, this message translates to:
  /// **'تصدير بيانات القراءة'**
  String get settingsExport;

  /// Settings: export subtitle.
  ///
  /// In ar, this message translates to:
  /// **'ملف بالمحفوظات ومواضع القراءة وتقدّم الرحلات وسجل المراجعة، تحفظه أو تنقله إلى جهاز آخر.'**
  String get settingsExportSubtitle;

  /// Settings: import a reading-data file.
  ///
  /// In ar, this message translates to:
  /// **'استيراد بيانات القراءة'**
  String get settingsImport;

  /// Settings: import subtitle.
  ///
  /// In ar, this message translates to:
  /// **'يضيف ما في الملف إلى ما على هذا الجهاز، ويخبرك أولًا إن كان سيستبدل تقدّم رحلة.'**
  String get settingsImportSubtitle;

  /// Share subject of the export file.
  ///
  /// In ar, this message translates to:
  /// **'بيانات القراءة من {appName}'**
  String exportSubject(String appName);

  /// Review histories included in the import
  ///
  /// In ar, this message translates to:
  /// **'سجلات مراجعة ستُضاف أو تُحدَّث: {count}.'**
  String importReviewCount(String count);

  /// Import confirmation title.
  ///
  /// In ar, this message translates to:
  /// **'استيراد بيانات القراءة'**
  String get importConfirmTitle;

  /// Import confirmation: what will change.
  ///
  /// In ar, this message translates to:
  /// **'سيُضاف من المحفوظات: {items}، ومن مواضع القراءة: {texts}.'**
  String importConfirmMessage(String items, String texts);

  /// Import confirmation, when no journey attempt is replaced.
  ///
  /// In ar, this message translates to:
  /// **'ويبقى ما سواه على هذا الجهاز كما هو، ولا يُحذف شيء.'**
  String get importKeepsAll;

  /// Import confirmation, after the journeys whose progress is replaced.
  ///
  /// In ar, this message translates to:
  /// **'ويبقى ما سوى ذلك على هذا الجهاز كما هو.'**
  String get importKeepsRest;

  /// Import warning: the file holds a later start of these journeys; the list follows.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =1{بدأت هذه الرحلة من جديد على جهاز آخر. سيحلّ التقدّم الموجود في الملف محلّ تقدّمك الحالي فيها:} =2{بدأت هاتين الرحلتين من جديد على جهاز آخر. سيحلّ التقدّم الموجود في الملف محلّ تقدّمك الحالي فيهما:} other{بدأت هذه الرحلات من جديد على جهاز آخر. سيحلّ التقدّم الموجود في الملف محلّ تقدّمك الحالي فيها:}}'**
  String importReplacesJourneys(int count);

  /// Import warning: one journey and how many of its steps on this device are replaced; n is the formatted count.
  ///
  /// In ar, this message translates to:
  /// **'{journey}: {count, plural, =1{ستفقد خطوة واحدة} =2{ستفقد خطوتين} few{ستفقد {n} خطوات} other{ستفقد {n} خطوة}}'**
  String importReplacedSteps(String journey, int count, String n);

  /// Import warning: a journey this build of the app does not have.
  ///
  /// In ar, this message translates to:
  /// **'رحلة ليست في هذا الإصدار'**
  String get importUnknownJourney;

  /// Import warning: the question after what is replaced.
  ///
  /// In ar, this message translates to:
  /// **'هل تريد المتابعة؟'**
  String get importReplaceQuestion;

  /// Import confirmation button when journey progress is replaced.
  ///
  /// In ar, this message translates to:
  /// **'استبدال ومتابعة'**
  String get importReplace;

  /// Import warning: exports this device's data before deciding.
  ///
  /// In ar, this message translates to:
  /// **'تصدير بياناتي أولًا'**
  String get importExportFirst;

  /// Import confirmation button.
  ///
  /// In ar, this message translates to:
  /// **'استيراد'**
  String get importConfirm;

  /// Import: the file adds nothing.
  ///
  /// In ar, this message translates to:
  /// **'لا جديد في هذا الملف؛ كل ما فيه موجود على هذا الجهاز.'**
  String get importNothingNew;

  /// Import finished.
  ///
  /// In ar, this message translates to:
  /// **'تم الاستيراد.'**
  String get importDone;

  /// Import saved, but some records could not be checked against the content; tried again at the next start.
  ///
  /// In ar, this message translates to:
  /// **'تم الاستيراد، وتعذّر التحقق من بعض ما فيه الآن. سيُعاد التحقق عند فتح التطبيق مرّة أخرى.'**
  String get importDoneUnchecked;

  /// Import failed while writing.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر الاستيراد، ولم يتغيّر شيء على هذا الجهاز.'**
  String get importFailed;

  /// Export failed.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تصدير البيانات.'**
  String get exportFailed;

  /// Export refused: the app could not import a file this large.
  ///
  /// In ar, this message translates to:
  /// **'بياناتك أكبر من أن تُحفظ في ملف واحد يمكن استيراده (الحدّ {limit} ميغابايت)، فلم يُصدَّر شيء. بياناتك على هذا الجهاز كما هي.'**
  String exportTooLarge(String limit);

  /// Import refused: dialog title.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر استيراد الملف'**
  String get importRefusedTitle;

  /// Import refused: not JSON or too large.
  ///
  /// In ar, this message translates to:
  /// **'هذا ليس ملف بيانات صالحًا.'**
  String get importRefusedNotJson;

  /// Import refused: the file is too large.
  ///
  /// In ar, this message translates to:
  /// **'هذا الملف أكبر مما يُقبل (الحدّ {limit} ميغابايت)، فلم يُستورد شيء.'**
  String importRefusedTooLarge(String limit);

  /// Import refused: not an export.
  ///
  /// In ar, this message translates to:
  /// **'هذا الملف ليس تصديرًا لبيانات القراءة من هذا التطبيق.'**
  String get importRefusedNotAnExport;

  /// Import refused: newer version.
  ///
  /// In ar, this message translates to:
  /// **'صُدّر هذا الملف من إصدار أحدث من التطبيق؛ حدّث التطبيق ثم أعد المحاولة.'**
  String get importRefusedNewer;

  /// Import refused: an invalid record; {where} is a technical path.
  ///
  /// In ar, this message translates to:
  /// **'في الملف سجل غير صالح ({where})، فلم يُستورد شيء.'**
  String importRefusedInvalid(String where);

  /// Dismisses an information dialog.
  ///
  /// In ar, this message translates to:
  /// **'حسنًا'**
  String get dialogOk;

  /// Import: the chosen file could not be read.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر فتح الملف، ولم يتغير شيء.'**
  String get importReadFailed;

  /// Home and Settings: the saved settings could not be opened; defaults are in use for this run.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر فتح إعداداتك المحفوظة. القراءة متاحة، لكن ما تغيّره الآن في الإعدادات لن يبقى بعد إغلاق التطبيق.'**
  String get settingsTemporary;

  /// Tries to open the saved settings again.
  ///
  /// In ar, this message translates to:
  /// **'إعادة المحاولة'**
  String get settingsTemporaryRetry;

  /// After a retry that failed.
  ///
  /// In ar, this message translates to:
  /// **'ما زال فتح الإعدادات المحفوظة متعذّرًا.'**
  String get settingsTemporaryStill;

  /// After a retry that worked.
  ///
  /// In ar, this message translates to:
  /// **'عادت إعداداتك المحفوظة.'**
  String get settingsRestored;

  /// Settings: short label, follow the system theme.
  ///
  /// In ar, this message translates to:
  /// **'تلقائي'**
  String get themeShortSystem;

  /// Settings: short label, light theme.
  ///
  /// In ar, this message translates to:
  /// **'فاتح'**
  String get themeShortLight;

  /// Settings: short label, dark theme.
  ///
  /// In ar, this message translates to:
  /// **'داكن'**
  String get themeShortDark;

  /// Badge on items that had a preliminary review but no scholar approval.
  ///
  /// In ar, this message translates to:
  /// **'مراجعة أولية'**
  String get draftBadgePreliminary;

  /// No description provided for @welcomeSkip.
  ///
  /// In ar, this message translates to:
  /// **'تخطَّ'**
  String get welcomeSkip;

  /// No description provided for @welcomeNext.
  ///
  /// In ar, this message translates to:
  /// **'التالي'**
  String get welcomeNext;

  /// No description provided for @welcomeStart.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ'**
  String get welcomeStart;

  /// No description provided for @welcomePageLabel.
  ///
  /// In ar, this message translates to:
  /// **'الصفحة {current} من {total}'**
  String welcomePageLabel(String current, String total);

  /// No description provided for @welcome1Kicker.
  ///
  /// In ar, this message translates to:
  /// **'مرحبًا بك'**
  String get welcome1Kicker;

  /// No description provided for @welcome1Body.
  ///
  /// In ar, this message translates to:
  /// **'قصص الأنبياء، وسيرة النبي ﷺ، وسِيَر أصحابه وقصصهم، مرويّةً على ترتيب الزمن، ومعزوّةً كلّها إلى مصادرها.'**
  String get welcome1Body;

  /// No description provided for @welcomeProphetsKicker.
  ///
  /// In ar, this message translates to:
  /// **'قصص الأنبياء'**
  String get welcomeProphetsKicker;

  /// No description provided for @welcomeProphetsTitle.
  ///
  /// In ar, this message translates to:
  /// **'من آدم إلى عيسى'**
  String get welcomeProphetsTitle;

  /// No description provided for @welcomeProphetsBody.
  ///
  /// In ar, this message translates to:
  /// **'قصص الأنبياء عليهم السلام كما يرويها القرآن والحديث الصحيح، مع رسوم توضيحية تقرّب القصص. وخاتمهم محمد ﷺ، سيرته في الصفحة التالية.'**
  String get welcomeProphetsBody;

  /// No description provided for @welcomeProphetsNewTitle.
  ///
  /// In ar, this message translates to:
  /// **'قصص الأنبياء'**
  String get welcomeProphetsNewTitle;

  /// No description provided for @welcomeProphetsNewBody.
  ///
  /// In ar, this message translates to:
  /// **'من آدم إلى عيسى عليهم السلام، كما يرويها القرآن والحديث الصحيح، مع رسوم توضيحية ورحلة «مع الأنبياء». تجدها في تبويب «الأنبياء»، وانتقلت «مكتبتي» إلى الإعدادات.'**
  String get welcomeProphetsNewBody;

  /// No description provided for @welcome2Kicker.
  ///
  /// In ar, this message translates to:
  /// **'السيرة النبوية'**
  String get welcome2Kicker;

  /// No description provided for @welcome2Title.
  ///
  /// In ar, this message translates to:
  /// **'من مكة إلى المدينة'**
  String get welcome2Title;

  /// No description provided for @welcome2Body.
  ///
  /// In ar, this message translates to:
  /// **'فصول السيرة على ترتيب الزمن، مع خطّ زمني للأحداث، وأطلس للأماكن، ورسوم توضيحية تقرّب المشاهد.'**
  String get welcome2Body;

  /// No description provided for @welcome3Kicker.
  ///
  /// In ar, this message translates to:
  /// **'الصحابة'**
  String get welcome3Kicker;

  /// No description provided for @welcome3Title.
  ///
  /// In ar, this message translates to:
  /// **'سِيَر أصحابه وقصصهم'**
  String get welcome3Title;

  /// No description provided for @welcome3Body.
  ///
  /// In ar, this message translates to:
  /// **'سِيَر العشرة المبشّرين بالجنة، ونخبة من الصحابة والصحابيات: تقرؤها، أو تستمع إليها، أو تشاهدها في أفلام قصيرة. ومعها قصص من السيرة، وحكايات للصغار.'**
  String get welcome3Body;

  /// No description provided for @welcomeJourneysKicker.
  ///
  /// In ar, this message translates to:
  /// **'رحلتك'**
  String get welcomeJourneysKicker;

  /// No description provided for @welcomeWhatsNewKicker.
  ///
  /// In ar, this message translates to:
  /// **'جديد في صُحبة'**
  String get welcomeWhatsNewKicker;

  /// No description provided for @welcomeJourneysTitle.
  ///
  /// In ar, this message translates to:
  /// **'خطوة كل يوم'**
  String get welcomeJourneysTitle;

  /// No description provided for @welcomeJourneysBody.
  ///
  /// In ar, this message translates to:
  /// **'رحلات قصيرة في السيرة وسِيَر الصحابة تقرؤها خطوةً بعد خطوة، وأسئلة مراجعة تعيد إليك ما قرأته في وقته، وتذكير يومي إن شئت.'**
  String get welcomeJourneysBody;

  /// No description provided for @welcome4Kicker.
  ///
  /// In ar, this message translates to:
  /// **'المنهج'**
  String get welcome4Kicker;

  /// No description provided for @welcome4Title.
  ///
  /// In ar, this message translates to:
  /// **'كلّ خبر بمصدره'**
  String get welcome4Title;

  /// No description provided for @welcome4Body.
  ///
  /// In ar, this message translates to:
  /// **'تُعزى الأخبار إلى كتب الحديث والسيرة، وتُبيَّن درجتها: ثابت، أو رواية تاريخية، أو مختلف فيه. والمحتوى في مراجعة أولية، ولا يُعتمد قبل أن يعتمده عالم مختص. ويعمل التطبيق كلّه دون اتصال.'**
  String get welcome4Body;

  /// No description provided for @welcome4BodyPublished.
  ///
  /// In ar, this message translates to:
  /// **'تُعزى الأخبار إلى كتب الحديث والسيرة، وتُبيَّن درجتها: ثابت، أو رواية تاريخية، أو مختلف فيه. وقد روجع المحتوى تحريريًا بمطابقة كل خبر بمصدره قبل نشره. ويعمل التطبيق كلّه دون اتصال.'**
  String get welcome4BodyPublished;

  /// No description provided for @quizTitle.
  ///
  /// In ar, this message translates to:
  /// **'اختبر معلوماتك'**
  String get quizTitle;

  /// No description provided for @quizSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'أسئلة جديدة في كل جولة، من قصص الأنبياء والسيرة والصحابة، وكل إجابة تُحيلك إلى موضعها.'**
  String get quizSubtitle;

  /// No description provided for @quizModeMixed.
  ///
  /// In ar, this message translates to:
  /// **'جولة منوّعة'**
  String get quizModeMixed;

  /// No description provided for @quizModeMixedHint.
  ///
  /// In ar, this message translates to:
  /// **'من الأنبياء والسيرة والصحابة معًا'**
  String get quizModeMixedHint;

  /// No description provided for @quizModeCompanions.
  ///
  /// In ar, this message translates to:
  /// **'الصحابة'**
  String get quizModeCompanions;

  /// No description provided for @quizModeCompanionsHint.
  ///
  /// In ar, this message translates to:
  /// **'الكنى والألقاب والأنساب والقصص'**
  String get quizModeCompanionsHint;

  /// No description provided for @quizModeSeerah.
  ///
  /// In ar, this message translates to:
  /// **'السيرة النبوية'**
  String get quizModeSeerah;

  /// No description provided for @quizModeSeerahHint.
  ///
  /// In ar, this message translates to:
  /// **'الأحداث وتواريخها وأماكنها وترتيبها'**
  String get quizModeSeerahHint;

  /// No description provided for @quizModeProphets.
  ///
  /// In ar, this message translates to:
  /// **'قصص الأنبياء'**
  String get quizModeProphets;

  /// No description provided for @quizModeProphetsHint.
  ///
  /// In ar, this message translates to:
  /// **'ألقابهم وأقوامهم وترتيب قصصهم'**
  String get quizModeProphetsHint;

  /// No description provided for @quizAboutProphets.
  ///
  /// In ar, this message translates to:
  /// **'عن الأنبياء'**
  String get quizAboutProphets;

  /// No description provided for @quizQProphetByEpithet.
  ///
  /// In ar, this message translates to:
  /// **'مَن هو «{subject}»؟'**
  String quizQProphetByEpithet(String subject);

  /// No description provided for @quizQEpithetOfProphet.
  ///
  /// In ar, this message translates to:
  /// **'بماذا يُعرف {subject}؟'**
  String quizQEpithetOfProphet(String subject);

  /// No description provided for @quizQPeopleOfProphet.
  ///
  /// In ar, this message translates to:
  /// **'إلى مَن أُرسل {subject}؟'**
  String quizQPeopleOfProphet(String subject);

  /// No description provided for @quizQProphetOfPeople.
  ///
  /// In ar, this message translates to:
  /// **'مَن أُرسل إلى {subject}؟'**
  String quizQProphetOfPeople(String subject);

  /// No description provided for @quizQEarliestStoryStep.
  ///
  /// In ar, this message translates to:
  /// **'أيّ هذه كان أولًا في قصة {subject}؟'**
  String quizQEarliestStoryStep(String subject);

  /// No description provided for @quizBest.
  ///
  /// In ar, this message translates to:
  /// **'أفضل نتيجة: {score} من {total}'**
  String quizBest(String score, String total);

  /// No description provided for @quizNoBest.
  ///
  /// In ar, this message translates to:
  /// **'لم تُلعب بعد'**
  String get quizNoBest;

  /// No description provided for @quizNote.
  ///
  /// In ar, this message translates to:
  /// **'تُولَّد الأسئلة في كل مرة من محتوى التطبيق نفسه، وهو في مراجعة أولية.'**
  String get quizNote;

  /// No description provided for @quizNotePublished.
  ///
  /// In ar, this message translates to:
  /// **'تُولَّد الأسئلة في كل مرة من محتوى التطبيق نفسه.'**
  String get quizNotePublished;

  /// No description provided for @quizProgress.
  ///
  /// In ar, this message translates to:
  /// **'السؤال {current} من {total}'**
  String quizProgress(String current, String total);

  /// No description provided for @quizStreak.
  ///
  /// In ar, this message translates to:
  /// **'{count} متتالية'**
  String quizStreak(String count);

  /// No description provided for @quizCorrect.
  ///
  /// In ar, this message translates to:
  /// **'أحسنت!'**
  String get quizCorrect;

  /// No description provided for @quizWrong.
  ///
  /// In ar, this message translates to:
  /// **'ليست هذه'**
  String get quizWrong;

  /// No description provided for @quizAnswerWas.
  ///
  /// In ar, this message translates to:
  /// **'الإجابة الصحيحة: {answer}'**
  String quizAnswerWas(String answer);

  /// No description provided for @quizReadMore.
  ///
  /// In ar, this message translates to:
  /// **'اقرأ المزيد'**
  String get quizReadMore;

  /// No description provided for @quizNext.
  ///
  /// In ar, this message translates to:
  /// **'التالي'**
  String get quizNext;

  /// No description provided for @quizSeeResult.
  ///
  /// In ar, this message translates to:
  /// **'النتيجة'**
  String get quizSeeResult;

  /// No description provided for @quizScore.
  ///
  /// In ar, this message translates to:
  /// **'{score} من {total}'**
  String quizScore(String score, String total);

  /// No description provided for @quizResult3.
  ///
  /// In ar, this message translates to:
  /// **'ما شاء الله، معرفة راسخة!'**
  String get quizResult3;

  /// No description provided for @quizResult2.
  ///
  /// In ar, this message translates to:
  /// **'أحسنت، معرفة طيبة.'**
  String get quizResult2;

  /// No description provided for @quizResult1.
  ///
  /// In ar, this message translates to:
  /// **'بداية طيبة، والقراءة تزيدك.'**
  String get quizResult1;

  /// No description provided for @quizResult0.
  ///
  /// In ar, this message translates to:
  /// **'لا بأس، اقرأ ثم أعد المحاولة.'**
  String get quizResult0;

  /// No description provided for @quizNewBest.
  ///
  /// In ar, this message translates to:
  /// **'أفضل نتيجة لك حتى الآن'**
  String get quizNewBest;

  /// No description provided for @quizPlayAgain.
  ///
  /// In ar, this message translates to:
  /// **'جولة جديدة'**
  String get quizPlayAgain;

  /// No description provided for @quizReview.
  ///
  /// In ar, this message translates to:
  /// **'راجع إجاباتك'**
  String get quizReview;

  /// No description provided for @quizDone.
  ///
  /// In ar, this message translates to:
  /// **'إنهاء'**
  String get quizDone;

  /// No description provided for @quizAboutCompanions.
  ///
  /// In ar, this message translates to:
  /// **'عن الصحابة'**
  String get quizAboutCompanions;

  /// No description provided for @quizAboutSeerah.
  ///
  /// In ar, this message translates to:
  /// **'عن السيرة'**
  String get quizAboutSeerah;

  /// No description provided for @quizYourAnswer.
  ///
  /// In ar, this message translates to:
  /// **'إجابتك: {answer}'**
  String quizYourAnswer(String answer);

  /// No description provided for @quizTileTitle.
  ///
  /// In ar, this message translates to:
  /// **'اختبر معلوماتك'**
  String get quizTileTitle;

  /// No description provided for @quizTileSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'أسئلة جديدة في كل جولة من الأنبياء والسيرة والصحابة'**
  String get quizTileSubtitle;

  /// No description provided for @quizQKunyaMale.
  ///
  /// In ar, this message translates to:
  /// **'مَن كنيتُه «{subject}»؟'**
  String quizQKunyaMale(String subject);

  /// No description provided for @quizQKunyaFemale.
  ///
  /// In ar, this message translates to:
  /// **'مَن كنيتُها «{subject}»؟'**
  String quizQKunyaFemale(String subject);

  /// No description provided for @quizQKunyaOf.
  ///
  /// In ar, this message translates to:
  /// **'ما كنية {subject}؟'**
  String quizQKunyaOf(String subject);

  /// No description provided for @quizQTitleMale.
  ///
  /// In ar, this message translates to:
  /// **'مَن لُقِّب بـ«{subject}»؟'**
  String quizQTitleMale(String subject);

  /// No description provided for @quizQTitleFemale.
  ///
  /// In ar, this message translates to:
  /// **'مَن لُقِّبت بـ«{subject}»؟'**
  String quizQTitleFemale(String subject);

  /// No description provided for @quizQDeathMale.
  ///
  /// In ar, this message translates to:
  /// **'أين توفي {subject}؟'**
  String quizQDeathMale(String subject);

  /// No description provided for @quizQDeathFemale.
  ///
  /// In ar, this message translates to:
  /// **'أين توفيت {subject}؟'**
  String quizQDeathFemale(String subject);

  /// No description provided for @quizQMember.
  ///
  /// In ar, this message translates to:
  /// **'أيّ هؤلاء يُعدّ في «{subject}»؟'**
  String quizQMember(String subject);

  /// No description provided for @quizQFather.
  ///
  /// In ar, this message translates to:
  /// **'مَن والد {subject}؟'**
  String quizQFather(String subject);

  /// No description provided for @quizQMother.
  ///
  /// In ar, this message translates to:
  /// **'مَن أمّ {subject}؟'**
  String quizQMother(String subject);

  /// No description provided for @quizQStory.
  ///
  /// In ar, this message translates to:
  /// **'مَن مِن هؤلاء الصحابة ورد ذكرُه في قصة «{subject}»؟'**
  String quizQStory(String subject);

  /// No description provided for @quizQEventYear.
  ///
  /// In ar, this message translates to:
  /// **'في أيّ سنة كان حدث «{subject}»؟'**
  String quizQEventYear(String subject);

  /// No description provided for @quizQEarliestEvent.
  ///
  /// In ar, this message translates to:
  /// **'أيّ هذه الأحداث كان أولًا؟'**
  String get quizQEarliestEvent;

  /// No description provided for @quizQEventPlace.
  ///
  /// In ar, this message translates to:
  /// **'أين كان حدث «{subject}»؟'**
  String quizQEventPlace(String subject);

  /// No description provided for @quizQEventAtPlace.
  ///
  /// In ar, this message translates to:
  /// **'أيّ هذه الأحداث كان في {subject}؟'**
  String quizQEventAtPlace(String subject);

  /// No description provided for @quizQEarliestChapter.
  ///
  /// In ar, this message translates to:
  /// **'أيّ هذه الفصول يأتي أولًا في السيرة؟'**
  String get quizQEarliestChapter;

  /// No description provided for @quizOutOf.
  ///
  /// In ar, this message translates to:
  /// **'من {total}'**
  String quizOutOf(String total);

  /// Home: kicker of the current Hijri month's events.
  ///
  /// In ar, this message translates to:
  /// **'هذا الشهر'**
  String get homeThisMonthKicker;

  /// Home: title of the current Hijri month's events.
  ///
  /// In ar, this message translates to:
  /// **'في {month} من السيرة'**
  String homeThisMonthTitle(String month);

  /// Home: today's Umm al-Qura date under the month's events.
  ///
  /// In ar, this message translates to:
  /// **'اليوم {day} {month} {year} هـ بتقويم أم القرى، وقد يختلف يومًا عن بداية الشهر برؤية الهلال في بلدك.'**
  String homeThisMonthNote(String day, String month, String year);

  /// Title of the visiting page.
  ///
  /// In ar, this message translates to:
  /// **'أماكن المدينة ومكة'**
  String get visitTitle;

  /// Visiting page: city choice.
  ///
  /// In ar, this message translates to:
  /// **'المدينة'**
  String get visitMadinah;

  /// Visiting page: city choice.
  ///
  /// In ar, this message translates to:
  /// **'مكة'**
  String get visitMakkah;

  /// Visiting page introduction.
  ///
  /// In ar, this message translates to:
  /// **'أماكن من السيرة وحياة الصحابة في المدينة ومكة وما حولهما، مع ما جرى فيها ومصادره. الصفحة تعرّف بتاريخ هذه الأماكن، وليست دليلًا للمناسك ولا لآداب الزيارة.'**
  String get visitIntro;

  /// Visiting page: while reading the position.
  ///
  /// In ar, this message translates to:
  /// **'جارٍ تحديد موقعك…'**
  String get visitLocating;

  /// Visiting page: opens the app's device settings.
  ///
  /// In ar, this message translates to:
  /// **'فتح الإعدادات'**
  String get visitOpenSettings;

  /// Visiting page: ordered from the reader.
  ///
  /// In ar, this message translates to:
  /// **'الأماكن مرتبة بحسب قربها منك.'**
  String get visitOrderedFromYou;

  /// Visiting page: the reader is elsewhere.
  ///
  /// In ar, this message translates to:
  /// **'لست في {city} الآن، فالأماكن مرتبة بحسب قربها من الحرم.'**
  String visitNotInCity(String city);

  /// Visiting page: location privacy note.
  ///
  /// In ar, this message translates to:
  /// **'يُستعمل موقعك على جهازك فقط لترتيب القائمة، ولا يُحفظ ولا يُرسل إلى أي جهة.'**
  String get visitPrivacy;

  /// Visiting page: no places in the city.
  ///
  /// In ar, this message translates to:
  /// **'لا أماكن مسجّلة في {city} بعد.'**
  String visitNoPlaces(String city);

  /// Visiting page: distance under 1 km.
  ///
  /// In ar, this message translates to:
  /// **'على أقل من كيلومتر منك'**
  String get visitUnderOneKm;

  /// Explore: body of the visiting entry.
  ///
  /// In ar, this message translates to:
  /// **'أماكن السيرة في المدينة ومكة وما حولهما على خريطة واحدة، ويمكن ترتيبها بحسب قربها منك.'**
  String get exploreVisitBody;

  /// Place page: heading of the linked companions.
  ///
  /// In ar, this message translates to:
  /// **'صحابة ارتبط ذكرهم بالمكان'**
  String get placeCompanions;

  /// Place page: opens the visiting page on the city.
  ///
  /// In ar, this message translates to:
  /// **'أماكن أخرى في {city}'**
  String placeVisitCity(String city);

  /// Guided journeys: journeysTitle
  ///
  /// In ar, this message translates to:
  /// **'الرحلات'**
  String get journeysTitle;

  /// Guided journeys: journeysIntro
  ///
  /// In ar, this message translates to:
  /// **'قراءات مترابطة، خطوة بعد خطوة. اختر رحلة وسِر فيها بالوتيرة التي تناسبك.'**
  String get journeysIntro;

  /// Guided journeys: journeyPacing
  ///
  /// In ar, this message translates to:
  /// **'الخطوات بالترتيب، ولا يلزم أن تقرأها في أيام متتالية.'**
  String get journeyPacing;

  /// Guided journeys: journeyLength
  ///
  /// In ar, this message translates to:
  /// **'{stepCount, plural, =1{خطوة واحدة} =2{خطوتان} few{{steps} خطوات} other{{steps} خطوة}}، {minuteCount, plural, =1{نحو دقيقة للخطوة} =2{نحو دقيقتين للخطوة} few{نحو {minutes} دقائق للخطوة} other{نحو {minutes} دقيقة للخطوة}}'**
  String journeyLength(
    int stepCount,
    String steps,
    int minuteCount,
    String minutes,
  );

  /// Guided journeys: journeyProgress
  ///
  /// In ar, this message translates to:
  /// **'أنجزت {done} من {totalCount, plural, =1{خطوة واحدة} =2{خطوتين} few{{total} خطوات} other{{total} خطوة}}'**
  String journeyProgress(String done, int totalCount, String total);

  /// Guided journeys: journeyStart
  ///
  /// In ar, this message translates to:
  /// **'ابدأ الرحلة'**
  String get journeyStart;

  /// Guided journeys: journeyContinue
  ///
  /// In ar, this message translates to:
  /// **'تابع الرحلة'**
  String get journeyContinue;

  /// Guided journeys: journeyPause
  ///
  /// In ar, this message translates to:
  /// **'إيقاف مؤقت'**
  String get journeyPause;

  /// Guided journeys: journeyResume
  ///
  /// In ar, this message translates to:
  /// **'استئناف الرحلة'**
  String get journeyResume;

  /// Guided journeys: journeyPaused
  ///
  /// In ar, this message translates to:
  /// **'الرحلة متوقفة مؤقتًا. استأنفها حين تكون مستعدًا.'**
  String get journeyPaused;

  /// Guided journeys: journeyRestart
  ///
  /// In ar, this message translates to:
  /// **'ابدأ الرحلة من جديد'**
  String get journeyRestart;

  /// Guided journeys: journeyRestartMessage
  ///
  /// In ar, this message translates to:
  /// **'سيُعاد تقدّم هذه الرحلة إلى البداية. يبقى سجل القراءة والمراجعة، وتقدّم الرحلات الأخرى محفوظًا.'**
  String get journeyRestartMessage;

  /// Guided journeys: journeyFinished
  ///
  /// In ar, this message translates to:
  /// **'أتممت الرحلة. يمكنك العودة إلى قراءاتها متى شئت.'**
  String get journeyFinished;

  /// Guided journeys: journeyStepNumber
  ///
  /// In ar, this message translates to:
  /// **'الخطوة {number} من {total}'**
  String journeyStepNumber(String number, String total);

  /// Guided journeys: journeyLocked
  ///
  /// In ar, this message translates to:
  /// **'أكمل الخطوة السابقة أولًا'**
  String get journeyLocked;

  /// Guided journeys: journeySkipped
  ///
  /// In ar, this message translates to:
  /// **'تُخطّيت هذه الخطوة لأن إحدى قراءاتها لم تعد متاحة. تقدّمك السابق محفوظ.'**
  String get journeySkipped;

  /// Guided journeys: journeyReading
  ///
  /// In ar, this message translates to:
  /// **'قراءة الخطوة'**
  String get journeyReading;

  /// Guided journeys: journeyReadNext
  ///
  /// In ar, this message translates to:
  /// **'تابع القراءة'**
  String get journeyReadNext;

  /// Guided journeys: the step's reading button before any of its readings is opened; journeyReadNext once one is.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ القراءة'**
  String get journeyReadFirst;

  /// Guided journeys: journeyMinutes
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =1{نحو دقيقة قراءة} =2{نحو دقيقتَي قراءة} few{نحو {minutes} دقائق قراءة} other{نحو {minutes} دقيقة قراءة}}'**
  String journeyMinutes(int count, String minutes);

  /// Guided journeys: journeyQuestions
  ///
  /// In ar, this message translates to:
  /// **'استرجع ما قرأت'**
  String get journeyQuestions;

  /// Guided journeys: journeyReflection
  ///
  /// In ar, this message translates to:
  /// **'للتأمل'**
  String get journeyReflection;

  /// Guided journeys: journeyReflectionOnly
  ///
  /// In ar, this message translates to:
  /// **'لا أسئلة لهذه الخطوة؛ خذ وقتك مع سؤال التأمل.'**
  String get journeyReflectionOnly;

  /// Guided journeys: journeyCompleteStep
  ///
  /// In ar, this message translates to:
  /// **'أكملت الخطوة'**
  String get journeyCompleteStep;

  /// Guided journeys: journeyAnswerRecorded
  ///
  /// In ar, this message translates to:
  /// **'سُجّلت إجابتك'**
  String get journeyAnswerRecorded;

  /// Guided journeys: journeyCorrectAnswer
  ///
  /// In ar, this message translates to:
  /// **'الإجابة: {answer}'**
  String journeyCorrectAnswer(String answer);

  /// Guided journeys: journeyUnavailable
  ///
  /// In ar, this message translates to:
  /// **'هذه الرحلة غير متاحة في هذا الإصدار.'**
  String get journeyUnavailable;

  /// Guided journeys: importJourneyCount
  ///
  /// In ar, this message translates to:
  /// **'رحلات ستُضاف أو يُحدَّث تقدّمها: {count}.'**
  String importJourneyCount(String count);

  /// Review and next step: nextStepTitle
  ///
  /// In ar, this message translates to:
  /// **'خطوتك التالية'**
  String get nextStepTitle;

  /// Review and next step: nextStepStartBody
  ///
  /// In ar, this message translates to:
  /// **'اختر رحلة وابدأ بقراءة قصيرة، ثم عد متى شئت.'**
  String get nextStepStartBody;

  /// Review and next step: reviewTitle
  ///
  /// In ar, this message translates to:
  /// **'مراجعة'**
  String get reviewTitle;

  /// Review and next step: reviewIntro
  ///
  /// In ar, this message translates to:
  /// **'أسئلة من قراءاتك، تعود إليها في وقتها.'**
  String get reviewIntro;

  /// Review and next step: reviewStart
  ///
  /// In ar, this message translates to:
  /// **'ابدأ المراجعة'**
  String get reviewStart;

  /// Review and next step: reviewProgress
  ///
  /// In ar, this message translates to:
  /// **'المراجعة {number} من {total}'**
  String reviewProgress(String number, String total);

  /// Review and next step: reviewEmptyTitle
  ///
  /// In ar, this message translates to:
  /// **'لا توجد أسئلة مستحقة الآن'**
  String get reviewEmptyTitle;

  /// Review and next step: reviewEmptyBody
  ///
  /// In ar, this message translates to:
  /// **'يمكنك العودة إلى رحلة أو إلى ما تعلّمته.'**
  String get reviewEmptyBody;

  /// Review and next step: reviewCompleteTitle
  ///
  /// In ar, this message translates to:
  /// **'أتممت هذه المراجعة'**
  String get reviewCompleteTitle;

  /// Review and next step: reviewCompleteBody
  ///
  /// In ar, this message translates to:
  /// **'سُجّلت إجاباتك. ستعود الأسئلة في موعدها التالي.'**
  String get reviewCompleteBody;

  /// Review and next step: reviewReadPassage
  ///
  /// In ar, this message translates to:
  /// **'اقرأ الموضع'**
  String get reviewReadPassage;

  /// Review and next step: reviewAlreadyAnswered
  ///
  /// In ar, this message translates to:
  /// **'تغيّر سجل هذا السؤال منذ فتحه؛ احتفظنا بالإجابة الأحدث.'**
  String get reviewAlreadyAnswered;

  /// Review and next step: learnedTitle
  ///
  /// In ar, this message translates to:
  /// **'ما تعلّمتُه'**
  String get learnedTitle;

  /// Review and next step: learnedIntro
  ///
  /// In ar, this message translates to:
  /// **'موضوعات مررت بها في المراجعة. تتغير حالتها مع إجاباتك، ولا تتراجع إن فاتك يوم.'**
  String get learnedIntro;

  /// Review and next step: learnedEmpty
  ///
  /// In ar, this message translates to:
  /// **'ابدأ برحلة، وتظهر هنا الموضوعات التي تراجعها.'**
  String get learnedEmpty;

  /// Review and next step: learnedMastered
  ///
  /// In ar, this message translates to:
  /// **'راسخة'**
  String get learnedMastered;

  /// Review and next step: learnedLearning
  ///
  /// In ar, this message translates to:
  /// **'قيد التعلّم'**
  String get learnedLearning;

  /// Review and next step: learnedRevisit
  ///
  /// In ar, this message translates to:
  /// **'تستحق المراجعة'**
  String get learnedRevisit;

  /// Review and next step: reviewDueCount
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =1{سؤال واحد للمراجعة اليوم} =2{سؤالان للمراجعة اليوم} few{{n} أسئلة للمراجعة اليوم} other{{n} سؤالًا للمراجعة اليوم}}'**
  String reviewDueCount(int count, String n);

  /// Optional reading reminder: reminderGroup
  ///
  /// In ar, this message translates to:
  /// **'الورد والتذكير'**
  String get reminderGroup;

  /// Optional reading reminder: reminderTitle
  ///
  /// In ar, this message translates to:
  /// **'تذكير يومي'**
  String get reminderTitle;

  /// Optional reading reminder: reminderIntro
  ///
  /// In ar, this message translates to:
  /// **'اختر وقتًا يناسبك لقراءة خطوة أو مراجعتها. يبقى التذكير متوقفًا حتى تفعّله.'**
  String get reminderIntro;

  /// Optional reading reminder: reminderSwitch
  ///
  /// In ar, this message translates to:
  /// **'تفعيل التذكير'**
  String get reminderSwitch;

  /// Optional reading reminder: reminderTime
  ///
  /// In ar, this message translates to:
  /// **'وقت التذكير'**
  String get reminderTime;

  /// Optional reading reminder: reminderOnAt
  ///
  /// In ar, this message translates to:
  /// **'يوميًا نحو {time}'**
  String reminderOnAt(String time);

  /// Optional reading reminder: reminderOffAt
  ///
  /// In ar, this message translates to:
  /// **'متوقف. الوقت: {time}'**
  String reminderOffAt(String time);

  /// Optional reading reminder: reminderDenied
  ///
  /// In ar, this message translates to:
  /// **'لم يُسمح بالإشعارات. يمكنك السماح بها من إعدادات الجهاز، ثم تفعيل التذكير هنا.'**
  String get reminderDenied;

  /// Optional reading reminder: reminderFailed
  ///
  /// In ar, this message translates to:
  /// **'تعذّر ضبط التذكير. أعد المحاولة.'**
  String get reminderFailed;

  /// Optional reading reminder: reminderSystemSettings
  ///
  /// In ar, this message translates to:
  /// **'إعدادات الإشعارات'**
  String get reminderSystemSettings;

  /// Optional reading reminder: reminderUnsupported
  ///
  /// In ar, this message translates to:
  /// **'التذكير غير متاح على هذا الجهاز.'**
  String get reminderUnsupported;

  /// Optional reading reminder: reminderTimingNote
  ///
  /// In ar, this message translates to:
  /// **'قد يصل التذكير بعد الوقت المختار بحسب إعدادات الجهاز. ويبقى التذكير مضبوطًا بعد إعادة تشغيل الجهاز.'**
  String get reminderTimingNote;

  /// Optional reading reminder: reminderNotificationTitle
  ///
  /// In ar, this message translates to:
  /// **'موعدك مع صُحبة'**
  String get reminderNotificationTitle;

  /// Optional reading reminder: reminderNotificationBody
  ///
  /// In ar, this message translates to:
  /// **'خطوة صغيرة في رحلتك مع السيرة والصحابة، متى تيسّر لك.'**
  String get reminderNotificationBody;

  /// Optional reading reminder: reminderChannel
  ///
  /// In ar, this message translates to:
  /// **'التذكير بالقراءة'**
  String get reminderChannel;

  /// Optional reading reminder: reminderChannelDescription
  ///
  /// In ar, this message translates to:
  /// **'تذكير يومي اختياري بالقراءة أو المراجعة.'**
  String get reminderChannelDescription;

  /// No description provided for @shareCardTitle.
  ///
  /// In ar, this message translates to:
  /// **'بطاقة من صُحبة'**
  String get shareCardTitle;

  /// No description provided for @shareCardSquare.
  ///
  /// In ar, this message translates to:
  /// **'مربع'**
  String get shareCardSquare;

  /// Share card template: paper.
  ///
  /// In ar, this message translates to:
  /// **'ورقي'**
  String get shareCardPaper;

  /// Share card template: Madinah green.
  ///
  /// In ar, this message translates to:
  /// **'أخضر'**
  String get shareCardGreen;

  /// Share card template: night.
  ///
  /// In ar, this message translates to:
  /// **'ليلي'**
  String get shareCardNight;

  /// Share card: label before the accent choices.
  ///
  /// In ar, this message translates to:
  /// **'اللون:'**
  String get shareCardAccent;

  /// Share card accent: gold.
  ///
  /// In ar, this message translates to:
  /// **'ذهبي'**
  String get shareCardAccentGold;

  /// Share card accent: green.
  ///
  /// In ar, this message translates to:
  /// **'أخضر'**
  String get shareCardAccentGreen;

  /// Share card accent: the text colour.
  ///
  /// In ar, this message translates to:
  /// **'بلون النص'**
  String get shareCardAccentPlain;

  /// No description provided for @shareCardStory.
  ///
  /// In ar, this message translates to:
  /// **'قصة'**
  String get shareCardStory;

  /// No description provided for @shareCardAction.
  ///
  /// In ar, this message translates to:
  /// **'مشاركة البطاقة'**
  String get shareCardAction;

  /// No description provided for @shareCardFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تجهيز البطاقة. حاول مرة أخرى.'**
  String get shareCardFailed;

  /// Footer of a shared card; store is googlePlay on Android (where the app is published) and other elsewhere, where no store is named.
  ///
  /// In ar, this message translates to:
  /// **'{store, select, googlePlay{تطبيق صُحبة • السيرة والصحابة\nGoogle Play} other{تطبيق صُحبة • السيرة والصحابة}}'**
  String shareCardFooter(String store);

  /// No description provided for @shareCardOption.
  ///
  /// In ar, this message translates to:
  /// **'بطاقة'**
  String get shareCardOption;

  /// Guided journeys: progress when no step is done yet. Zero is written in words, never as ٠ (review F06).
  ///
  /// In ar, this message translates to:
  /// **'لم تبدأ بعد، {totalCount, plural, =1{خطوة واحدة} =2{خطوتان} few{{total} خطوات} other{{total} خطوة}}'**
  String journeyNotStarted(int totalCount, String total);

  /// A clock time before noon, e.g. "٧ صباحًا" or "٧:٣٠ صباحًا".
  ///
  /// In ar, this message translates to:
  /// **'{time} صباحًا'**
  String timeMorning(String time);

  /// A clock time from noon, e.g. "٩ مساءً" or "٩:١٥ مساءً".
  ///
  /// In ar, this message translates to:
  /// **'{time} مساءً'**
  String timeEvening(String time);

  /// Home: link from the first stories to the full list in Explore.
  ///
  /// In ar, this message translates to:
  /// **'كل القصص'**
  String get homeAllStories;

  /// Quick tile on Home: opens the passage read most recently, else the Seerah.
  ///
  /// In ar, this message translates to:
  /// **'تابع القراءة'**
  String get homeTileContinue;

  /// Quick tile on Home: opens the current journey, else the list of journeys.
  ///
  /// In ar, this message translates to:
  /// **'رحلة اليوم'**
  String get homeTileJourney;

  /// Quick tile on Home: opens review.
  ///
  /// In ar, this message translates to:
  /// **'المراجعة'**
  String get homeTileReview;

  /// Quick tile on Home: opens the Seerah map.
  ///
  /// In ar, this message translates to:
  /// **'الخريطة'**
  String get homeTileMap;

  /// Home link for a reader with no history to the first journey; title is its name («ابدأ من هنا»).
  ///
  /// In ar, this message translates to:
  /// **'جديد هنا؟ {title}'**
  String startHereLink(String title);

  /// Kicker of the daily portion card on Home (K1).
  ///
  /// In ar, this message translates to:
  /// **'ورد اليوم'**
  String get dailyPortionKicker;

  /// Opens today's portion.
  ///
  /// In ar, this message translates to:
  /// **'اقرأ'**
  String get dailyPortionRead;

  /// Marks today's Seerah chapter read and moves to the next.
  ///
  /// In ar, this message translates to:
  /// **'قرأتُه'**
  String get dailyPortionDone;

  /// Snack bar after marking today's chapter read, with undo.
  ///
  /// In ar, this message translates to:
  /// **'عُلّم «{title}» مقروءًا'**
  String dailyPortionMarked(String title);

  /// Evening reminder naming today's portion; minutes is the reading-time phrase.
  ///
  /// In ar, this message translates to:
  /// **'ورد اليوم: {title}، {minutes}'**
  String reminderPortionBody(String title, String minutes);

  /// Kicker when today's plan has more than one chapter: which one this is.
  ///
  /// In ar, this message translates to:
  /// **'ورد اليوم: {n} من {total}'**
  String dailyPortionOf(String n, String total);

  /// Title once today's planned chapters are read.
  ///
  /// In ar, this message translates to:
  /// **'تمّ ورد اليوم'**
  String get dailyPortionComplete;

  /// Tomorrow's chapter, under the completed card.
  ///
  /// In ar, this message translates to:
  /// **'وغدًا: {title}'**
  String dailyPortionTomorrow(String title);

  /// Optional: read tomorrow's chapter today.
  ///
  /// In ar, this message translates to:
  /// **'اقرأه الآن'**
  String get dailyPortionReadAhead;

  /// After a missed day: chapters the plan expected and not yet read. Neutral wording, no guilt.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =1{بقي من الأيام الماضية فصل واحد.} =2{بقي من الأيام الماضية فصلان.} few{بقي من الأيام الماضية {n} فصول.} other{بقي من الأيام الماضية {n} فصلًا.}}'**
  String dailyPortionBehind(int count, String n);

  /// After a missed day: restart the plan from today, nothing owed. The default.
  ///
  /// In ar, this message translates to:
  /// **'تابع من حيث توقفت'**
  String get planContinueFromHere;

  /// After a missed day: one extra chapter a day until caught up.
  ///
  /// In ar, this message translates to:
  /// **'تدارك تدريجيًا'**
  String get planCatchUp;

  /// Settings: the reading plan.
  ///
  /// In ar, this message translates to:
  /// **'الورد اليومي من السيرة'**
  String get planTitle;

  /// Settings: no reading plan.
  ///
  /// In ar, this message translates to:
  /// **'بلا خطة'**
  String get planNone;

  /// Settings: a pace choice, chapters a day.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =1{فصل} =2{فصلان} few{{n} فصول} other{{n} فصلًا}}'**
  String planPace(int count, String n);

  /// Settings: what the plan does.
  ///
  /// In ar, this message translates to:
  /// **'عدد فصول السيرة في اليوم. إن فات يوم، تختار أن تتابع من حيث توقفت أو أن تتدارك تدريجيًا.'**
  String get planNote;

  /// Source sheet: the edition a page or volume locator refers to (review F19).
  ///
  /// In ar, this message translates to:
  /// **'الطبعة: {edition}'**
  String citationEdition(String edition);

  /// Source sheet: the numbering scheme a hadith number refers to.
  ///
  /// In ar, this message translates to:
  /// **'الترقيم: {scheme}'**
  String citationNumbering(String scheme);

  /// Reader: legend at the top of a passage that has reported claims; label is "رواية تاريخية", explanation its meaning (review F10).
  ///
  /// In ar, this message translates to:
  /// **'{label}: {explanation}'**
  String readerLegendReported(String label, String explanation);

  /// One note above a list whose items carry the compact draft mark (review F09).
  ///
  /// In ar, this message translates to:
  /// **'تدل هذه العلامة على ما لم يعتمده المراجع المختص بعد. تفاصيل المنهج في «عن التطبيق».'**
  String get listStatusNote;

  /// Directory row: the biography is a short introduction, to be deepened (review F07, C1).
  ///
  /// In ar, this message translates to:
  /// **'تعريف موجز'**
  String get depthBrief;

  /// Directory: heading over companions in no category.
  ///
  /// In ar, this message translates to:
  /// **'صحابة آخرون'**
  String get directoryOthers;

  /// About: credits for every bundled third-party resource (review K10).
  ///
  /// In ar, this message translates to:
  /// **'شكر وإسناد'**
  String get aboutCreditsTitle;

  /// About credits: the Qur'an text (Tanzil, CC BY 3.0).
  ///
  /// In ar, this message translates to:
  /// **'الآيات بالرسم العثماني من مشروع تنزيل (tanzil.net)، منقولة كما هي دون تغيير، برخصة المشاع الإبداعي: نسب المصنَّف ٣٫٠. نص الترخيص كاملًا في صفحة المصادر.'**
  String get aboutCreditQuranBody;

  /// About credits: heading for the bundled fonts.
  ///
  /// In ar, this message translates to:
  /// **'الخطوط'**
  String get aboutCreditFontsTitle;

  /// About credits: Amiri and Amiri Quran (OFL 1.1).
  ///
  /// In ar, this message translates to:
  /// **'خط الأميري (Amiri)، من تصميم خالد حسني، لاسم «صُحبة» في الشعار وللرموز القليلة التي لا يتضمنها خط بلكس، وخط الأميري قرآن (Amiri Quran) لنص الآيات. برخصة الخطوط المفتوحة SIL OFL 1.1.'**
  String get aboutCreditAmiri;

  /// About credits: IBM Plex Sans Arabic (OFL 1.1).
  ///
  /// In ar, this message translates to:
  /// **'خط بلكس العربي (IBM Plex Sans Arabic) من شركة IBM، صمّمه مايك أبينك واستوديو بولد مندي مع خاجاك أبيليان ووائل مرقص، لكل نصوص التطبيق: القراءة والواجهة. برخصة الخطوط المفتوحة SIL OFL 1.1.'**
  String get aboutCreditPlex;

  /// About credits: button opening the sources page, where the full Tanzil notice is.
  ///
  /// In ar, this message translates to:
  /// **'المصادر'**
  String get aboutCreditSources;

  /// Search, before anything is typed: suggested queries separated by "، "; each must find something in the content.
  ///
  /// In ar, this message translates to:
  /// **'الهجرة، أبو بكر، بدر، خديجة'**
  String get searchSuggestions;

  /// Search with no results: a tip.
  ///
  /// In ar, this message translates to:
  /// **'جرّب كلمة واحدة، أو الاسم دون لقب أو كنية.'**
  String get searchNoResultsTip;

  /// Search with no results: opens the Companions directory.
  ///
  /// In ar, this message translates to:
  /// **'تصفّح الصحابة'**
  String get searchBrowseCompanions;

  /// Reading settings: heading over the page tone choice (review K5).
  ///
  /// In ar, this message translates to:
  /// **'لون الصفحة'**
  String get readerTone;

  /// Reading settings: the page follows the app's light or dark theme.
  ///
  /// In ar, this message translates to:
  /// **'حسب المظهر'**
  String get readerToneApp;

  /// Reading settings: a warm, light paper page for long reading.
  ///
  /// In ar, this message translates to:
  /// **'ورقي دافئ'**
  String get readerToneWarmPaper;

  /// Reader tone in the dark theme: a warm night page.
  ///
  /// In ar, this message translates to:
  /// **'ليلي دافئ'**
  String get readerToneWarmNight;

  /// Journey stepper: the one button, on the current step (review K4).
  ///
  /// In ar, this message translates to:
  /// **'تابع'**
  String get journeyStepContinue;

  /// Reading progress under 1%: never shown as zero (decision Q4).
  ///
  /// In ar, this message translates to:
  /// **'بدأتَ القراءة'**
  String get progressJustStarted;

  /// Profile: the section to resume, opened but read less than 1% of.
  ///
  /// In ar, this message translates to:
  /// **'{title}، بدأتَ القراءة'**
  String profileResumeJustStarted(String title);

  /// Profile: the next section to read, when the sections read so far are finished.
  ///
  /// In ar, this message translates to:
  /// **'التالي: {title}'**
  String profileNextDetail(String title);

  /// Continue reading: on the next passage of a work read in part, in place of a percentage.
  ///
  /// In ar, this message translates to:
  /// **'التالي'**
  String get continueNext;

  /// Quick tile on Home with nothing in progress: opens the next Seerah chapter not yet read.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ القراءة'**
  String get homeTileStart;

  /// Welcome, last page: the secondary button that opens the start-here journey, beside «ابدأ».
  ///
  /// In ar, this message translates to:
  /// **'جولة تعريفية قصيرة'**
  String get welcomeStartHereTour;

  /// About and Settings: the app version and build, e.g. "2.2.0 (4)"; digits follow the reader's choice.
  ///
  /// In ar, this message translates to:
  /// **'إصدار التطبيق: {version}'**
  String aboutVersion(String version);

  /// About: opens the licences of the open-source software and fonts in the app.
  ///
  /// In ar, this message translates to:
  /// **'تراخيص البرمجيات مفتوحة المصدر'**
  String get aboutLicenses;

  /// Starts the recorded reading of a text.
  ///
  /// In ar, this message translates to:
  /// **'استمع'**
  String get narrationListen;

  /// Resumes the recorded reading where it was left.
  ///
  /// In ar, this message translates to:
  /// **'تابع الاستماع'**
  String get narrationResume;

  /// Pauses the recorded reading.
  ///
  /// In ar, this message translates to:
  /// **'أوقف الاستماع مؤقتًا'**
  String get narrationPause;

  /// Closes the player.
  ///
  /// In ar, this message translates to:
  /// **'أغلق الاستماع'**
  String get narrationClose;

  /// Player: previous line of the text.
  ///
  /// In ar, this message translates to:
  /// **'الفقرة السابقة'**
  String get narrationPrevious;

  /// Player: next line of the text.
  ///
  /// In ar, this message translates to:
  /// **'الفقرة التالية'**
  String get narrationNext;

  /// Player: playback speed.
  ///
  /// In ar, this message translates to:
  /// **'سرعة القراءة'**
  String get narrationSpeed;

  /// The recording could not be played.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تشغيل الصوت'**
  String get narrationFailed;

  /// Player: label of the position slider.
  ///
  /// In ar, this message translates to:
  /// **'موضع الاستماع'**
  String get narrationPosition;

  /// Player: the voice is generated, and Qur'an verses are not read by it.
  ///
  /// In ar, this message translates to:
  /// **'قراءة آلية مسجّلة، ولا تُقرأ الآيات بها'**
  String get narrationVoiceNote;

  /// Player: opens the feedback sheet about the recording.
  ///
  /// In ar, this message translates to:
  /// **'أبلغ عن خطأ في القراءة'**
  String get narrationReport;

  /// Feedback: the place in a recording that is reported.
  ///
  /// In ar, this message translates to:
  /// **'التسجيل الصوتي، عند {time}'**
  String narrationReportPlace(String time);

  /// About, credits: heading for the recorded voice.
  ///
  /// In ar, this message translates to:
  /// **'القراءة الصوتية'**
  String get aboutCreditVoiceTitle;

  /// About, credits: what the recorded voice is, and that it does not read Qur'an verses.
  ///
  /// In ar, this message translates to:
  /// **'صوت آلي مولَّد بتقنية Gemini من Google، سُجّل مسبقًا ويُحفظ داخل التطبيق. يقرأ نصوص التطبيق كما هي، ولا تُقرأ به الآيات القرآنية.'**
  String get aboutCreditVoiceBody;

  /// Plays an animated film.
  ///
  /// In ar, this message translates to:
  /// **'شاهد الفيلم'**
  String get filmWatch;

  /// Opens the film on the whole screen.
  ///
  /// In ar, this message translates to:
  /// **'ملء الشاشة'**
  String get filmFullScreen;

  /// Leaves the full screen film.
  ///
  /// In ar, this message translates to:
  /// **'أغلق ملء الشاشة'**
  String get filmClose;

  /// At the end of a film: plays it again from the start.
  ///
  /// In ar, this message translates to:
  /// **'أعد المشاهدة'**
  String get filmReplay;

  /// Turns the film's captions on or off.
  ///
  /// In ar, this message translates to:
  /// **'الكلام مكتوبًا على الشاشة'**
  String get filmCaptions;

  /// On a profile: says the name aloud.
  ///
  /// In ar, this message translates to:
  /// **'استمع إلى الاسم'**
  String get narrationSayName;

  /// Home and About: heading of the film about the app.
  ///
  /// In ar, this message translates to:
  /// **'جولة في صُحبة'**
  String get overviewFilmTitle;

  /// Takes the film at the top of a page away.
  ///
  /// In ar, this message translates to:
  /// **'أخفِ الفيلم'**
  String get overviewFilmHide;

  /// Seerah page: heading of the film about the Seerah.
  ///
  /// In ar, this message translates to:
  /// **'جولة في السيرة'**
  String get seerahFilmTitle;

  /// As overviewFilm, for the Seerah.
  ///
  /// In ar, this message translates to:
  /// **'السيرة النبوية: حياة النبي محمد ﷺ من مولده إلى وفاته.\nوُلد في مكة، وعرفه قومه بالصدق والأمانة.\nوفي غار حراء نزل عليه الوحي، فدعا إلى الله وصبر على الأذى.\nثم هاجر إلى المدينة، فبنى المسجد وآخى بين المهاجرين والأنصار.\nثم فتح مكة، وحجّ بالناس حجة الوداع.\nاقرأ فصولها بالترتيب، أو ابدأ بما تشاء.'**
  String get seerahFilm;

  /// Companions page: heading of the film about the Companions.
  ///
  /// In ar, this message translates to:
  /// **'جولة مع الصحابة'**
  String get companionsFilmTitle;

  /// As overviewFilm, for the Companions.
  ///
  /// In ar, this message translates to:
  /// **'الصحابة: من لقي النبي ﷺ مؤمنًا به ومات على الإسلام.\nمنهم المهاجرون الذين تركوا ديارهم، والأنصار الذين آووا ونصروا.\nومنهم الخلفاء الراشدون، والعشرة المبشرون بالجنة، وأمهات المؤمنين.\nحفظوا القرآن، ورووا الحديث، وحملوا الدين إلى الناس.\nاختر اسمًا لتعرف سيرته: اقرأ، أو استمع، أو شاهد.'**
  String get companionsFilm;

  /// Prophets page: heading of the film about the prophets.
  ///
  /// In ar, this message translates to:
  /// **'جولة مع الأنبياء'**
  String get prophetsFilmTitle;

  /// As overviewFilm, for the prophets.
  ///
  /// In ar, this message translates to:
  /// **'قصص الأنبياء: أخبارهم كما جاءت في القرآن والحديث الصحيح.\nسمّى الله منهم في القرآن خمسة وعشرين، أولهم آدم عليه السلام، وآخرهم محمد ﷺ.\nودعوتهم واحدة: أن يعبد الناس الله وحده.\nنجّى الله نوحًا عليه السلام ومن آمن معه في السفينة.\nوسلّم إبراهيم عليه السلام من النار.\nوشقّ البحر لموسى عليه السلام وقومه.\nاقرأ قصصهم بالترتيب، أو استمع، أو شاهد.'**
  String get prophetsFilm;

  /// What the film about the app says, a line for each picture. It is recorded: see tool/narration/render_narration.py.
  ///
  /// In ar, this message translates to:
  /// **'صُحبة: السيرة النبوية وسِيَر الصحابة في تطبيق واحد.\nاقرأ السيرة فصلًا فصلًا، من مكة إلى المدينة.\nوتعرّف على حياة الصحابة والصحابيات.\nاقرأ، أو استمع، أو شاهد فيلمًا قصيرًا.\nومع أهلك حكايات تجتمعون عليها.\nمجانًا، بلا إعلانات، وبلا حاجة إلى الإنترنت.\nأهلًا بك في صُحبة.'**
  String get overviewFilm;

  /// Bottom-bar destination for the prophets' stories (2.5), in place of «مكتبتي».
  ///
  /// In ar, this message translates to:
  /// **'الأنبياء'**
  String get tabProphets;

  /// No description provided for @prophetsSectionName.
  ///
  /// In ar, this message translates to:
  /// **'قصص الأنبياء'**
  String get prophetsSectionName;

  /// No description provided for @prophetsUnavailableTitle.
  ///
  /// In ar, this message translates to:
  /// **'قصص الأنبياء قيد الإعداد'**
  String get prophetsUnavailableTitle;

  /// No description provided for @prophetsUnavailableMessage.
  ///
  /// In ar, this message translates to:
  /// **'تُنشر قصص الأنبياء هنا بعد مراجعتها. وإلى ذلك الحين، ابدأ بالسيرة النبوية.'**
  String get prophetsUnavailableMessage;

  /// No description provided for @prophetsChainKicker.
  ///
  /// In ar, this message translates to:
  /// **'من آدم إلى محمد ﷺ'**
  String get prophetsChainKicker;

  /// No description provided for @prophetsChainTitle.
  ///
  /// In ar, this message translates to:
  /// **'سلسلة الأنبياء'**
  String get prophetsChainTitle;

  /// No description provided for @prophetsChainNote.
  ///
  /// In ar, this message translates to:
  /// **'على الترتيب الشائع في كتب قصص الأنبياء، وما لم يثبت موضعه منه مبيَّن في رسم السلسلة.'**
  String get prophetsChainNote;

  /// No description provided for @prophetsVisualsKicker.
  ///
  /// In ar, this message translates to:
  /// **'رسوم توضيحية'**
  String get prophetsVisualsKicker;

  /// No description provided for @prophetsVisualsTitle.
  ///
  /// In ar, this message translates to:
  /// **'بالرسم'**
  String get prophetsVisualsTitle;

  /// No description provided for @prophetsMethodTitle.
  ///
  /// In ar, this message translates to:
  /// **'كيف كُتبت هذه القصص'**
  String get prophetsMethodTitle;

  /// How many prophets this build tells; n is formatted.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =1{نبي واحد في هذا الإصدار} =2{نبيّان في هذا الإصدار} few{{n} أنبياء في هذا الإصدار} other{{n} نبيًّا في هذا الإصدار}}'**
  String prophetsCount(int count, String n);

  /// No description provided for @prophetsStart.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ القصص'**
  String get prophetsStart;

  /// No description provided for @homeProphetKicker.
  ///
  /// In ar, this message translates to:
  /// **'نبي اليوم'**
  String get homeProphetKicker;

  /// No description provided for @homeProphetTitle.
  ///
  /// In ar, this message translates to:
  /// **'من قصص الأنبياء'**
  String get homeProphetTitle;

  /// No description provided for @homeReadProphet.
  ///
  /// In ar, this message translates to:
  /// **'اقرأ قصته'**
  String get homeReadProphet;

  /// No description provided for @homeAllProphets.
  ///
  /// In ar, this message translates to:
  /// **'كل الأنبياء'**
  String get homeAllProphets;

  /// Passages in a prophet's story; n is formatted.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =1{مقطع واحد} =2{مقطعان} few{{n} مقاطع} other{{n} مقطعًا}}'**
  String prophetPassages(int count, String n);

  /// No description provided for @prophetSentTo.
  ///
  /// In ar, this message translates to:
  /// **'أُرسل إلى {people}'**
  String prophetSentTo(String people);

  /// No description provided for @prophetPassagesRead.
  ///
  /// In ar, this message translates to:
  /// **'قرأت {done} من {total}'**
  String prophetPassagesRead(String done, String total);

  /// No description provided for @prophetsSealKicker.
  ///
  /// In ar, this message translates to:
  /// **'خاتم النبيين'**
  String get prophetsSealKicker;

  /// No description provided for @prophetsSealTitle.
  ///
  /// In ar, this message translates to:
  /// **'محمد رسول الله ﷺ'**
  String get prophetsSealTitle;

  /// No description provided for @prophetsSealBody.
  ///
  /// In ar, this message translates to:
  /// **'سيرته ﷺ في قسم السيرة النبوية.'**
  String get prophetsSealBody;

  /// No description provided for @prophetNotFound.
  ///
  /// In ar, this message translates to:
  /// **'هذا النبي غير موجود في هذا الإصدار.'**
  String get prophetNotFound;

  /// A prophet's place in the section's order.
  ///
  /// In ar, this message translates to:
  /// **'{n} من {total}'**
  String prophetNumber(String n, String total);

  /// No description provided for @prophetSurahs.
  ///
  /// In ar, this message translates to:
  /// **'سور ذُكرت فيها قصته'**
  String get prophetSurahs;

  /// No description provided for @surahName.
  ///
  /// In ar, this message translates to:
  /// **'سورة {name}'**
  String surahName(String name);

  /// No description provided for @prophetContinue.
  ///
  /// In ar, this message translates to:
  /// **'تابع: {title}'**
  String prophetContinue(String title);

  /// No description provided for @prophetStart.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ القصة'**
  String get prophetStart;

  /// No description provided for @prophetPassagesTitle.
  ///
  /// In ar, this message translates to:
  /// **'القصة مقطعًا مقطعًا'**
  String get prophetPassagesTitle;

  /// No description provided for @prophetPrevious.
  ///
  /// In ar, this message translates to:
  /// **'النبي السابق'**
  String get prophetPrevious;

  /// No description provided for @prophetNext.
  ///
  /// In ar, this message translates to:
  /// **'النبي التالي'**
  String get prophetNext;

  /// No description provided for @prophetSectionNotFound.
  ///
  /// In ar, this message translates to:
  /// **'هذا المقطع غير موجود.'**
  String get prophetSectionNotFound;

  /// No description provided for @prophetSectionOf.
  ///
  /// In ar, this message translates to:
  /// **'{name}، المقطع {n} من {total}'**
  String prophetSectionOf(String name, String n, String total);

  /// No description provided for @prophetPreviousPassage.
  ///
  /// In ar, this message translates to:
  /// **'المقطع السابق'**
  String get prophetPreviousPassage;

  /// No description provided for @prophetNextPassage.
  ///
  /// In ar, this message translates to:
  /// **'المقطع التالي'**
  String get prophetNextPassage;

  /// No description provided for @savedProphets.
  ///
  /// In ar, this message translates to:
  /// **'الأنبياء'**
  String get savedProphets;

  /// No description provided for @savedProphetSections.
  ///
  /// In ar, this message translates to:
  /// **'من قصص الأنبياء'**
  String get savedProphetSections;

  /// No description provided for @settingsLibrarySubtitle.
  ///
  /// In ar, this message translates to:
  /// **'المحفوظات، ومتابعة القراءة، والرحلات، والمراجعة، وسجل القراءة'**
  String get settingsLibrarySubtitle;

  /// No description provided for @searchKindProphets.
  ///
  /// In ar, this message translates to:
  /// **'قصص الأنبياء'**
  String get searchKindProphets;

  /// Home card, the last days before Ramadan: title.
  ///
  /// In ar, this message translates to:
  /// **'رمضان على الأبواب'**
  String get ramadanApproachingTitle;

  /// Home card before Ramadan: days left; count drives the plural, days is the formatted number.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =1{بقي يوم واحد} =2{بقي يومان} few{بقيت {days} أيام} other{بقي {days} يومًا}} بتقويم أم القرى'**
  String ramadanDaysToGo(int count, String days);

  /// Home card before Ramadan: body.
  ///
  /// In ar, this message translates to:
  /// **'صُحبة معك فيه بقصص ما كان في رمضان من السيرة.'**
  String get ramadanApproachingBody;

  /// Home card in Ramadan: today's date.
  ///
  /// In ar, this message translates to:
  /// **'اليوم {day} من رمضان {year}'**
  String ramadanDay(String day, String year);

  /// Home card in Ramadan: title.
  ///
  /// In ar, this message translates to:
  /// **'رمضان كريم'**
  String get ramadanTitle;

  /// Home card in Ramadan: body; the start of revelation is in the chapter it links to, Badr and the conquest in this month's events.
  ///
  /// In ar, this message translates to:
  /// **'فيه بدأ نزول القرآن، وفيه كانت غزوة بدر وفتح مكة.'**
  String get ramadanBody;

  /// Home card, the last ten nights: title.
  ///
  /// In ar, this message translates to:
  /// **'العشر الأواخر'**
  String get ramadanLastTenTitle;

  /// Home card, the last ten nights: body, from the worship topic it links to.
  ///
  /// In ar, this message translates to:
  /// **'كان النبي ﷺ يعتكف فيها، ويجتهد فيها ما لا يجتهد في غيرها.'**
  String get ramadanLastTenBody;

  /// Home card on Eid: today's date.
  ///
  /// In ar, this message translates to:
  /// **'{day} شوّال {year}'**
  String eidDay(String day, String year);

  /// Home card on Eid: title.
  ///
  /// In ar, this message translates to:
  /// **'عيد مبارك'**
  String get eidTitle;

  /// Home card on Eid: body, from the chapter it links to (Anas's hadith).
  ///
  /// In ar, this message translates to:
  /// **'تقبّل الله منا ومنكم. وكان لأهل المدينة يومان يلعبون فيهما، فأبدلهم الله بهما الفطر والأضحى.'**
  String get eidBody;

  /// Home card: opens the passage its words come from.
  ///
  /// In ar, this message translates to:
  /// **'اقرأ في السيرة'**
  String get ramadanReadSource;

  /// Home card: moves to this month's events on Home.
  ///
  /// In ar, this message translates to:
  /// **'قصص هذا الشهر'**
  String get ramadanMonthStories;

  /// Home card: hides it until next year's Ramadan.
  ///
  /// In ar, this message translates to:
  /// **'أخفِ حتى العام القادم'**
  String get ramadanHide;

  /// Home card: turns on the Ramadan and Eid notifications.
  ///
  /// In ar, this message translates to:
  /// **'{phase, select, approaching{نبّهني عند دخول رمضان} ramadan{نبّهني بالعشر الأواخر والعيد} lastTen{نبّهني بالعيد} other{نبّهني}}'**
  String ramadanNotifyMe(String phase);

  /// Snack bar after the Ramadan and Eid notifications are turned on.
  ///
  /// In ar, this message translates to:
  /// **'سيصلك تنبيه عند دخول رمضان، وليلة العشر الأواخر، وصباح العيد.'**
  String get ramadanNotifyOn;

  /// Reminder settings: switch for the yearly Ramadan and Eid notifications.
  ///
  /// In ar, this message translates to:
  /// **'رمضان والعيد'**
  String get seasonSwitch;

  /// Reminder settings: what the Ramadan and Eid notifications are.
  ///
  /// In ar, this message translates to:
  /// **'تنبيه عند دخول رمضان، وليلة العشر الأواخر، وصباح العيد، بتقويم أم القرى.'**
  String get seasonSwitchNote;

  /// Notification on the first day of Ramadan: title.
  ///
  /// In ar, this message translates to:
  /// **'رمضان كريم'**
  String get seasonRamadanTitle;

  /// Notification on the first day of Ramadan: body.
  ///
  /// In ar, this message translates to:
  /// **'أهلًا بشهر القرآن. اقرأ في صُحبة ما كان في رمضان من السيرة.'**
  String get seasonRamadanBody;

  /// Notification on the eve of the last ten nights: title.
  ///
  /// In ar, this message translates to:
  /// **'العشر الأواخر'**
  String get seasonLastTenTitle;

  /// Notification on the eve of the last ten nights: body.
  ///
  /// In ar, this message translates to:
  /// **'من الليلة تبدأ العشر الأواخر، وكان النبي ﷺ يجتهد فيها ما لا يجتهد في غيرها.'**
  String get seasonLastTenBody;

  /// Notification on the morning of Eid: title.
  ///
  /// In ar, this message translates to:
  /// **'عيد مبارك'**
  String get seasonEidTitle;

  /// Notification on the morning of Eid: body.
  ///
  /// In ar, this message translates to:
  /// **'تقبّل الله منا ومنكم، وكل عام وأنتم بخير.'**
  String get seasonEidBody;

  /// Android notification channel name for the Ramadan and Eid notifications.
  ///
  /// In ar, this message translates to:
  /// **'رمضان والعيد'**
  String get seasonChannel;

  /// Android notification channel description.
  ///
  /// In ar, this message translates to:
  /// **'تنبيه عند دخول رمضان والعشر الأواخر والعيد.'**
  String get seasonChannelDescription;

  /// Update page: line above the title.
  ///
  /// In ar, this message translates to:
  /// **'تحديث متاح'**
  String get updateKicker;

  /// Update page: title.
  ///
  /// In ar, this message translates to:
  /// **'إصدار جديد من صُحبة'**
  String get updateTitle;

  /// Update page: what updating brings, and what it keeps.
  ///
  /// In ar, this message translates to:
  /// **'نُشر إصدار أحدث من الذي على جهازك. حدّث التطبيق لتصلك آخر الإضافات والإصلاحات.\n\nوتبقى محفوظاتك ومواضع قراءتك كما هي.'**
  String get updateBody;

  /// Update page button, and the line under the update row in Settings; store is Google Play or App Store.
  ///
  /// In ar, this message translates to:
  /// **'حدّث من {store}'**
  String updateFrom(String store);

  /// Update page: returns to the app without updating.
  ///
  /// In ar, this message translates to:
  /// **'لاحقًا'**
  String get updateLater;

  /// Update page: the store's page could not be opened.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر فتح المتجر. افتحه بنفسك وابحث عن «صُحبة».'**
  String get updateOpenFailed;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
