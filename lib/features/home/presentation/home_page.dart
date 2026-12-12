import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:suhba/app/router/app_shell.dart';
import 'package:suhba/app/router/routes.dart';
import 'package:suhba/core/design_system/tokens/spacing.dart';
import 'package:suhba/core/design_system/tokens/suhba_colors.dart';
import 'package:suhba/core/design_system/tokens/typography.dart';
import 'package:suhba/core/design_system/widgets/companion_card.dart';
import 'package:suhba/core/design_system/widgets/draft_badge.dart';
import 'package:suhba/core/design_system/widgets/draft_banner.dart';
import 'package:suhba/core/design_system/widgets/error_view.dart';
import 'package:suhba/core/design_system/widgets/loading_skeleton.dart';
import 'package:suhba/core/design_system/widgets/section_header.dart';
import 'package:suhba/core/design_system/widgets/wordmark.dart';
import 'package:suhba/core/domain/umm_al_qura.dart';
import 'package:suhba/core/format/display_formatter.dart';
import 'package:suhba/core/l10n/generated/app_localizations.dart';
import 'package:suhba/core/text/honorifics.dart';
import 'package:suhba/core/time/local_day_provider.dart';
import 'package:suhba/features/companions/presentation/directory/directory_page.dart';
import 'package:suhba/features/films/presentation/app_film.dart';
import 'package:suhba/features/home/domain/daily_featured.dart';
import 'package:suhba/features/home/domain/this_month.dart';
import 'package:suhba/features/home/presentation/daily_portion.dart';
import 'package:suhba/features/home/presentation/quick_tiles.dart';
import 'package:suhba/features/quiz/presentation/quiz_banner.dart';
import 'package:suhba/features/ramadan/domain/ramadan_season.dart';
import 'package:suhba/features/ramadan/presentation/ramadan_card.dart';
import 'package:suhba/features/reading_progress/domain/reading_progress.dart';
import 'package:suhba/features/reading_progress/presentation/progress_providers.dart';
import 'package:suhba/features/seerah/presentation/seerah_hub_page.dart';
import 'package:suhba/features/settings/presentation/settings_storage_notice.dart';
import 'package:suhba/features/stories/presentation/story_card.dart';
import 'package:suhba/shared/content/domain/catalog.dart';
import 'package:suhba/shared/content/domain/companion.dart';
import 'package:suhba/shared/content/domain/content_block.dart';
import 'package:suhba/shared/content/domain/content_manifest.dart';
import 'package:suhba/shared/content/domain/content_target.dart';
import 'package:suhba/shared/content/domain/prophets.dart';
import 'package:suhba/shared/content/domain/seerah.dart';
import 'package:suhba/shared/content/domain/story.dart';
import 'package:suhba/shared/content/presentation/content_text.dart';
import 'package:suhba/shared/content/presentation/record_links.dart';
import 'package:suhba/shared/content/providers.dart';

/// Home (S02): in Ramadan's season its card first; the next-step card (today's journey step, due review, or the
/// most recent unfinished reading; the full list of positions is in
/// «مكتبتي») and a row of quick tiles, then a short front page: the
/// Seerah's opening scene with begin/continue; the one episode the content
/// features, on ink with its visual; what happened in the current Hijri
/// month; the companion of the day with a passage from their biography;
/// the quiz; three stories.
///
/// Each block lives in one place (review D7): the chapter list, the atlas
/// and the featured events are in the Seerah hub, the categories in the
/// Companions tab, and the full archive in Explore.
class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final manifest = ref.watch(contentManifestProvider);
    final index = ref.watch(companionIndexProvider);
    final stories = ref.watch(storyIndexProvider);
    // The Seerah is optional: a build without it still has a Home.
    final seerah = ref.watch(seerahIndexProvider);

    final Widget body;
    if (manifest.hasError || index.hasError) {
      body = ErrorView(
        error: manifest.error ?? index.error,
        onRetry: () => ref
          ..invalidate(contentManifestProvider)
          ..invalidate(companionIndexProvider),
      );
    } else if ((manifest.value, index.value) case (final m?, final i?)) {
      body = _Home(
        manifest: m,
        companions: i,
        stories: stories.value ?? const [],
        seerah: seerah.value,
        today: ref.watch(localDayProvider),
      );
    } else {
      body = const Padding(
        padding: EdgeInsets.all(AppSpacing.gutter),
        child: LoadingSkeleton(lines: 8),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Wordmark(), actions: shellActions(context)),
      body: body,
    );
  }
}

