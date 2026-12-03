import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:suhba/core/design_system/tokens/radii.dart';
import 'package:suhba/core/design_system/tokens/spacing.dart';
import 'package:suhba/core/design_system/tokens/suhba_colors.dart';
import 'package:suhba/core/design_system/tokens/typography.dart';
import 'package:suhba/core/design_system/widgets/citation_marker.dart';
import 'package:suhba/core/design_system/widgets/reliability_badge.dart';
import 'package:suhba/core/domain/quran_ref.dart';
import 'package:suhba/core/domain/reliability.dart';
import 'package:suhba/core/format/display_formatter.dart';
import 'package:suhba/core/l10n/generated/app_localizations.dart';
import 'package:suhba/shared/content/domain/citation.dart';
import 'package:suhba/shared/content/domain/content_block.dart';
import 'package:suhba/shared/content/presentation/content_text.dart';
import 'package:suhba/shared/content/presentation/glossary_links.dart';
import 'package:suhba/shared/content/presentation/reader_scaffold.dart';
import 'package:suhba/shared/content/providers.dart';
import 'package:suhba/shared/visuals/presentation/infographic_view.dart';

/// Opens the sources of one claim. [passage] is the claim's own text when
/// it can be shared with them: paragraphs, dispute opinions, and quotes
/// whose wording is complete (never a stand-in summary).
typedef OpenCitations =
    void Function(
      List<Citation> citations,
      Reliability? reliability, {
      String? passage,
    });

/// Renders biography, story and Seerah blocks for long-form reading.
///
/// Every claim keeps its sources one tap away. A reliability badge is shown
/// when a claim is not established (established is the quiet default).
/// Qur'anic text is never typed by hand: verses come from the bundled,
/// verified Tanzil text, and show by reference alone if it cannot load.
class ReadingBody extends StatelessWidget {
  const ReadingBody({
    required this.blocks,
    required this.provisional,
    required this.onCitations,
    this.textSize,
    this.passageTitles = const {},
    this.onOpenPassage,
    this.wrapBlock,
    super.key,
  });

  final List<ContentBlock> blocks;

  /// True for unreviewed (draft) content: badges are drawn as provisional.
  final bool provisional;
  final OpenCitations onCitations;

  /// Reading font size before the system text scale; theme default if null.
  final double? textSize;

  /// Titles of the passages lessons may point to, by ID (E7). A lesson's
  /// link is shown only for passages named here and with [onOpenPassage].
  final Map<String, String> passageTitles;
  final ValueChanged<String>? onOpenPassage;

  /// Wraps block [index], e.g. to mark the one being read aloud.
  final Widget Function(int index, Widget block)? wrapBlock;

  /// Space after [block] when [next] follows (review §2.7, spacing rule 2):
  /// 16 between paragraphs, 32 before a heading, 12 under a heading, 24
  /// around a framed block. Space, not chrome, separates claims.
  static double gapAfter(ContentBlock block, ContentBlock? next) =>
      switch ((block, next)) {
        (_, null) => AppSpacing.lg,
        (_, HeadingBlock()) => AppSpacing.xl,
        (HeadingBlock(), _) => AppSpacing.sm,
        (ParagraphBlock(), ParagraphBlock()) => AppSpacing.md,
        _ => AppSpacing.lg,
      };

  /// A paragraph whose sources open from a mark after its last word:
  /// established or reported claims with sources. Disputed and unknown
  /// claims keep their explicit badge (decision 1).
  static bool _marked(ContentBlock block) =>
      block is ParagraphBlock &&
      block.citations.isNotEmpty &&
      (block.reliability == Reliability.established ||
          block.reliability == Reliability.reported);

