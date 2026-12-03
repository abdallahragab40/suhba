import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:suhba/app/router/routes.dart';
import 'package:suhba/core/design_system/tokens/radii.dart';
import 'package:suhba/core/design_system/tokens/spacing.dart';
import 'package:suhba/core/design_system/tokens/suhba_colors.dart';
import 'package:suhba/core/design_system/tokens/typography.dart';
import 'package:suhba/core/design_system/widgets/draft_badge.dart';
import 'package:suhba/core/design_system/widgets/empty_state.dart';
import 'package:suhba/core/design_system/widgets/error_view.dart';
import 'package:suhba/core/design_system/widgets/loading_skeleton.dart';
import 'package:suhba/core/format/display_formatter.dart';
import 'package:suhba/core/l10n/generated/app_localizations.dart';
import 'package:suhba/core/result/failure.dart';
import 'package:suhba/features/bookmarks/domain/bookmark.dart';
import 'package:suhba/features/bookmarks/presentation/bookmark_providers.dart';
import 'package:suhba/features/films/presentation/film.dart';
import 'package:suhba/features/films/presentation/film_view.dart';
import 'package:suhba/features/narration/domain/narration.dart';
import 'package:suhba/features/narration/presentation/narration_button.dart';
import 'package:suhba/features/narration/presentation/narration_controller.dart';
import 'package:suhba/features/reading_progress/domain/reading_progress.dart';
import 'package:suhba/features/reading_progress/presentation/passage_contents.dart';
import 'package:suhba/features/reading_progress/presentation/progress_providers.dart';
import 'package:suhba/features/settings/presentation/reading_settings.dart';
import 'package:suhba/features/sources/presentation/citation_sheet.dart';
import 'package:suhba/features/sources/presentation/passage_share.dart';
import 'package:suhba/features/stories/presentation/story_page.dart';
import 'package:suhba/shared/content/domain/content_block.dart';
import 'package:suhba/shared/content/domain/story.dart';
import 'package:suhba/shared/content/presentation/content_text.dart';
import 'package:suhba/shared/content/presentation/reader_navigation.dart';
import 'package:suhba/shared/content/presentation/reading_body.dart';
import 'package:suhba/shared/content/providers.dart';

/// One chapter of a story (S08). The last chapter ends with the companions
/// the story is about.
class ChapterPage extends ConsumerWidget {
  const ChapterPage({
    required this.storyId,
    required this.chapterId,
    super.key,
  });

  final String storyId;
  final String chapterId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final story = ref.watch(storyProvider(storyId));

    Widget message(Widget body) => Scaffold(appBar: AppBar(), body: body);

    return switch (story) {
      AsyncData(:final value) => switch (value.chapters.indexWhere(
        (c) => c.id == chapterId,
      )) {
        -1 => message(
          EmptyState(
            icon: Icons.auto_stories_outlined,
            title: l10n.storyNotFound,
          ),
        ),
        final index => _Chapter(story: value, index: index),
      },
      AsyncError(error: NotFoundFailure()) => message(
        EmptyState(
          icon: Icons.auto_stories_outlined,
          title: l10n.storyNotFound,
        ),
      ),
      AsyncError(:final error) => message(
        ErrorView(
          error: error,
          onRetry: () => ref.invalidate(storyProvider(storyId)),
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

class _Chapter extends ConsumerWidget {
  const _Chapter({required this.story, required this.index});

  final Story story;
  final int index;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final format = DisplayFormatter.of(context);
    final colors = SuhbaColors.of(context);
    final s = story;
    final chapter = s.chapters[index];
    final provisional = !s.review.isApproved;
    final previous = index > 0 ? s.chapters[index - 1] : null;
    final next = index < s.chapters.length - 1 ? s.chapters[index + 1] : null;
    final citations = [for (final b in chapter.blocks) ...b.allCitations];
    final narrationId = NarrationTrack.chapterId(chapter.id);
    final track = ref.watch(narrationIndexProvider).value?[narrationId];
    final film = films[narrationId];

    void open(StoryChapter c) => context.replace(AppRoutes.chapter(s.id, c.id));

    return TrackedReaderScaffold(
      target: ProgressTarget.chapter,
      targetId: chapter.id,
      revision: chapter.revision,
      parentId: s.id,
      title: s.title.of(context),
      actions: [
        BookmarkButton(
          target: BookmarkTarget.chapter,
          targetId: chapter.id,
          parentId: s.id,
        ),
        PassageContentsButton(
          label: l10n.readerChapterContents,
          target: ProgressTarget.chapter,
          parentId: s.id,
          currentId: chapter.id,
          entries: [
            for (final ch in s.chapters)
              (
                id: ch.id,
                title: ch.title.of(context),
                route: AppRoutes.chapter(s.id, ch.id),
              ),
          ],
        ),
        const ReadingSettingsButton(),
      ],
      children: [
        if (provisional) ...[
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: DraftBadge(preliminary: s.review.isPreliminary),
          ),
          const SizedBox(height: AppSpacing.sm),
        ],
        if (s.chapters.length > 1)
          Text(
            l10n.storyChapterOf(
              format.integer(index + 1),
              format.integer(s.chapters.length),
            ),
            style: SuhbaTextStyles.of(context).kicker,
          ),
        Semantics(
          header: true,
          child: Text(
            textScaler: AppTypography.displayScaler(context),
            chapter.title.of(context),
            style: Theme.of(context).textTheme.headlineMedium,
          ),
        ),
        if (track != null && film != null)
          FilmView(
            track: track,
            film: film,
            title: chapter.title.of(context),
            subtitle: s.title.of(context),
            lines: {
              for (final (i, block) in chapter.blocks.indexed)
                'block.$i': readableProse([block]).join(' '),
            },
          )
        else
          NarrationButton(
            trackId: narrationId,
            title: chapter.title.of(context),
            subtitle: s.title.of(context),
          ),
        const SizedBox(height: AppSpacing.lg),
        ReadingBody(
          blocks: chapter.blocks,
          provisional: provisional,
          wrapBlock: (index, block) => NarrationHighlight(
            trackId: narrationId,
            group: 'block',
            index: index,
            follow: film == null,
            child: block,
          ),
          textSize: ref.watch(readingTextSizeProvider),
          onCitations: (cites, reliability, {passage}) => showCitationSheet(
            context,
            citations: cites,
            reliability: reliability,
            provisional: provisional,
            share: passage == null
                ? null
                : PassageShare(
                    text: passage,
                    origin:
                        '${s.title.of(context)} — ${chapter.title.of(context)}',
                  ),
          ),
        ),
        const PassageCompletion(),
        const SizedBox(height: AppSpacing.lg),
        PassageSources(
          citations: citations,
          onOpen: () => showCitationSheet(
            context,
            citations: citations,
            provisional: provisional,
          ),
        ),
        if (next == null) ...[
          const SizedBox(height: AppSpacing.xl),
          Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: colors.surfaceAlt,
              border: Border.all(color: colors.line),
              borderRadius: const BorderRadius.all(AppRadii.md),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  l10n.storyEnd,
                  style: Theme.of(context).textTheme.titleLarge,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppSpacing.sm),
                StoryCompanions(companionIds: s.companionIds),
              ],
            ),
          ),
        ],
        const SizedBox(height: AppSpacing.xl),
        ReaderNavigation(
          previousLabel: l10n.storyPreviousChapter,
          previousTitle: previous?.title.of(context),
          onPrevious: previous == null ? null : () => open(previous),
          nextLabel: l10n.storyNextChapter,
          nextTitle: next?.title.of(context),
          onNext: next == null ? null : () => open(next),
        ),
      ],
    );
  }
}
