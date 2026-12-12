import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:suhba/app/router/app_shell.dart';
import 'package:suhba/app/router/routes.dart';
import 'package:suhba/core/design_system/theme/app_theme.dart';
import 'package:suhba/core/design_system/tokens/app_icons.dart';
import 'package:suhba/core/design_system/tokens/radii.dart';
import 'package:suhba/core/design_system/tokens/spacing.dart';
import 'package:suhba/core/design_system/tokens/suhba_colors.dart';
import 'package:suhba/core/design_system/tokens/typography.dart';
import 'package:suhba/core/design_system/widgets/draft_badge.dart';
import 'package:suhba/core/design_system/widgets/empty_state.dart';
import 'package:suhba/core/design_system/widgets/error_view.dart';
import 'package:suhba/core/design_system/widgets/loading_skeleton.dart';
import 'package:suhba/core/design_system/widgets/scene_backdrop.dart';
import 'package:suhba/core/design_system/widgets/section_header.dart';
import 'package:suhba/core/format/display_formatter.dart';
import 'package:suhba/core/l10n/generated/app_localizations.dart';
import 'package:suhba/core/result/failure.dart';
import 'package:suhba/core/text/honorifics.dart';
import 'package:suhba/features/films/presentation/app_film.dart';
import 'package:suhba/features/prophets/domain/prophet_reading.dart';
import 'package:suhba/features/reading_progress/presentation/progress_providers.dart';
import 'package:suhba/features/seerah/presentation/seerah_hub_page.dart'
    show readingMinutes;
import 'package:suhba/features/settings/presentation/reading_settings.dart';
import 'package:suhba/features/sources/presentation/citation_sheet.dart';
import 'package:suhba/shared/content/domain/content_block.dart';
import 'package:suhba/shared/content/domain/prophets.dart';
import 'package:suhba/shared/content/presentation/content_text.dart';
import 'package:suhba/shared/content/presentation/reading_body.dart';
import 'package:suhba/shared/content/providers.dart';
import 'package:suhba/shared/visuals/presentation/infographic_view.dart';

/// «قصص الأنبياء» (2.5): an opening with a way to start or continue; the
/// prophets in the section's order, ending with Muhammad ﷺ, whose life is
/// the Seerah tab; the section's infographics; and how it is sourced.
///
/// The prophets are never depicted: the opening is a landscape, and each
/// prophet is a number and a name.
class ProphetsHubPage extends ConsumerWidget {
  const ProphetsHubPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final index = ref.watch(prophetsIndexProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.prophetsSectionName),
        actions: shellActions(context),
      ),
      body: switch (index) {
        AsyncData(:final value) => _Hub(index: value),
        // A build whose prophets are not yet reviewed ships without them.
        AsyncError(error: NotFoundFailure()) => EmptyState(
          icon: AppIcons.prophets,
          title: l10n.prophetsUnavailableTitle,
          message: l10n.prophetsUnavailableMessage,
          action: FilledButton.icon(
            icon: const Icon(Icons.auto_stories_outlined),
            label: Text(l10n.seerahStart),
            onPressed: () => context.go(AppRoutes.seerah),
          ),
        ),
        AsyncError(:final error) => ErrorView(
          error: error,
          onRetry: () => ref.invalidate(prophetsIndexProvider),
        ),
        _ => const Padding(
          padding: EdgeInsets.all(AppSpacing.gutter),
          child: LoadingSkeleton(lines: 10),
        ),
      },
    );
  }
}

class _Hub extends ConsumerWidget {
  const _Hub({required this.index});