  @override
  Widget build(BuildContext context) {
    final hasReported = blocks.any(
      (b) =>
          _marked(b) &&
          (b as ParagraphBlock).reliability == Reliability.reported,
    );
    // Glossary terms are linked at their first use in the passage (E3).
    final matcher = GlossaryScope.maybeOf(context);
    final seen = <String>{};
    final terms = [
      for (final b in blocks)
        if (matcher != null && b is ParagraphBlock)
          matcher.firstMatches(b.text.of(context), seen)
        else
          const <TermMatch>[],
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (hasReported) const _PassageLegend(),
        for (final (index, block) in blocks.indexed)
          // In a reader, each block anchors saved positions.
          ReaderAnchor(
            index: index,
            child: Padding(
              padding: EdgeInsetsDirectional.only(
                bottom: gapAfter(
                  block,
                  index + 1 < blocks.length ? blocks[index + 1] : null,
                ),
              ),
              child: switch (_block(context, block, terms[index])) {
                final child => wrapBlock?.call(index, child) ?? child,
              },
            ),
          ),
      ],
    );
  }

  TextStyle _reading(BuildContext context, {bool strong = false}) {
    final styles = SuhbaTextStyles.of(context);
    final base = strong ? styles.readingStrong : styles.reading;
    return textSize == null ? base : base.copyWith(fontSize: textSize);
  }

  Widget _block(
    BuildContext context,
    ContentBlock block,
    List<TermMatch> terms,
  ) => switch (block) {
    ParagraphBlock(:final text, :final reliability, :final citations)
        when _marked(block) =>
      // The mark follows the last word, like a footnote mark: it belongs
      // unmistakably to this paragraph and costs no row (review F03).
      _ParagraphText(
        text: text.of(context),
        terms: terms,
        style: _reading(context),
        mark: CitationMarker.inline(
          count: citations.length,
          lineHeight:
              _reading(context).fontSize! * (_reading(context).height ?? 1),
          reported: reliability == Reliability.reported,
          onPressed: () =>
              onCitations(citations, reliability, passage: text.of(context)),
        ),
      ),
    ParagraphBlock(:final text, :final reliability, :final citations) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _ParagraphText(
          text: text.of(context),
          terms: terms,
          style: _reading(context),
        ),
        _ClaimFooter(
          reliability: reliability,
          citations: citations,
          provisional: provisional,
          showBadge: reliability != Reliability.established,
          passage: text.of(context),
          onCitations: onCitations,
        ),
      ],
    ),
    LessonBlock(:final text, :final basedOn) => _Callout(
      kicker: AppLocalizations.of(context).lessonLabel,
      icon: Icons.lightbulb_outline,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(text.of(context), style: _reading(context)),
          // The passages the lesson is drawn from (E7), so the reader can
          // check a moral against its evidence.
          if (onOpenPassage case final open?)
            for (final id in basedOn)
              if (passageTitles[id] case final title?)
                _LessonSource(title: title, onTap: () => open(id)),
        ],
      ),
    ),
    QuranQuoteBlock(:final ref, :final note) => _QuranQuote(
      quranRef: ref,
      note: note?.of(context),
      textSize: textSize,
    ),
    HadithQuoteBlock(
      :final textStatus,
      :final reliability,
      :final citations,
      :final text,
      :final summary,
    ) =>
      _Quote(
        kicker: AppLocalizations.of(context).hadithLabel,
        text: textStatus == TextStatus.complete ? text?.of(context) : null,
        summary: summary?.of(context),
        textStyle: _reading(context, strong: true),
        summaryStyle: _reading(context),
        footer: _ClaimFooter(
          reliability: reliability,
          citations: citations,
          provisional: provisional,
          showBadge: true,
          passage: textStatus == TextStatus.complete ? text?.of(context) : null,
          onCitations: onCitations,
        ),
        grading: citations.map((c) => c.grading).nonNulls.firstOrNull,
      ),
    ReportQuoteBlock(
      :final textStatus,
      :final reliability,
      :final citations,
      :final text,
      :final summary,
    ) =>
      _Quote(
        kicker: AppLocalizations.of(context).reportLabel,
        text: textStatus == TextStatus.complete ? text?.of(context) : null,
        summary: summary?.of(context),
        textStyle: _reading(context, strong: true),
        summaryStyle: _reading(context),
        footer: _ClaimFooter(
          reliability: reliability,
          citations: citations,
          provisional: provisional,
          showBadge: true,
          passage: textStatus == TextStatus.complete ? text?.of(context) : null,
          onCitations: onCitations,
        ),
      ),
    DisputeNoteBlock(:final text, :final opinions) => _DisputeNote(
      intro: text.of(context),
      opinions: opinions,
      textStyle: _reading(context),
      provisional: provisional,
      onCitations: onCitations,
    ),
    HeadingBlock(:final text) => Semantics(
      header: true,
      child: Text(
        text.of(context),
        style: SuhbaTextStyles.of(context).readingHeading,
      ),
    ),
    InfographicBlock(:final visualId, :final caption) => InfographicView(
      visualId: visualId,
      inline: true,
      caption: caption?.of(context),
    ),
  };
}

