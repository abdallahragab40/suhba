import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:suhba/app/router/routes.dart';
import 'package:suhba/core/design_system/tokens/app_icons.dart';
import 'package:suhba/core/design_system/tokens/spacing.dart';
import 'package:suhba/core/design_system/widgets/empty_state.dart';
import 'package:suhba/core/design_system/widgets/error_view.dart';
import 'package:suhba/core/design_system/widgets/loading_skeleton.dart';
import 'package:suhba/core/format/display_formatter.dart';
import 'package:suhba/core/l10n/generated/app_localizations.dart';
import 'package:suhba/core/result/failure.dart';
import 'package:suhba/core/text/honorifics.dart';
import 'package:suhba/features/bookmarks/domain/bookmark.dart';
import 'package:suhba/features/reading_progress/domain/reading_progress.dart';
import 'package:suhba/features/seerah/presentation/seerah_passage.dart';
import 'package:suhba/shared/content/domain/prophets.dart';
import 'package:suhba/shared/content/presentation/content_text.dart';
import 'package:suhba/shared/content/presentation/record_links.dart';
import 'package:suhba/shared/content/providers.dart';

/// One passage of a prophet's story, in the Seerah's reader: tracked
/// position, bookmark, contents, sources, and the passages before and
/// after it (the last one leads on to the next prophet).
class ProphetSectionPage extends ConsumerWidget {
  const ProphetSectionPage({
    required this.prophetId,
    required this.sectionId,
    super.key,
  });

  final String prophetId;
  final String sectionId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final prophet = ref.watch(prophetProvider(prophetId));
    final index = ref.watch(prophetsIndexProvider);

    Widget message(Widget body) => Scaffold(appBar: AppBar(), body: body);
    Widget notFound() => message(
      EmptyState(icon: AppIcons.prophets, title: l10n.prophetSectionNotFound),
    );

    return switch ((prophet, index)) {
      (AsyncData(value: final p), AsyncData(value: final i)) => switch (p
          .sections
          .indexWhere((s) => s.id == sectionId)) {
        -1 => notFound(),
        final at => _Section(prophet: p, index: i, at: at),
      },
      (AsyncError(error: NotFoundFailure()), _) => notFound(),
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

class _Section extends StatelessWidget {
  const _Section({
    required this.prophet,
    required this.index,
    required this.at,
  });

  final Prophet prophet;
  final ProphetsIndex index;
  final int at;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final format = DisplayFormatter.of(context);
    final p = prophet;
    final s = p.sections[at];
    final name = '${p.name.of(context)} ${Honorifics.alayhiSalam}';
    final previous = at > 0 ? p.sections[at - 1] : null;
    final next = at < p.sections.length - 1 ? p.sections[at + 1] : null;
    final order = index.prophets.indexWhere((x) => x.id == p.id);
    final nextProphet = order >= 0 && order < index.prophets.length - 1
        ? index.prophets[order + 1]
        : null;
    void open(ProphetSection to) =>
        context.replace(AppRoutes.prophetSection(p.id, to.id));

    return SeerahPassageReader(
      target: ProgressTarget.prophetSection,
      bookmarkTarget: BookmarkTarget.prophetSection,
      parentId: p.id,
      id: s.id,
      revision: s.revision,
      appBarTitle: name,
      kicker: l10n.prophetSectionOf(
        name,
        format.integer(at + 1),
        format.integer(p.sections.length),
      ),
      title: s.title.of(context),
      abstract: at == 0 ? p.summary.of(context) : null,
      blocks: s.blocks,
      review: p.review,
      contentsLabel: name,
      contents: [
        for (final (i, x) in p.sections.indexed)
          (
            id: x.id,
            title: '${format.integer(i + 1)}. ${x.title.of(context)}',
            route: AppRoutes.prophetSection(p.id, x.id),
          ),
      ],
      related: [
        if (at == p.sections.length - 1 && p.placeIds.isNotEmpty) ...[
          LinkGroupTitle(l10n.relatedPlaces),
          PlaceChips(ids: p.placeIds),
        ],
      ],
      previous: previous == null
          ? null
          : (
              label: l10n.prophetPreviousPassage,
              title: previous.title.of(context),
              open: () => open(previous),
            ),
      next: next != null
          ? (
              label: l10n.prophetNextPassage,
              title: next.title.of(context),
              open: () => open(next),
            )
          : nextProphet != null
          ? (
              label: l10n.prophetNext,
              title:
                  '${nextProphet.name.of(context)} ${Honorifics.alayhiSalam}',
              open: () => context.replace(AppRoutes.prophet(nextProphet.id)),
            )
          : (
              label: l10n.prophetsSealKicker,
              title: l10n.prophetsSealTitle,
              open: () => context.go(AppRoutes.seerah),
            ),
    );
  }
}