  final ProphetsIndex index;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final format = DisplayFormatter.of(context);
    final c = index.collection;
    final read = prophetsReading(
      ref.watch(allProgressProvider).value ?? const [],
      index.prophets,
    );
    var section = 0;
    Widget header(String kicker, String title, {String? note}) => Padding(
      padding: const EdgeInsetsDirectional.only(
        top: AppSpacing.xl,
        bottom: AppSpacing.sm,
      ),
      child: SectionHeader(
        index: ++section,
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

    // Laid out in full, like the Seerah hub: the page is finite, and its
    // visuals must not reload and shift as they scroll back into view.
    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: AppSpacing.xxl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          paper([const AppFilmCard(AppFilm.prophets)]),
          _Opening(index: index, read: read),
          paper([
            const SizedBox(height: AppSpacing.md),
            ReadingBody(
              blocks: c.introduction.skip(1).toList(),
              provisional: !c.review.isApproved,
              textSize: ref.watch(readingTextSizeProvider),
              onCitations: (cites, reliability, {passage}) => showCitationSheet(
                context,
                citations: cites,
                reliability: reliability,
                provisional: !c.review.isApproved,
              ),
            ),
            header(
              l10n.prophetsChainKicker,
              l10n.prophetsChainTitle,
              note: l10n.prophetsChainNote,
            ),
            for (final p in index.prophets)
              ProphetChainTile(prophet: p, reading: read[p.id]),
            const _SealTile(),
          ]),
          if (c.visualIds.isNotEmpty)
            paper([
              header(l10n.prophetsVisualsKicker, l10n.prophetsVisualsTitle),
              for (final id in c.visualIds)
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.lg),
                  child: InfographicView(visualId: id, inline: true),
                ),
            ]),
          paper([
            header(l10n.seerahMethodKicker, l10n.prophetsMethodTitle),
            Text(
              c.methodology.of(context),
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: AppSpacing.sm),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: TextButton.icon(
                onPressed: () => context.push(AppRoutes.sourcesDirectory),
                icon: const Icon(Icons.menu_book_outlined),
                label: Text(l10n.seerahAllSources),
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              l10n.prophetsCount(
                index.prophets.length,
                format.integer(index.prophets.length),
              ),
              style: SuhbaTextStyles.of(context).kicker,
            ),
          ]),
        ],
      ),
    );
  }
}

/// The edge-to-edge opening, as in the Seerah: a drawn landscape, the
/// section's name, the first lines of its introduction, and a way to start
/// or continue.
class _Opening extends StatelessWidget {
  const _Opening({required this.index, required this.read});

  final ProphetsIndex index;
  final Map<String, ProphetReading> read;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final c = index.collection;
    final resume = resumeProphets(index.prophets, read);
    final first = index.prophets.firstOrNull;
    final introText = switch (c.introduction.firstOrNull) {
      ParagraphBlock(:final text) => text.of(context),
      _ => null,
    };
    return Theme(
      data: AppTheme.featureOf(context),
      child: Builder(
        builder: (context) {
          final textTheme = Theme.of(context).textTheme;
          final scheme = Theme.of(context).colorScheme;
          final colors = SuhbaColors.of(context);
          return Stack(
            children: [
              const Positioned.fill(
                child: SceneBackdrop(kind: SceneKind.mountains),
              ),
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(
                  AppSpacing.gutter,
                  AppSpacing.xxl,
                  AppSpacing.gutter,
                  AppSpacing.xl,
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 760),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          c.subtitle.of(context),
                          style: SuhbaTextStyles.of(
                            context,
                          ).kicker.copyWith(color: colors.accent),
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        Semantics(
                          header: true,
                          child: Text(
                            c.title.of(context),
                            textScaler: AppTypography.displayScaler(context),
                            textAlign: TextAlign.center,
                            style: textTheme.displayMedium?.copyWith(
                              color: scheme.onSurface,
                            ),
                          ),
                        ),
                        if (!c.review.isApproved) ...[
                          const SizedBox(height: AppSpacing.sm),
                          Align(
                            alignment: AlignmentDirectional.centerStart,
                            child: DraftBadge(
                              preliminary: c.review.isPreliminary,
                            ),
                          ),
                        ],
                        if (introText != null) ...[
                          const SizedBox(height: AppSpacing.md),
                          Text(
                            introText,
                            style: SuhbaTextStyles.of(context).reading.copyWith(
                              color: scheme.onSurface,
                              fontSize: 18,
                            ),
                          ),
                        ],
                        const SizedBox(height: AppSpacing.md),
                        if (resume case (final p, final sectionId))
                          FilledButton.icon(
                            onPressed: () => context.push(
                              sectionId == null
                                  ? AppRoutes.prophet(p.id)
                                  : AppRoutes.prophetSection(p.id, sectionId),
                            ),
                            icon: const Icon(Icons.play_arrow),
                            label: Text(
                              l10n.prophetContinue(
                                '${p.name.of(context)} '
                                '${Honorifics.alayhiSalam}',
                              ),
                            ),
                          )
                        else if (first != null)
                          FilledButton.icon(
                            onPressed: () =>
                                context.push(AppRoutes.prophet(first.id)),
                            icon: const Icon(Icons.auto_stories),
                            label: Text(l10n.prophetsStart),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

/// One prophet in the chain: his place in a ring, his name with «عليه
/// السلام», his title and people, the passages and minutes to read, and
/// how far the reader got. Joined to the next by a line.
class ProphetChainTile extends StatelessWidget {
  const ProphetChainTile({
    required this.prophet,
    required this.reading,
    super.key,
  });

  final ProphetSummary prophet;
  final ProphetReading? reading;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final format = DisplayFormatter.of(context);
    final colors = SuhbaColors.of(context);
    final textTheme = Theme.of(context).textTheme;
    final p = prophet;
    final minutes = readingMinutes(p.wordCount);
    final r = reading;
    return InkWell(
      onTap: () => context.push(AppRoutes.prophet(p.id)),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _Ring(label: format.integer(p.number), done: r?.finished ?? false),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: AppSpacing.sm,
                      children: [
                        if (p.epithet case final e?)
                          Text(
                            e.of(context),
                            style: SuhbaTextStyles.of(
                              context,
                            ).kicker.copyWith(color: colors.accentText),
                          ),
                        Text(
                          l10n.prophetPassages(
                            p.sectionCount,
                            format.integer(p.sectionCount),
                          ),
                          style: SuhbaTextStyles.of(context).kicker,
                        ),
                        Text(
                          l10n.storyReadingMinutes(
                            minutes,
                            format.integer(minutes),
                          ),
                          style: SuhbaTextStyles.of(context).kicker,
                        ),
                      ],
                    ),
                    Text(
                      '${p.name.of(context)} ${Honorifics.alayhiSalam}',
                      style: textTheme.titleLarge,
                    ),
                    if (p.sentTo case final to?)
                      Text(
                        l10n.prophetSentTo(to.of(context)),
                        style: textTheme.bodyMedium?.copyWith(
                          color: colors.onSurfaceDim,
                        ),
                      ),
                    if (r != null && r.completed > 0 && !r.finished)
                      Text(
                        l10n.prophetPassagesRead(
                          format.integer(r.completed),
                          format.integer(p.sectionCount),
                        ),
                        style: SuhbaTextStyles.of(
                          context,
                        ).kicker.copyWith(color: colors.accentText),
                      ),
                    if (!p.review.isApproved) ...[
                      const SizedBox(height: AppSpacing.xxs),
                      DraftBadge(preliminary: p.review.isPreliminary),
                    ],
                  ],
                ),
              ),
            ),
            Icon(Icons.chevron_left, color: colors.onSurfaceDim),
          ],
        ),
      ),
    );
  }
}