class _Home extends ConsumerWidget {
  const _Home({
    required this.manifest,
    required this.companions,
    required this.stories,
    required this.seerah,
    required this.today,
  });

  final ContentManifest manifest;
  final List<CompanionSummary> companions;
  final List<StorySummary> stories;
  final SeerahIndex? seerah;
  final DateTime today;

  /// The month's events, which the Ramadan card's button moves to.
  static final _thisMonthKey = GlobalKey(debugLabel: 'thisMonth');

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final season = ramadanSeasonOn(today);
    final showSeason =
        season != null && ref.watch(ramadanHiddenProvider) != season.year;
    final featured = featuredFor(today, companions, channel: manifest.channel);
    final prophet = prophetOfTheDay(
      today,
      ref.watch(prophetsIndexProvider).value?.prophets ?? const [],
      channel: manifest.channel,
    );
    final hijri = UmmAlQuraDate.fromGregorian(today);
    final thisMonth = hijri == null
        ? const <HistoricalEvent>[]
        : eventsInHijriMonth(
            hijri.month,
            (ref.watch(eventsProvider).value ?? const {}).values,
          );
    final monthName = hijri == null
        ? null
        : l10n.hijriMonthName('${hijri.month}');
    final format = DisplayFormatter.of(context);
    final progress =
        ref
            .watch(
              workProgressProvider((
                ProgressTarget.seerahChapter,
                seerahParentId,
              )),
            )
            .value ??
        const <String, ReadingProgress>{};
    final seerah = this.seerah;
    final feature = seerah?.collection.feature;
    final featureChapter = feature == null
        ? null
        : seerah!.chapters.where((c) => c.id == feature.chapterId).firstOrNull;
    var index = 0;
    Widget header(String kicker, String title, {String? note}) => Padding(
      padding: const EdgeInsetsDirectional.only(
        top: AppSpacing.xl,
        bottom: AppSpacing.sm,
      ),
      child: SectionHeader(
        index: ++index,
        kicker: kicker,
        title: title,
        note: note,
      ),
    );
    Widget paper(List<Widget> children) => Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.gutter),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 760),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: children,
          ),
        ),
      ),
    );

    // Laid out in full rather than lazily: the page is finite, and its
    // sections (visuals, excerpts) must not reload and shift as they
    // scroll back into view.
    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: AppSpacing.xxl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // The draft notice comes first, before anything it applies to.
          if (manifest.isDraft)
            paper([const SizedBox(height: AppSpacing.md), const DraftBanner()]),
          paper([
            const SettingsStorageNotice(),
            if (showSeason)
              RamadanCard(
                season: season,
                source: switch (seerah?.collection.seasonSources[season
                    .phase
                    .name]) {
                  SeerahPassageLink(chapterId: final id?) =>
                    AppRoutes.seerahChapter(id),
                  SeerahPassageLink(topicId: final id?) =>
                    AppRoutes.seerahTopic(id),
                  _ => null,
                },
                onMonthStories:
                    thisMonth.isEmpty ||
                        season.phase == RamadanPhase.approaching
                    ? null
                    : () {
                        final at = _thisMonthKey.currentContext;
                        if (at == null) return;
                        unawaited(
                          Scrollable.ensureVisible(
                            at,
                            duration: const Duration(milliseconds: 450),
                            curve: Curves.easeOutCubic,
                            alignment: 0.02,
                          ),
                        );
                      },
              ),
            const AppFilmCard(AppFilm.overview),
            const DailyPortionCard(),
            QuickTiles(seerah: seerah),
            const StartHereLink(),
            const SizedBox(height: AppSpacing.lg),
          ]),
          if (seerah != null)
            SeerahOpening(index: seerah, progress: progress, compact: true),
          paper([
            // One compact card: the episode's own steps and map are a tap
            // away, in its chapter, and no longer stretch Home.
            if ((feature, featureChapter) case (final f?, final c?)) ...[
              const SizedBox(height: AppSpacing.lg),
              _FeaturedEpisode(feature: f, chapter: c),
            ],
            // Only in a month the sources date something to.
            if ((hijri, monthName) case (
              final h?,
              final month?,
            ) when thisMonth.isNotEmpty) ...[
              KeyedSubtree(
                key: _thisMonthKey,
                child: header(
                  l10n.homeThisMonthKicker,
                  l10n.homeThisMonthTitle(month),
                  note: l10n.homeThisMonthNote(
                    format.integer(h.day),
                    month,
                    format.integer(h.year),
                  ),
                ),
              ),
              for (final e in thisMonth) EventRow(event: e),
            ],
            if (featured != null) ...[
              header(
                l10n.homeFeaturedKicker(featured.gender.name),
                l10n.homeDiscoverTitle(featured.gender.name),
              ),
              _FeaturedCompanion(companion: featured),
            ],
            if (prophet != null) ...[
              header(l10n.homeProphetKicker, l10n.homeProphetTitle),
              _ProphetOfTheDay(prophet: prophet),
            ],
            const SizedBox(height: AppSpacing.xl),
            const QuizBanner(),

            if (stories.isNotEmpty) ...[
              header(l10n.homeStoriesKicker, l10n.homeStoriesTitle),
              // A taste, not the catalog: Explore lists them all.
              for (final s in stories.take(homeStoryCount)) StoryCard(story: s),
              if (stories.length > homeStoryCount)
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: TextButton.icon(
                    onPressed: () =>
                        context.go('${AppRoutes.explore}?show=stories'),
                    icon: const Icon(Icons.arrow_forward),
                    label: Text(l10n.homeAllStories),
                  ),
                ),
            ],
            const SizedBox(height: AppSpacing.md),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: TextButton.icon(
                onPressed: () => context.push(AppRoutes.sourcesDirectory),
                icon: const Icon(Icons.menu_book_outlined),
                label: Text(l10n.seerahAllSources),
              ),
            ),
          ]),
        ],
      ),
    );
  }
}

