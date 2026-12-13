import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:suhba/core/analytics/analytics_service.dart';
import 'package:suhba/core/design_system/tokens/radii.dart';
import 'package:suhba/core/design_system/tokens/spacing.dart';
import 'package:suhba/core/design_system/tokens/suhba_colors.dart';
import 'package:suhba/core/design_system/widgets/loading_skeleton.dart';
import 'package:suhba/core/design_system/widgets/reliability_badge.dart';
import 'package:suhba/core/domain/reliability.dart';
import 'package:suhba/core/format/display_formatter.dart';
import 'package:suhba/core/l10n/generated/app_localizations.dart';
import 'package:suhba/core/share/share_card_footer.dart';
import 'package:suhba/core/share/share_service.dart';
import 'package:suhba/features/settings/presentation/feedback_tile.dart';
import 'package:suhba/features/sources/domain/share_card_policy.dart';
import 'package:suhba/features/sources/presentation/passage_card.dart';
import 'package:suhba/features/sources/presentation/passage_share.dart';
import 'package:suhba/features/sources/presentation/share_card_sheet.dart';
import 'package:suhba/shared/content/domain/catalog.dart';
import 'package:suhba/shared/content/domain/citation.dart';
import 'package:suhba/shared/content/presentation/content_text.dart';
import 'package:suhba/shared/content/providers.dart';

/// Opens the sources of one claim.
///
/// With [share], the sheet also offers to share the passage with these
/// sources (F19).
Future<void> showCitationSheet(
  BuildContext context, {
  required List<Citation> citations,
  required bool provisional,
  Reliability? reliability,
  PassageShare? share,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => CitationSheet(
      citations: citations,
      reliability: reliability,
      provisional: provisional,
      share: share,
    ),
  );
}

/// Where in its work a citation points, in display form; "being verified"
/// while the locator is pending.
String citationLocatorText(BuildContext context, Citation c) {
  final l10n = AppLocalizations.of(context);
  final format = DisplayFormatter.of(context);
  if (c.quranRef case final ref?) return format.quranRef(ref);
  if (c.locatorStatus == LocatorStatus.pending || !c.hasLocator) {
    return l10n.citationLocatorPending;
  }
  return [
    if (c.chapterTitle case final t?) t.of(context),
    if (c.volume case final v?) l10n.citationVolume(format.integer(v)),
    if (c.page case final p?) l10n.citationPage(format.digits(p)),
    if (c.hadithNumber case final n?)
      l10n.citationHadithNumber(format.digits(n)),
  ].join(DisplayFormatter.separator);
}

String _gradeLabel(AppLocalizations l10n, HadithGrade g) => switch (g) {
  HadithGrade.sahih => l10n.gradeSahih,
  HadithGrade.hasan => l10n.gradeHasan,
  HadithGrade.daif => l10n.gradeDaif,
};

String reliabilityLabel(AppLocalizations l10n, Reliability r) => switch (r) {
  Reliability.established => l10n.reliabilityEstablished,
  Reliability.reported => l10n.reliabilityReported,
  Reliability.disputed => l10n.reliabilityDisputed,
  Reliability.unknown => l10n.reliabilityUnknown,
};

/// Every source behind a claim: the work and its author, where in the work
/// (or that the location is still being verified), the hadith grading and
/// who made it, and what the claim's reliability level means.
class CitationSheet extends ConsumerWidget {
  const CitationSheet({
    required this.citations,
    required this.provisional,
    this.reliability,
    this.share,
    super.key,
  });

  final List<Citation> citations;

  /// The passage these sources support, when it can be shared.
  final PassageShare? share;

