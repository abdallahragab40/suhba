import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:suhba/app/router/routes.dart';
import 'package:suhba/core/design_system/tokens/app_icons.dart';
import 'package:suhba/core/design_system/tokens/spacing.dart';
import 'package:suhba/core/design_system/tokens/suhba_colors.dart';
import 'package:suhba/core/design_system/tokens/typography.dart';
import 'package:suhba/core/design_system/widgets/draft_badge.dart';
import 'package:suhba/core/design_system/widgets/empty_state.dart';
import 'package:suhba/core/design_system/widgets/error_view.dart';
import 'package:suhba/core/design_system/widgets/loading_skeleton.dart';
import 'package:suhba/core/design_system/widgets/section_header.dart';
import 'package:suhba/core/domain/quran_surahs.dart';
import 'package:suhba/core/format/display_formatter.dart';
import 'package:suhba/core/l10n/generated/app_localizations.dart';
import 'package:suhba/core/result/failure.dart';
import 'package:suhba/core/text/honorifics.dart';
import 'package:suhba/features/bookmarks/domain/bookmark.dart';
import 'package:suhba/features/bookmarks/presentation/bookmark_providers.dart';
import 'package:suhba/features/companions/presentation/profile/profile_facts.dart';
import 'package:suhba/features/films/presentation/film.dart';
import 'package:suhba/features/films/presentation/film_view.dart';
import 'package:suhba/features/narration/domain/narration.dart';
import 'package:suhba/features/narration/presentation/narration_button.dart';
import 'package:suhba/features/reading_progress/domain/reading_progress.dart';
import 'package:suhba/features/reading_progress/presentation/passage_contents.dart';
import 'package:suhba/features/reading_progress/presentation/progress_providers.dart';
import 'package:suhba/features/seerah/presentation/seerah_hub_page.dart'
    show readingMinutes;
import 'package:suhba/shared/content/domain/content_block.dart';
import 'package:suhba/shared/content/domain/prophets.dart';
import 'package:suhba/shared/content/presentation/content_text.dart';
import 'package:suhba/shared/content/presentation/record_links.dart';
import 'package:suhba/shared/content/providers.dart';
import 'package:suhba/shared/visuals/presentation/infographic_view.dart';

/// One prophet, peace be upon him: his name, title and people, a short
/// summary, the surahs that tell his story, his passages in order, his
/// infographics and places, and the prophets before and after him.
class ProphetPage extends ConsumerWidget {
  const ProphetPage({required this.prophetId, super.key});

  final String prophetId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final prophet = ref.watch(prophetProvider(prophetId));
    final index = ref.watch(prophetsIndexProvider);

    Widget message(Widget body) => Scaffold(appBar: AppBar(), body: body);

    return switch ((prophet, index)) {
      (AsyncData(value: final p), AsyncData(value: final i)) => _Prophet(
        prophet: p,
        index: i,
      ),
      (AsyncError(error: NotFoundFailure()), _) => message(
        EmptyState(
          icon: AppIcons.prophets,
          title: l10n.prophetNotFound,
          action: OutlinedButton(
            onPressed: () => context.go(AppRoutes.prophets),
            child: Text(l10n.prophetsSectionName),
          ),
        ),
      ),
      (AsyncError(:final error), _) || (_, AsyncError(:final error)) => message(
        ErrorView(
          error: error,
          onRetry: () => ref
            ..invalidate(prophetProvider(prophetId))
            ..invalidate(prophetsIndexProvider),
        ),
      ),
      _ => message(
        const Padding(
          padding: EdgeInsets.all(AppSpacing.gutter),
          child: LoadingSkeleton(lines: 10),
        ),
      ),
    };
  }
}

class _Prophet extends ConsumerWidget {
  const _Prophet({required this.prophet, required this.index});