/// The last link of the chain: Muhammad ﷺ, the seal of the prophets, whose
/// life is told in the Seerah tab rather than repeated here.
class _SealTile extends StatelessWidget {
  const _SealTile();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = SuhbaColors.of(context);
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.xs),
      child: Material(
        color: colors.surfaceAlt,
        shape: RoundedRectangleBorder(
          side: BorderSide(color: colors.accent),
          borderRadius: const BorderRadius.all(AppRadii.md),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => context.go(AppRoutes.seerah),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Row(
              children: [
                Icon(Icons.auto_stories, color: colors.accent),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.prophetsSealKicker,
                        style: SuhbaTextStyles.of(
                          context,
                        ).kicker.copyWith(color: colors.accentText),
                      ),
                      Text(l10n.prophetsSealTitle, style: textTheme.titleLarge),
                      Text(
                        l10n.prophetsSealBody,
                        style: textTheme.bodyMedium?.copyWith(
                          color: colors.onSurfaceDim,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.chevron_left, color: colors.onSurfaceDim),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// A number in a ring, joined to the next by a vertical line; a check once
/// every passage is read.
class _Ring extends StatelessWidget {
  const _Ring({required this.label, required this.done});

  final String label;
  final bool done;

  @override
  Widget build(BuildContext context) {
    final colors = SuhbaColors.of(context);
    final textTheme = Theme.of(context).textTheme;
    return SizedBox(
      width: 64,
      child: Column(
        children: [
          ExcludeSemantics(
            child: Container(
              width: 40,
              height: 40,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: done ? colors.accent : null,
                border: Border.all(color: colors.accent, width: 1.5),
              ),
              child: done
                  ? Icon(
                      Icons.check,
                      size: 20,
                      color: Theme.of(context).colorScheme.surface,
                    )
                  : Text(
                      label,
                      textScaler: TextScaler.noScaling,
                      style: textTheme.titleMedium?.copyWith(
                        color: colors.accentText,
                      ),
                    ),
            ),
          ),
          Expanded(
            child: Center(child: Container(width: 1.5, color: colors.line)),
          ),
        ],
      ),
    );
  }
}
