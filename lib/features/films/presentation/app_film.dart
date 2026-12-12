import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:suhba/core/design_system/tokens/spacing.dart';
import 'package:suhba/core/l10n/generated/app_localizations.dart';
import 'package:suhba/core/storage/settings_store.dart';
import 'package:suhba/features/films/presentation/film_view.dart';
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

/// [film] at the top of its page, until it is hidden.
class AppFilmCard extends ConsumerStatefulWidget {
  const AppFilmCard(this.film, {super.key});
  final AppFilm film;

  @override
  ConsumerState<AppFilmCard> createState() => _AppFilmCardState();
}

class _AppFilmCardState extends ConsumerState<AppFilmCard> {
  late final AppFilm _film = widget.film;
  late bool _shown =
      ref.read(settingsStoreProvider).getString(_film.hiddenKey) == null;

  void _hide() {
    unawaited(
      ref.read(settingsStoreProvider).setString(_film.hiddenKey, 'true'),
    );
    if (ref.read(narrationProvider)?.track.id == _film.trackId) {
      ref.read(narrationProvider.notifier).close();
    }
    setState(() => _shown = false);
  }

  @override
  Widget build(BuildContext context) {
    final track = ref.watch(narrationIndexProvider).value?[_film.trackId];
    if (!_shown || track == null) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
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