/// How many stories Home shows before linking to the full list.
const homeStoryCount = 3;

/// The one episode the content features (`feature` in `seerah.json`): a
/// card with what it is about, a way into its chapter, and its visual.
class _FeaturedEpisode extends StatelessWidget {
  const _FeaturedEpisode({required this.feature, required this.chapter});

  final SeerahFeature feature;
  final SeerahChapterSummary chapter;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = SuhbaColors.of(context);
    final textTheme = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.auto_awesome, size: 18, color: colors.accentText),
                const SizedBox(width: AppSpacing.xxs),
                Expanded(
                  child: Text(
                    l10n.seerahFeatureKicker,
                    style: SuhbaTextStyles.of(context).kicker,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xxs),
            Semantics(
              header: true,
              child: Text(
                chapter.title.of(context),
                style: textTheme.titleLarge,
              ),
            ),
            const SizedBox(height: AppSpacing.xxs),
            Text(
              chapter.abstract.of(context),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: textTheme.bodyMedium?.copyWith(color: colors.onSurfaceDim),
            ),
            const SizedBox(height: AppSpacing.sm),
            Wrap(
              spacing: AppSpacing.xs,
              runSpacing: AppSpacing.xxs,
              children: [
                FilledButton.tonalIcon(
                  onPressed: () =>
                      context.push(AppRoutes.seerahChapter(chapter.id)),
                  icon: const Icon(Icons.auto_stories),
                  label: Text(l10n.seerahFeatureRead),
                ),
                TextButton.icon(
                  onPressed: () =>
                      context.push(AppRoutes.visual(feature.visualId)),
                  icon: const Icon(Icons.schema_outlined),
                  label: Text(l10n.visualPageTitle),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// The companion of the day, with the opening of their written biography
/// when there is one, so Home shows real narrative rather than a label.
class _FeaturedCompanion extends ConsumerWidget {
  const _FeaturedCompanion({required this.companion});

  final CompanionSummary companion;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final colors = SuhbaColors.of(context);
    final c = companion;
    final full = ref.watch(companionProvider(c.id)).value;
    final excerpt = full == null
        ? null
        : [
            for (final s in full.sections)
              for (final b in s.blocks)
                if (b case ParagraphBlock(:final text)) text.of(context),
          ].take(2).join(' ');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // The review badge on its own line, as on the other cards: beside
        // the name it does not fit at large text sizes.
        if (!c.review.isApproved) ...[
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: DraftBadge(preliminary: c.review.isPreliminary),
          ),
          const SizedBox(height: AppSpacing.xs),
        ],
        // Its own tag: the directory, alive in its own tab, may show the
        // same companion at the same time.
        Hero(
          tag: 'home-${DirectoryPage.heroTag(c.id)}',
          child: Material(
            type: MaterialType.transparency,
            child: Text(
              c.name.of(context),
              style: CompanionCard.nameStyle(context),
            ),
          ),
        ),
        const SizedBox(height: CompanionCard.nameGap),
        Text(
          companionHonorific(c.gender),
          style: SuhbaTextStyles.of(context).kicker,
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          c.summary.of(context),
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        if (excerpt != null && excerpt.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.sm),
          DecoratedBox(
            decoration: BoxDecoration(
              border: BorderDirectional(
                start: BorderSide(color: colors.accent, width: 3),
              ),
            ),
            child: Padding(
              padding: const EdgeInsetsDirectional.only(start: AppSpacing.sm),
              child: Text(
                excerpt,
                maxLines: 5,
                overflow: TextOverflow.ellipsis,
                style: SuhbaTextStyles.of(context).reading,
              ),
            ),
          ),
        ],
        const SizedBox(height: AppSpacing.md),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: FilledButton(
            onPressed: () => context.push(AppRoutes.companion(c.id)),
            child: Text(l10n.homeReadBiography(c.gender.name)),
          ),
        ),
      ],
    );
  }
}