/// One line at the top of a passage explaining the reported mark, so the
/// label need not repeat under every paragraph (review F10).
class _PassageLegend extends StatelessWidget {
  const _PassageLegend();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = SuhbaColors.of(context);
    final style = Theme.of(
      context,
    ).textTheme.bodySmall?.copyWith(color: colors.onSurfaceDim);
    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: AppSpacing.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ExcludeSemantics(
            child: Icon(
              CitationMarker.glyphReported,
              size: MediaQuery.textScalerOf(context).scale(16),
              color: colors.link,
            ),
          ),
          const SizedBox(width: AppSpacing.xxs),
          Expanded(
            child: Text(
              l10n.readerLegendReported(
                l10n.reliabilityReported,
                l10n.reliabilityExplainReported,
              ),
              style: style,
            ),
          ),
        ],
      ),
    );
  }
}

/// Badge and source marker under a claim.
class _ClaimFooter extends StatelessWidget {
  const _ClaimFooter({
    required this.reliability,
    required this.citations,
    required this.provisional,
    required this.showBadge,
    required this.onCitations,
    this.passage,
  });

  final Reliability reliability;
  final List<Citation> citations;
  final bool provisional;
  final bool showBadge;
  final OpenCitations onCitations;
  final String? passage;

  @override
  Widget build(BuildContext context) {
    if (!showBadge && citations.isEmpty) return const SizedBox.shrink();
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (showBadge)
          Flexible(
            child: ReliabilityBadge(reliability, provisional: provisional),
          ),
        if (citations.isNotEmpty)
          CitationMarker(
            count: citations.length,
            onPressed: () =>
                onCitations(citations, reliability, passage: passage),
          ),
      ],
    );
  }
}

/// A framed block with a kicker: lessons, quotations, disputes.
class _Callout extends StatelessWidget {
  const _Callout({
    required this.kicker,
    required this.child,
    this.icon,
    this.accent,
    this.color,
    this.trailing,
  });

  final String kicker;
  final Widget child;
  final IconData? icon;

  /// At the end of the kicker row: a quotation's badge and source mark,
  /// which there cost no row of their own.
  final Widget? trailing;

  /// The start-edge rule colour; the hairline colour by default.
  final Color? accent;

  /// The panel's ground; the card tone by default.
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final colors = SuhbaColors.of(context);
    final icon = this.icon;
    // A Material (not a plain coloured box) so ink from the markers and the
    // dispute's expansion tile shows. The start-edge rule is a positioned
    // strip: a rounded box cannot have a border on one side only.
    // A hairline edges the panel: a card is only a step off the page.
    return Material(
      color: color ?? colors.surfaceAlt,
      shape: RoundedRectangleBorder(
        borderRadius: const BorderRadius.all(AppRadii.md),
        side: BorderSide(color: colors.line),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          PositionedDirectional(
            start: 0,
            top: 0,
            bottom: 0,
            width: 3,
            child: ColoredBox(color: accent ?? colors.line),
          ),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    if (icon != null) ...[
                      Icon(icon, size: 18, color: colors.accentText),
                      const SizedBox(width: AppSpacing.xxs),
                    ],
                    Expanded(
                      child: Text(
                        kicker,
                        style: SuhbaTextStyles.of(context).kicker,
                      ),
                    ),
                    ?trailing,
                  ],
                ),
                const SizedBox(height: AppSpacing.xs),
                child,
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _QuranQuote extends ConsumerWidget {
  const _QuranQuote({required this.quranRef, this.note, this.textSize});

  final QuranRef quranRef;
  final String? note;

  /// The reader's chosen body size; verses are drawn a little larger.
  final double? textSize;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final format = DisplayFormatter.of(context);
    final colors = SuhbaColors.of(context);
    final textTheme = Theme.of(context).textTheme;
    final base = SuhbaTextStyles.of(context).quran;
    final style = textSize == null
        ? base
        // Verses keep their step above the reader's chosen size.
        : base.copyWith(
            fontSize:
                textSize! *
                base.fontSize! /
                SuhbaTextStyles.of(context).reading.fontSize!,
          );
    final note = this.note;
    final verses = ref.watch(quranVersesProvider);
    final passage = verses.value?.passage(quranRef);
    return _Callout(
      kicker: l10n.quranReference(format.quranRef(quranRef)),
      icon: Icons.menu_book_outlined,
      accent: colors.accent,
      color: colors.verseSurface,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (passage != null) ...[
            if (verses.requireValue.basmalaAbove(quranRef) case final b?)
              Text(b, style: style, textAlign: TextAlign.center),
            Text.rich(
              TextSpan(
                children: [
                  for (final (ayah: number, :text) in passage) ...[
                    TextSpan(text: '$text '),
                    // An ornate bracket pair around the ayah's number.
                    TextSpan(
                      text: '\uFD3F${format.integer(number)}\uFD3E ',
                      style: TextStyle(color: colors.accentText),
                    ),
                  ],
                ],
              ),
              style: style,
              // A verse is set like an inscription, centred in its panel.
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.xxs),
            Text(
              l10n.quranTextSource,
              style: textTheme.bodySmall?.copyWith(color: colors.onSurfaceDim),
            ),
          ] else if (!verses.isLoading)
            Text(
              l10n.quranTextPending,
              style: textTheme.bodySmall?.copyWith(color: colors.onSurfaceDim),
            ),
          if (note != null) ...[
            const SizedBox(height: AppSpacing.xs),
            Text(note, style: textTheme.bodyMedium),
          ],
        ],
      ),
    );
  }
}

