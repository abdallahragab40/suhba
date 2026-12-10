import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:suhba/core/design_system/tokens/spacing.dart';
import 'package:suhba/core/design_system/tokens/suhba_colors.dart';
import 'package:suhba/core/design_system/tokens/typography.dart';
import 'package:suhba/core/design_system/widgets/draft_badge.dart';
import 'package:suhba/core/l10n/generated/app_localizations.dart';
import 'package:suhba/features/bookmarks/domain/bookmark.dart';
import 'package:suhba/features/bookmarks/presentation/bookmark_providers.dart';
import 'package:suhba/features/films/presentation/film.dart';
import 'package:suhba/features/films/presentation/film_view.dart';
import 'package:suhba/features/narration/presentation/narration_button.dart';
import 'package:suhba/features/reading_progress/domain/reading_progress.dart';
import 'package:suhba/features/reading_progress/presentation/passage_contents.dart';
import 'package:suhba/features/reading_progress/presentation/progress_providers.dart';
import 'package:suhba/features/settings/presentation/reading_settings.dart';
import 'package:suhba/features/sources/presentation/citation_sheet.dart';
import 'package:suhba/features/sources/presentation/passage_share.dart';
import 'package:suhba/shared/content/domain/content_block.dart';
import 'package:suhba/shared/content/domain/content_target.dart';
import 'package:suhba/shared/content/domain/review.dart';
import 'package:suhba/shared/content/presentation/reader_navigation.dart';
import 'package:suhba/shared/content/presentation/reading_body.dart';
import 'package:suhba/shared/content/presentation/record_links.dart';

/// A previous or next passage.
typedef PassageLink = ({String label, String title, VoidCallback open});

/// The reader shared by Seerah chapters, thematic essays and the prophets'
/// passages: a tracked
/// reader (position, completion, contents, bookmark, reading settings)
/// with a heading, an abstract, the sourced blocks, related records and
/// previous/next links.
class SeerahPassageReader extends ConsumerWidget {
  const SeerahPassageReader({
    required this.target,
    required this.bookmarkTarget,
    required this.id,
    required this.revision,
    required this.appBarTitle,
    required this.kicker,
    required this.title,
    required this.abstract,
    required this.blocks,
    this.parentId = seerahParentId,
    required this.review,
    required this.contentsLabel,
    required this.contents,
    this.related = const [],
    this.previous,
    this.next,
    this.narrationId,
    super.key,
  });

  final ProgressTarget target;
  final BookmarkTarget bookmarkTarget;
  final String id;
  final String revision;
  final String appBarTitle;
  final String kicker;
  final String title;

  /// Shown under the title; null for none.
  final String? abstract;

  /// The work the passage belongs to, for its position and bookmark:
  /// [seerahParentId], or a prophet's id.
  final String parentId;
  final List<ContentBlock> blocks;
  final ReviewInfo review;
  final String contentsLabel;
  final List<ContentsEntry> contents;

  /// Shown after the text: events, places, companions, linked passages.
  final List<Widget> related;
  final PassageLink? previous;
  final PassageLink? next;

  /// The recording that reads this text aloud, if there is one.
  final String? narrationId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final colors = SuhbaColors.of(context);
    final provisional = !review.isApproved;
    final citations = [for (final b in blocks) ...b.allCitations];
    final previous = this.previous;
    final next = this.next;
    final narrationId = this.narrationId;

    return TrackedReaderScaffold(
      target: target,
      targetId: id,
      revision: revision,
      parentId: parentId,
      title: appBarTitle,
      actions: [
        BookmarkButton(
          target: bookmarkTarget,
          targetId: id,
          parentId: parentId,
        ),
        PassageContentsButton(
          label: contentsLabel,
          target: target,
          parentId: parentId,
          currentId: id,
          entries: contents,
        ),
        const ReadingSettingsButton(),
      ],
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                kicker,
                style: SuhbaTextStyles.of(
                  context,
                ).kicker.copyWith(color: colors.accentText),
              ),
            ),
            if (provisional)
              Flexible(child: DraftBadge(preliminary: review.isPreliminary)),
          ],
        ),
        const SizedBox(height: AppSpacing.xxs),
        Semantics(
          header: true,
          child: Text(
            title,
            textScaler: AppTypography.displayScaler(context),
            style: Theme.of(context).textTheme.displaySmall,
          ),
        ),
        if (abstract case final abstract?) ...[
          const SizedBox(height: AppSpacing.sm),
          Text(
            abstract,
            style: Theme.of(
              context,
            ).textTheme.bodyLarge?.copyWith(color: colors.onSurfaceDim),
          ),
        ],
        const SizedBox(height: AppSpacing.xs),
        CoverageNote(review: review),
        if (narrationId != null)
          WatchOrListen(
            trackId: narrationId,
            title: title,
            subtitle: appBarTitle,
            lines: {
              for (final (i, block) in blocks.indexed)
                'block.$i': readableProse([block]).join(' '),
            },
          ),
        const Divider(height: AppSpacing.xl),
        ReadingBody(
          blocks: blocks,
          provisional: provisional,
          wrapBlock: narrationId == null
              ? null
              : (index, block) => NarrationHighlight(
                  trackId: narrationId,
                  group: 'block',
                  index: index,
                  underFilm: films.containsKey(narrationId),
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
                : PassageShare(text: passage, origin: '$appBarTitle — $title'),
          ),
        ),
        const PassageCompletion(),
        ...related,
        const SizedBox(height: AppSpacing.lg),
        PassageSources(
          citations: citations,
          onOpen: () => showCitationSheet(
            context,
            citations: citations,
            provisional: provisional,
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        ReaderNavigation(
          previousLabel: previous?.label,
          previousTitle: previous?.title,
          onPrevious: previous?.open,
          nextLabel: next?.label ?? l10n.storyNextChapter,
          nextTitle: next?.title,
          onNext: next?.open,
        ),
      ],
    );
  }
}