/// «نبي اليوم»: his epithet, name, people and summary, a way into his story
/// and to all the prophets.
class _ProphetOfTheDay extends StatelessWidget {
  const _ProphetOfTheDay({required this.prophet});

  final ProphetSummary prophet;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = SuhbaColors.of(context);
    final textTheme = Theme.of(context).textTheme;
    final p = prophet;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (!p.review.isApproved) ...[
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: DraftBadge(preliminary: p.review.isPreliminary),
          ),
          const SizedBox(height: AppSpacing.xs),
        ],
        if (p.epithet case final e?)
          Text(
            e.of(context),
            style: SuhbaTextStyles.of(
              context,
            ).kicker.copyWith(color: colors.accentText),
          ),
        Text(
          '${p.name.of(context)} ${Honorifics.alayhiSalam}',
          style: CompanionCard.nameStyle(context),
        ),
        if (p.sentTo case final to?)
          Text(
            l10n.prophetSentTo(to.of(context)),
            style: textTheme.bodyMedium?.copyWith(color: colors.onSurfaceDim),
          ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          p.summary.of(context),
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
          style: textTheme.bodyLarge,
        ),
        const SizedBox(height: AppSpacing.md),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.xs,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            FilledButton(
              onPressed: () => context.push(AppRoutes.prophet(p.id)),
              child: Text(l10n.homeReadProphet),
            ),
            TextButton(
              onPressed: () => context.go(AppRoutes.prophets),
              child: Text(l10n.homeAllProphets),
            ),
          ],
        ),
      ],
    );
  }
}
