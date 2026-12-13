import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:suhba/core/analytics/analytics_service.dart';
import 'package:suhba/core/design_system/tokens/spacing.dart';
import 'package:suhba/core/l10n/generated/app_localizations.dart';
import 'package:suhba/core/storage/settings_store.dart';
import 'package:suhba/features/films/presentation/film_view.dart';
import 'package:suhba/features/narration/domain/narration.dart';
import 'package:suhba/features/narration/presentation/narration_button.dart';
import 'package:suhba/features/narration/presentation/narration_controller.dart';

/// The films about the app and its sections.
enum AppFilm {
  overview(SettingsKeys.overviewHidden),
  seerah(SettingsKeys.seerahFilmHidden),
  companions(SettingsKeys.companionsFilmHidden),
  prophets(SettingsKeys.prophetsFilmHidden);

  const AppFilm(this.hiddenKey);

  final String hiddenKey;

  String get trackId => 'app/$name';

  String title(AppLocalizations l10n) => switch (this) {
    overview => l10n.overviewFilmTitle,
    seerah => l10n.seerahFilmTitle,
    companions => l10n.companionsFilmTitle,
    prophets => l10n.prophetsFilmTitle,
  };

  String _text(AppLocalizations l10n) => switch (this) {
    overview => l10n.overviewFilm,
    seerah => l10n.seerahFilm,
    companions => l10n.companionsFilm,
    prophets => l10n.prophetsFilm,
  };
}

class AppFilmView extends StatelessWidget {
  const AppFilmView(this.film, {super.key});
  final AppFilm film;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return WatchOrListen(
      trackId: film.trackId,
      title: film.title(l10n),
      subtitle: l10n.appTitle,
      lines: {
        for (final (i, line) in film._text(l10n).split('\n').indexed)
          'line.$i': line,
      },
    );
  }
}

/// [film] at the top of its page. Hidden, it leaves one line that brings it
/// back.
class AppFilmCard extends ConsumerStatefulWidget {
  const AppFilmCard(this.film, {super.key});
  final AppFilm film;

  @override
  ConsumerState<AppFilmCard> createState() => _AppFilmCardState();
}

class _AppFilmCardState extends ConsumerState<AppFilmCard> {
  late final AppFilm _film = widget.film;
  late bool _hidden =
      ref.read(settingsStoreProvider).getString(_film.hiddenKey) == 'true';

  void _setHidden(bool hidden) {
    unawaited(
      ref.read(settingsStoreProvider).setString(_film.hiddenKey, '$hidden'),
    );
    setState(() => _hidden = hidden);
  }

  void _hide() {
    if (ref.read(narrationProvider)?.track.id == _film.trackId) {
      ref.read(narrationProvider.notifier).close();
    }
    _setHidden(true);
  }

  /// Brings the film back, playing: "watch" was what was tapped.
  void _watch(NarrationTrack track) {
    _setHidden(false);
    final l10n = AppLocalizations.of(context);
    unawaited(
      startNarration(
        context,
        ref,
        track,
        title: _film.title(l10n),
        subtitle: l10n.appTitle,
        event: AnalyticsEvents.filmStarted,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final track = ref.watch(narrationIndexProvider).value?[_film.trackId];
    if (track == null) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    if (_hidden) {
      return Align(
        alignment: AlignmentDirectional.centerStart,
        child: TextButton.icon(
          onPressed: () => _watch(track),
          icon: const Icon(Icons.play_circle_outline),
          label: Text(l10n.filmWatch),
        ),
      );
    }
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.xs),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(
                    _film.title(l10n),
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
              ),
              IconButton(
                tooltip: l10n.overviewFilmHide,
                onPressed: _hide,
                icon: const Icon(Icons.close),
              ),
            ],
          ),
          AppFilmView(_film),
          const SizedBox(height: AppSpacing.md),
        ],
      ),
    );
  }
}