class _Quote extends StatelessWidget {
  const _Quote({
    required this.kicker,
    required this.text,
    required this.summary,
    required this.textStyle,
    required this.summaryStyle,
    required this.footer,
    this.grading,
  });

  final String kicker;

  /// The exact wording, or null while it is pending from the source.
  final String? text;
  final String? summary;
  final TextStyle textStyle;
  final TextStyle summaryStyle;
  final Widget footer;
  final Grading? grading;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = SuhbaColors.of(context);
    final textTheme = Theme.of(context).textTheme;
    final text = this.text;
    final summary = this.summary;
    final grading = this.grading;
    return _Callout(
      kicker: kicker,
      icon: Icons.format_quote_outlined,
      accent: colors.established,
      trailing: footer,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (text != null) ...[
            // The summary stays as a lead-in: it names who said what, and
            // when, which an excerpt of the wording may not.
            if (summary != null) ...[
              Text(
                summary,
                style: textTheme.bodySmall?.copyWith(
                  color: colors.onSurfaceDim,
                ),
              ),
              const SizedBox(height: AppSpacing.xxs),
            ],
            Text('«$text»', style: textStyle),
          ] else ...[
            if (summary != null) Text(summary, style: summaryStyle),
            const SizedBox(height: AppSpacing.xxs),
            Text(
              l10n.quoteTextPending,
              style: textTheme.bodySmall?.copyWith(color: colors.onSurfaceDim),
            ),
          ],
          if (grading != null)
            Text(
              l10n.citationGrading(switch (grading.grade) {
                HadithGrade.sahih => l10n.gradeSahih,
                HadithGrade.hasan => l10n.gradeHasan,
                HadithGrade.daif => l10n.gradeDaif,
              }, grading.gradedBy.of(context)),
              style: textTheme.bodySmall?.copyWith(color: colors.established),
            ),
        ],
      ),
    );
  }
}

class _DisputeNote extends StatelessWidget {
  const _DisputeNote({
    required this.intro,
    required this.opinions,
    required this.textStyle,
    required this.provisional,
    required this.onCitations,
  });

