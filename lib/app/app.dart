import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:suhba/app/opening/opening_cover.dart';
import 'package:suhba/app/reconciliation/user_data_reconciliation.dart';
import 'package:suhba/app/router/app_router.dart';
import 'package:suhba/app/router/routes.dart';
import 'package:suhba/app/router/screen_tracking.dart';
import 'package:suhba/core/design_system/theme/app_theme.dart';
import 'package:suhba/core/design_system/tokens/motion.dart';
import 'package:suhba/core/format/display_formatter.dart';
import 'package:suhba/core/l10n/generated/app_localizations.dart';
import 'package:suhba/features/app_update/presentation/update_providers.dart';
import 'package:suhba/features/rating/presentation/rating_providers.dart';
import 'package:suhba/features/reminders/presentation/reminder_providers.dart';
import 'package:suhba/features/settings/presentation/digit_style_controller.dart';
import 'package:suhba/features/settings/presentation/theme_mode_controller.dart';
import 'package:suhba/features/usage_data/presentation/usage_data_controller.dart';
import 'package:suhba/features/usage_data/presentation/usage_data_page.dart';
import 'package:suhba/features/welcome/presentation/welcome_controller.dart';
import 'package:suhba/features/welcome/presentation/welcome_page.dart';
import 'package:suhba/shared/content/presentation/glossary_links.dart';

/// The app is Arabic-first: the locale is fixed to Arabic (and so RTL)
/// whatever the device language. English strings exist for later use.
const appLocale = Locale('ar');

class SuhbaApp extends ConsumerWidget {
  const SuhbaApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Attach the listener before silent initialization can report a cold tap.
    ref.listen(reminderTapProvider, (previous, next) {
      if (next <= (previous ?? 0)) return;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!context.mounted) return;
        final router = ref.read(appRouterProvider);
        if (!router.state.uri.path.startsWith(AppRoutes.journeys)) {
          unawaited(router.push<void>(AppRoutes.journeys));
        }
      });
      WidgetsBinding.instance.ensureVisualUpdate();
    });
    // A Ramadan or Eid notification opens Home, where the season's card is.
    ref.listen(seasonTapProvider, (previous, next) {
      if (next <= (previous ?? 0)) return;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!context.mounted) return;
        ref.read(appRouterProvider).go(AppRoutes.home);
      });
      WidgetsBinding.instance.ensureVisualUpdate();
    });
    ref.listen(reminderProvider, (_, next) {});
    ref.listen(screenTrackingProvider, (_, _) {});
    final digitStyle = ref.watch(digitStyleProvider);
    final welcome = ref.watch(welcomeProvider);
    // Check saved items and positions against the content once per build
    // of the content. Listening starts it; the work happens in the provider.
    ref.listen(userDataReconciliationProvider, (_, next) {
      if (next case AsyncError(:final error, :final stackTrace)) {
        FlutterError.reportError(
          FlutterErrorDetails(
            exception: error,
            stack: stackTrace,
            library: 'user data reconciliation',
          ),
        );
      }
    });

    // After finishing a passage, a period, the Seerah or a journey, the
    // store may be asked for its rating card (see `decideRatingPrompt`).
    ref.listen(reachedAchievementsProvider, (_, next) {
      if (next != null) ref.read(ratingPrompterProvider).onReached(next);
    });

    // A newer version in the store is announced over Home only: a reader who
    // has already opened something is not interrupted, and hears of it the
    // next time the app starts.
    ref.listen(updateToAnnounceProvider, (_, next) {
      final version = next.value;
      if (version == null) return;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!context.mounted) return;
        final router = ref.read(appRouterProvider);
        if (ref.read(welcomeProvider) != WelcomeMode.hidden ||
            ref.read(askUsageDataProvider) ||
            router.state.uri.path != AppRoutes.home) {
          return;
        }
        unawaited(recordUpdateAnnounced(ref, version));
        unawaited(router.push<void>(AppRoutes.update));
      });
      WidgetsBinding.instance.ensureVisualUpdate();
    });

    return MaterialApp.router(
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      debugShowCheckedModeBanner: false,
      locale: appLocale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ref.watch(themeModeProvider),
      routerConfig: ref.watch(appRouterProvider),
      // The welcome screens, on the first launch only, cover the app until
      // they are finished or skipped; the router keeps its state beneath.
      builder: (context, child) => OpeningCover(
        child: DisplayFormatterScope(
          formatter: DisplayFormatter(AppLocalizations.of(context), digitStyle),
          child: GlossaryScope(
            matcher: ref.watch(glossaryMatcherProvider),
            child: AnimatedSwitcher(
              duration: AppMotion.resolve(context, AppMotion.long),
              child: welcome == WelcomeMode.hidden
                  ? UsageDataGate(child: child!)
                  : WelcomePage(mode: welcome),
            ),
          ),
        ),
      ),
    );
  }
}