  final Prophet prophet;
  final ProphetsIndex index;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final format = DisplayFormatter.of(context);
    final colors = SuhbaColors.of(context);
    final textTheme = Theme.of(context).textTheme;
    final p = prophet;
    final name = '${p.name.of(context)} ${Honorifics.alayhiSalam}';
    final track = NarrationTrack.prophetId(p.id);
    final progress =
        ref
            .watch(workProgressProvider((ProgressTarget.prophetSection, p.id)))
            .value ??
        const <String, ReadingProgress>{};
    final at = index.prophets.indexWhere((s) => s.id == p.id);
    final previous = at > 0 ? index.prophets[at - 1] : null;
    final next = at >= 0 && at < index.prophets.length - 1
        ? index.prophets[at + 1]
        : null;
    // The passage to read next: one left part-read, else the first not
    // finished.
    final resume =
        p.sections
            .where((s) => progress[s.id]?.completed == false)
            .firstOrNull ??
        p.sections
            .where((s) => !(progress[s.id]?.completed ?? false))
            .firstOrNull ??
        p.sections.first;
    final started = progress.isNotEmpty;
    final finished = p.sections.every(
      (s) => progress[s.id]?.completed ?? false,
    );
    var section = 0;
    Widget header(String title) => Padding(
      padding: const EdgeInsetsDirectional.only(
        top: AppSpacing.xl,
        bottom: AppSpacing.sm,
      ),
      child: SectionHeader(index: ++section, title: title),
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.prophetsSectionName),
        actions: [
          BookmarkButton(target: BookmarkTarget.prophet, targetId: p.id),
        ],
      ),
      body: ListView(
        padding: const EdgeInsetsDirectional.fromSTEB(
          AppSpacing.gutter,
          AppSpacing.md,
          AppSpacing.gutter,
          AppSpacing.xxl,
        ),
        children: [
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    [
                      l10n.prophetNumber(
                        format.integer(p.number),
                        format.integer(index.prophets.length),
                      ),
                      ?p.epithet?.of(context),
                    ].join('، '),
                    style: SuhbaTextStyles.of(
                      context,
                    ).kicker.copyWith(color: colors.accentText),
                  ),
                  const SizedBox(height: AppSpacing.xxs),
                  Semantics(
                    header: true,
                    child: Text(
                      name,
                      textScaler: AppTypography.displayScaler(context),
                      style: textTheme.displaySmall,
                    ),
                  ),
                  if (p.sentTo case final to?)
                    Text(
                      l10n.prophetSentTo(to.of(context)),
                      style: textTheme.titleMedium?.copyWith(
                        color: colors.onSurfaceDim,
                      ),
                    ),
                  if (!p.review.isApproved) ...[
                    const SizedBox(height: AppSpacing.sm),
                    Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: DraftBadge(preliminary: p.review.isPreliminary),
                    ),
                  ],
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    p.summary.of(context),
                    style: SuhbaTextStyles.of(context).reading,
                  ),
                  if (p.surahs.isNotEmpty) ...[
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      l10n.prophetSurahs,
                      style: SuhbaTextStyles.of(context).kicker,
                    ),
                    const SizedBox(height: AppSpacing.xxs),
                    Wrap(
                      spacing: AppSpacing.xs,
                      runSpacing: AppSpacing.xs,
                      children: [
                        for (final s in p.surahs)
                          if (s >= 1 && s <= quranSurahs.length)
                            Chip(
                              label: Text(
                                l10n.surahName(quranSurahs[s - 1].nameAr),
                              ),
                              visualDensity: VisualDensity.compact,
                            ),
                      ],
                    ),
                  ],
                  const SizedBox(height: AppSpacing.lg),
                  FilledButton.icon(
                    onPressed: () => context.push(
                      AppRoutes.prophetSection(
                        p.id,
                        finished ? p.sections.first.id : resume.id,
                      ),
                    ),
                    icon: Icon(
                      finished
                          ? Icons.replay
                          : started
                          ? Icons.play_arrow
                          : Icons.auto_stories,
                    ),
                    label: Text(
                      finished
                          ? l10n.seerahReadAgain
                          : started
                          ? l10n.prophetContinue(resume.title.of(context))
                          : l10n.prophetStart,
                    ),
                  ),
                  if (p.overview.isNotEmpty) ...[
                    header(l10n.profileAtAGlance),
                    WatchOrListen(
                      trackId: track,
                      title: name,
                      subtitle: l10n.profileAtAGlance,
                      lines: {
                        for (final (i, line) in p.overview.indexed)
                          'overview.$i': line.text.of(context),
                      },
                    ),
                    for (final (i, f) in p.overview.indexed)
                      NarrationHighlight(
                        trackId: track,
                        group: 'overview',
                        index: i,
                        underFilm: films.containsKey(track),
                        child: OverviewLine(
                          fact: f,
                          provisional: !p.review.isApproved,
                          onOpen: () => context.push(
                            AppRoutes.prophetSection(p.id, f.sectionId),
                          ),
                        ),
                      ),
                  ],
                  header(l10n.prophetPassagesTitle),
                  for (final (i, s) in p.sections.indexed)
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: CircleAvatar(
                        radius: 16,
                        backgroundColor: Colors.transparent,
                        foregroundColor: colors.accentText,
                        child: Text(format.integer(i + 1)),
                      ),
                      title: Text(s.title.of(context)),
                      subtitle: Text(
                        l10n.storyReadingMinutes(
                          readingMinutes(proseWordCount(s.blocks)),
                          format.integer(
                            readingMinutes(proseWordCount(s.blocks)),
                          ),
                        ),
                      ),
                      trailing: PassageProgressMarker(progress: progress[s.id]),
                      onTap: () =>
                          context.push(AppRoutes.prophetSection(p.id, s.id)),
                    ),
                  if (p.visualIds.isNotEmpty) ...[
                    header(l10n.prophetsVisualsTitle),
                    for (final id in p.visualIds)
                      Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.lg),
                        child: InfographicView(visualId: id, inline: true),
                      ),
                  ],
                  if (p.placeIds.isNotEmpty) ...[
                    LinkGroupTitle(l10n.relatedPlaces),
                    PlaceChips(ids: p.placeIds),
                  ],
                  const SizedBox(height: AppSpacing.xl),
                  if (previous != null)
                    _Neighbour(label: l10n.prophetPrevious, prophet: previous),
                  if (next != null)
                    _Neighbour(label: l10n.prophetNext, prophet: next)
                  else
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.auto_stories),
                      title: Text(l10n.prophetsSealTitle),
                      subtitle: Text(l10n.prophetsSealKicker),
                      onTap: () => context.go(AppRoutes.seerah),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Neighbour extends StatelessWidget {
  const _Neighbour({required this.label, required this.prophet});

  final String label;
  final ProphetSummary prophet;

  @override
  Widget build(BuildContext context) => ListTile(
    contentPadding: EdgeInsets.zero,
    leading: const Icon(AppIcons.prophets),
    title: Text('${prophet.name.of(context)} ${Honorifics.alayhiSalam}'),
    subtitle: Text(label),
    onTap: () => context.replace(AppRoutes.prophet(prophet.id)),
  );
}