  final String intro;
  final List<Opinion> opinions;
  final TextStyle textStyle;
  final bool provisional;
  final OpenCitations onCitations;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final format = DisplayFormatter.of(context);
    final colors = SuhbaColors.of(context);
    return _Callout(
      kicker: l10n.disputeLabel,
      icon: Icons.call_split,
      accent: colors.disputed,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(intro, style: textStyle),
          ReliabilityBadge(Reliability.disputed, provisional: provisional),
          Theme(
            data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
            child: ExpansionTile(
              tilePadding: EdgeInsets.zero,
              childrenPadding: EdgeInsets.zero,
              expandedCrossAxisAlignment: CrossAxisAlignment.start,
              title: Text(
                l10n.disputeShowOpinions(format.integer(opinions.length)),
                style: Theme.of(context).textTheme.labelLarge,
              ),
              children: [
                for (var i = 0; i < opinions.length; i++)
                  Padding(
                    padding: const EdgeInsetsDirectional.only(
                      bottom: AppSpacing.sm,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.disputeOpinion(format.integer(i + 1)),
                          style: SuhbaTextStyles.of(context).kicker,
                        ),
                        Text(opinions[i].text.of(context), style: textStyle),
                        if (opinions[i].citations.isNotEmpty)
                          CitationMarker(
                            count: opinions[i].citations.length,
                            onPressed: () => onCitations(
                              opinions[i].citations,
                              Reliability.disputed,
                              passage:
                                  '$intro\n'
                                  '${opinions[i].text.of(context)}',
                            ),
                          ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// «مبنيّ على: …», a link from a lesson to a passage it is drawn from.
class _LessonSource extends StatelessWidget {
  const _LessonSource({required this.title, required this.onTap});

  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = SuhbaColors.of(context);
    return Semantics(
      link: true,
      label: l10n.lessonBasedOn(title),
      excludeSemantics: true,
      onTap: onTap,
      child: InkWell(
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            minHeight: kMinInteractiveDimension,
          ),
          child: Row(
            children: [
              Icon(Icons.subdirectory_arrow_left, size: 18, color: colors.link),
              const SizedBox(width: AppSpacing.xxs),
              Flexible(
                child: Text(
                  l10n.lessonBasedOn(title),
                  style: Theme.of(
                    context,
                  ).textTheme.labelMedium?.copyWith(color: colors.link),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A paragraph's text with its glossary links (E3) and its source [mark].
/// Owns the links' tap recognizers.
///
/// The mark is set with the paragraph's last word, as one unbreakable
/// piece: a line can then break before that word but never between it and
/// the mark, so the mark is never left alone on a line of its own. (A
/// no-break space does not do this: the text layout always allows a break
/// beside an inline widget.)
class _ParagraphText extends StatefulWidget {
  const _ParagraphText({
    required this.text,
    required this.terms,
    required this.style,
    this.mark,
  });

  final String text;
  final List<TermMatch> terms;
  final TextStyle style;
  final Widget? mark;

  @override
  State<_ParagraphText> createState() => _ParagraphTextState();
}

class _ParagraphTextState extends State<_ParagraphText> {
  final _recognizers = <TapGestureRecognizer>[];

  void _release() {
    for (final r in _recognizers) {
      r.dispose();
    }
    _recognizers.clear();
  }

  @override
  void dispose() {
    _release();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    _release();
    final mark = widget.mark;
    if (widget.terms.isEmpty && mark == null) {
      return Text(widget.text, style: widget.style);
    }
    if (mark == null) {
      return Text.rich(
        TextSpan(
          children: linkedSpans(
            context,
            widget.text,
            widget.terms,
            _recognizers,
          ),
        ),
        style: widget.style,
      );
    }
    // The last word travels with the mark, unless a glossary link reaches
    // into it (a link must stay text) or the paragraph is one word.
    final text = widget.text.trimRight();
    final cut = text.lastIndexOf(' ') + 1;
    final split = cut > 0 && widget.terms.every((t) => t.end <= cut);
    final head = split ? text.substring(0, cut) : '$text ';
    final spans = linkedSpans(context, head, widget.terms, _recognizers);
    if (split) {
      // To a screen reader the paragraph is still one sentence: the last
      // stretch of text speaks for the word that travels with the mark.
      final last = spans.removeLast() as TextSpan;
      spans.add(
        TextSpan(
          text: last.text,
          semanticsLabel: '${last.text}${text.substring(cut)}',
        ),
      );
    }
    return Text.rich(
      TextSpan(
        children: [
          ...spans,
          if (split)
            WidgetSpan(
              alignment: PlaceholderAlignment.baseline,
              baseline: TextBaseline.alphabetic,
              // The paragraph scales its inline widgets with its text.
              child: MediaQuery.withNoTextScaling(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    ExcludeSemantics(
                      child: Text(
                        text.substring(cut),
                        style: DefaultTextStyle.of(
                          context,
                        ).style.merge(widget.style),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.xxs),
                    mark,
                  ],
                ),
              ),
            )
          else
            WidgetSpan(alignment: PlaceholderAlignment.middle, child: mark),
        ],
      ),
      style: widget.style,
    );
  }
}