  /// True for unreviewed (draft) content.
  final bool provisional;
  final Reliability? reliability;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final colors = SuhbaColors.of(context);
    final sources = ref.watch(sourcesProvider);
    final reliability = this.reliability;
    final sourceMap = sources.value;
    final shareSources = <ShareSourceLine>[
      if (sourceMap != null)
        for (final c in citations)
          (
            title:
                sourceMap[c.sourceId]?.title.of(context) ??
                l10n.citationUnknownSource,
            locator: citationLocatorText(context, c),
            grading: c.grading == null
                ? null
                : l10n.citationGrading(
                    _gradeLabel(l10n, c.grading!.grade),
                    c.grading!.gradedBy.of(context),
                  ),
          ),
    ];
    final excerpt = share == null ? null : cardExcerpt(share!.text);
    final sourceText = [
      l10n.shareSourcesHeading,
      for (final line in shareSources)
        '• ${line.title}، ${line.locator}${line.grading == null ? '' : ' (${line.grading})'}',
      if (reliability != null)
        l10n.shareReliability(reliabilityLabel(l10n, reliability)),
    ].join('\n');
    final cardAllowed =
        excerpt != null &&
        sourceMap != null &&
        citations.isNotEmpty &&
        citations.every(
          (c) =>
              sourceMap.containsKey(c.sourceId) &&
              c.locatorStatus == LocatorStatus.complete &&
              c.hasLocator,
        ) &&
        reliability != Reliability.disputed &&
        passageCardFits(
          excerpt: excerpt,
          origin: share!.origin,
          sources: sourceText,
          footer: shareCardFooter(l10n),
          notice: provisional ? l10n.shareDraftNotice : null,
        ) &&
        canShareCard(
          channel: ref.watch(contentManifestProvider).value?.channel,
          provisional: provisional,
          preview: ref.watch(shareCardPreviewProvider),
        );

    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(context).height * 0.85,
      ),
      child: ListView(
        shrinkWrap: true,
        padding: const EdgeInsetsDirectional.fromSTEB(
          AppSpacing.gutter,
          0,
          AppSpacing.gutter,
          AppSpacing.xl,
        ),
        children: [
          Semantics(
            header: true,
            child: Text(l10n.citationsTitle, style: textTheme.titleLarge),
          ),
          const SizedBox(height: AppSpacing.sm),
          if (reliability != null) ...[
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: ReliabilityBadge(reliability, provisional: provisional),
            ),
            const SizedBox(height: AppSpacing.xxs),
            Text(
              switch (reliability) {
                Reliability.established => l10n.reliabilityExplainEstablished,
                Reliability.reported => l10n.reliabilityExplainReported,
                Reliability.disputed => l10n.reliabilityExplainDisputed,
                Reliability.unknown => l10n.reliabilityExplainUnknown,
              },
              style: textTheme.bodySmall?.copyWith(color: colors.onSurfaceDim),
            ),
            const SizedBox(height: AppSpacing.sm),
          ],
          if (provisional) ...[
            Container(
              padding: const EdgeInsets.all(AppSpacing.sm),
              decoration: BoxDecoration(
                color: colors.draftSurface,
                borderRadius: const BorderRadius.all(AppRadii.sm),
              ),
              child: Text(
                l10n.citationDraftNotice,
                style: textTheme.bodySmall?.copyWith(color: colors.draft),
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
          ],
          switch (sources) {
            AsyncData(:final value) => Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // One entry per work, its locators beneath it (F19).
                for (final (sourceId, cites) in groupBySource(citations))
                  _WorkTile(source: value[sourceId], citations: cites),
              ],
            ),
            AsyncError() => Text(l10n.errorMessage),
            _ => const LoadingSkeleton(lines: 2),
          },
          if (share case final share?)
            if (sources.hasValue) ...[
              if (cardAllowed) ...[
                const SizedBox(height: AppSpacing.sm),
                OutlinedButton.icon(
                  icon: const Icon(Icons.image_outlined),
                  label: Text(l10n.shareCardOption),
                  onPressed: () => showModalBottomSheet<void>(
                    context: context,
                    isScrollControlled: true,
                    useSafeArea: true,
                    builder: (_) => ShareCardSheet(
                      excerpt: excerpt,
                      origin: share.origin,
                      sources: sourceText,
                      footer: shareCardFooter(l10n),
                      notice: provisional ? l10n.shareDraftNotice : null,
                    ),
                  ),
                ),
              ],
              const SizedBox(height: AppSpacing.md),
              Builder(
                builder: (button) => FilledButton.tonalIcon(
                  icon: const Icon(Icons.ios_share),
                  label: Text(l10n.citationShareAction),
                  onPressed: () {
                    ref.read(analyticsProvider).event(
                      AnalyticsEvents.contentShared,
                      {AnalyticsParams.format: 'text'},
                    );
                    unawaited(
                      ref
                          .read(shareServiceProvider)
                          .shareText(
                            formatPassageShare(
                              passage: share,
                              sources: shareSources,
                              sourcesHeading: l10n.shareSourcesHeading,
                              reliabilityLine: reliability == null
                                  ? null
                                  : l10n.shareReliability(
                                      reliabilityLabel(l10n, reliability),
                                    ),
                              draftLine: provisional
                                  ? l10n.shareDraftNotice
                                  : null,
                              appLine: l10n.shareFromApp(l10n.appTitle),
                            ),
                            subject: share.origin,
                            origin: shareOriginOf(button),
                          ),
                    );
                  },
                ),
              ),
            ],
          // A reader who spots a mistake reports it here, with the passage
          // already quoted in the message.
          if (share case final share?) ...[
            const SizedBox(height: AppSpacing.xs),
            TextButton.icon(
              icon: const Icon(Icons.flag_outlined),
              label: Text(l10n.citationReportAction),
              onPressed: () => showFeedbackSheet(
                context,
                passage: (origin: share.origin, text: share.text),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// [citations] grouped by work, each work once, in order of first mention.
List<(String, List<Citation>)> groupBySource(List<Citation> citations) {
  final groups = <String, List<Citation>>{};
  for (final c in citations) {
    (groups[c.sourceId] ??= []).add(c);
  }
  return [for (final e in groups.entries) (e.key, e.value)];
}

/// One work: its title, author and, when any locator depends on it, the
/// edition (for volumes and pages) or numbering scheme (for hadith
/// numbers). Then each place in it that the claim cites.
class _WorkTile extends StatelessWidget {
  const _WorkTile({required this.source, required this.citations});

  final SourceReference? source;
  final List<Citation> citations;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final format = DisplayFormatter.of(context);
    final textTheme = Theme.of(context).textTheme;
    final colors = SuhbaColors.of(context);
    final source = this.source;
    final dim = textTheme.bodySmall?.copyWith(color: colors.onSurfaceDim);

    final author = source?.author;
    final authorLine = author == null
        ? null
        : source!.authorDeathAH == null
        ? author.of(context)
        : l10n.citationAuthorDeath(
            author.of(context),
            format.integer(source.authorDeathAH!),
          );

    bool located(Citation c) =>
        c.locatorStatus == LocatorStatus.complete && c.hasLocator;
    final usesPages = citations.any(
      (c) => located(c) && (c.page != null || c.volume != null),
    );
    final usesNumbers = citations.any(
      (c) => located(c) && c.hadithNumber != null,
    );
    final edition = usesPages ? source?.edition : null;
    final numbering = usesNumbers ? source?.numberingScheme : null;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      decoration: BoxDecoration(
        border: BorderDirectional(bottom: BorderSide(color: colors.line)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            source?.title.of(context) ?? l10n.citationUnknownSource,
            style: textTheme.titleSmall,
          ),
          if (authorLine != null) Text(authorLine, style: dim),
          if (edition != null)
            Text(l10n.citationEdition(edition.of(context)), style: dim),
          if (numbering != null)
            Text(l10n.citationNumbering(numbering.of(context)), style: dim),
          for (final c in citations) ...[
            const SizedBox(height: AppSpacing.xxs),
            Text(citationLocatorText(context, c), style: textTheme.bodyMedium),
            if (c.grading case final grading?)
              Text(
                l10n.citationGrading(
                  _gradeLabel(l10n, grading.grade),
                  grading.gradedBy.of(context),
                ),
                style: textTheme.bodySmall?.copyWith(color: colors.established),
              ),
            if (c.note case final note?) Text(note.of(context), style: dim),
          ],
        ],
      ),
    );
  }
}
