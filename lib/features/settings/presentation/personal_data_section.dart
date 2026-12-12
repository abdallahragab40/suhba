import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:suhba/core/database/app_database.dart';
import 'package:suhba/core/database/database_provider.dart';
import 'package:suhba/core/design_system/tokens/spacing.dart';
import 'package:suhba/core/format/display_formatter.dart';
import 'package:suhba/core/l10n/generated/app_localizations.dart';
import 'package:suhba/core/share/share_service.dart';
import 'package:suhba/features/bookmarks/presentation/bookmark_providers.dart';
import 'package:suhba/features/journeys/presentation/journey_providers.dart';
import 'package:suhba/features/personal_data/domain/reading_data_archive.dart';
import 'package:suhba/features/personal_data/presentation/reading_data_transfer.dart';
import 'package:suhba/features/reading_progress/presentation/progress_providers.dart';
import 'package:suhba/features/review/presentation/review_providers.dart';

/// The reader's own data on this device (E10): the reading history, export
/// and import of saved items, positions, review history and journeys, and
/// separate controls to clear reading history, saved items, or review and
/// journey progress. Clearing everything of a kind asks first, says how
/// much will go, and never touches the other kinds or the settings.
/// Importing says first what it will add, and asks before a journey started
/// again elsewhere takes the place of the progress made here.
class PersonalDataSection extends ConsumerWidget {
  const PersonalDataSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final format = DisplayFormatter.of(context);
    final progress = ref.watch(allProgressProvider).value?.length ?? 0;
    final journeys = ref.watch(journeyEnrollmentsProvider).value?.length ?? 0;
    final reviews = ref.watch(reviewItemsProvider).value?.length ?? 0;
    final saved = ref.watch(bookmarksProvider).value?.length ?? 0;
    final texts = l10n.countTexts(progress, format.integer(progress));
    final items = l10n.countItems(saved, format.integer(saved));

    return Column(
      children: [
        Builder(
          builder: (tile) => ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.ios_share),
            title: Text(l10n.settingsExport),
            subtitle: Text(l10n.settingsExportSubtitle),
            enabled: progress + saved + reviews + journeys > 0,
            onTap: () => _export(tile, ref),
          ),
        ),
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: const Icon(Icons.file_open_outlined),
          title: Text(l10n.settingsImport),
          subtitle: Text(l10n.settingsImportSubtitle),
          onTap: () => _import(context, ref),
        ),
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: const Icon(Icons.delete_sweep_outlined),
          title: Text(l10n.settingsClearHistory),
          subtitle: Text(progress == 0 ? l10n.settingsNothingToClear : texts),
          enabled: progress > 0,
          onTap: () => _confirmAndClear(
            context,
            title: l10n.clearHistoryTitle,
            message: l10n.clearHistoryMessage(texts),
            done: l10n.historyCleared,
            clear: ref.read(readingProgressRepositoryProvider).clearAll,
          ),
        ),
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: const Icon(Icons.bookmark_remove_outlined),
          title: Text(l10n.settingsClearSaved),
          subtitle: Text(saved == 0 ? l10n.settingsNothingToClear : items),
          enabled: saved > 0,
          onTap: () => _confirmAndClear(
            context,
            title: l10n.clearSavedTitle,
            message: l10n.clearSavedMessage(items),
            done: l10n.savedCleared,
            clear: ref.read(bookmarkRepositoryProvider).clearAll,
          ),
        ),
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: const Icon(Icons.school_outlined),
          title: Text(l10n.settingsClearLearning),
          subtitle: Text(
            reviews + journeys == 0
                ? l10n.settingsNothingToClear
                : l10n.settingsLearningCounts(
                    format.integer(reviews),
                    format.integer(journeys),
                  ),
          ),
          enabled: reviews + journeys > 0,
          onTap: () => _confirmAndClear(
            context,
            title: l10n.clearLearningTitle,
            message: l10n.clearLearningMessage,
            done: l10n.learningCleared,
            clear: () => clearLearningData(ref.read(appDatabaseProvider)),
          ),
        ),
      ],
    );
  }

  /// Whether the file was handed to the share sheet; says why if not.
  Future<bool> _export(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.maybeOf(context);
    final limit = _limit(context);
    try {
      await ref
          .read(readingDataTransferProvider)
          .export(
            subject: l10n.exportSubject(l10n.appTitle),
            origin: shareOriginOf(context),
          );
      return true;
    } on ExportTooLarge {
      messenger?.showSnackBar(
        SnackBar(content: Text(l10n.exportTooLarge(limit))),
      );
    } on Object {
      messenger?.showSnackBar(SnackBar(content: Text(l10n.exportFailed)));
    }
    return false;
  }

  Future<void> _import(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.maybeOf(context);
    final transfer = ref.read(readingDataTransferProvider);
    final ImportChoice choice;
    try {
      choice = await transfer.choose();
    } on Object {
      messenger?.showSnackBar(SnackBar(content: Text(l10n.importReadFailed)));
      return;
    }
    if (!context.mounted) return;
    switch (choice) {
      case ImportCancelled():
        return;
      case ImportRefused(:final problem, :final where):
        await showDialog<void>(
          context: context,
          builder: (dialogContext) => AlertDialog(
            title: Text(l10n.importRefusedTitle),
            content: Text(switch (problem) {
              ArchiveProblem.notJson => l10n.importRefusedNotJson,
              ArchiveProblem.tooLarge => l10n.importRefusedTooLarge(
                _limit(dialogContext),
              ),
              ArchiveProblem.notAnExport => l10n.importRefusedNotAnExport,
              ArchiveProblem.newerVersion => l10n.importRefusedNewer,
              ArchiveProblem.invalidRecord => l10n.importRefusedInvalid(
                // A technical path, kept in Latin script.
                '\u2066${where ?? ''}\u2069',
              ),
            }),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(dialogContext).pop(),
                child: Text(l10n.dialogOk),
              ),
            ],
          ),
        );
      case ImportReady(:final plan) when plan.isEmpty:
        messenger?.showSnackBar(SnackBar(content: Text(l10n.importNothingNew)));
      case ImportReady(:final plan):
        final names = plan.replacedJourneys.isEmpty
            ? const <String, String>{}
            : await _journeyNames(ref);
        while (true) {
          if (!context.mounted) return;
          final answer = await showDialog<_ImportAnswer>(
            context: context,
            builder: (_) => _ImportDialog(plan: plan, journeyNames: names),
          );
          if (answer == null || !context.mounted) return;
          if (answer == _ImportAnswer.import) break;
          // Exported (or not: the reason is shown), then asked again.
          if (!await _export(context, ref)) return;
        }
        try {
          final outcome = await transfer.apply(plan);
          messenger?.showSnackBar(
            SnackBar(
              content: Text(switch (outcome) {
                ImportOutcome.checked => l10n.importDone,
                ImportOutcome.unchecked => l10n.importDoneUnchecked,
              }),
            ),
          );
        } on Object {
          messenger?.showSnackBar(SnackBar(content: Text(l10n.importFailed)));
        }
    }
  }

  static String _limit(BuildContext context) =>
      DisplayFormatter.of(context).integer(ReadingDataArchive.maxMegabytes);

  Future<Map<String, String>> _journeyNames(WidgetRef ref) async {
    try {
      return {
        for (final j in await ref.read(journeysProvider.future))
          j.id: j.title.ar,
      };
    } on Object {
      return const {}; // The warning matters more than the names.
    }
  }

  Future<void> _confirmAndClear(
    BuildContext context, {
    required String title,
    required String message,
    required String done,
    required Future<int> Function() clear,
  }) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.maybeOf(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(dialogContext).colorScheme.error,
              foregroundColor: Theme.of(dialogContext).colorScheme.onError,
            ),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.clearConfirm),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    try {
      await clear();
      messenger?.showSnackBar(SnackBar(content: Text(done)));
    } on Object {
      messenger?.showSnackBar(
        SnackBar(content: Text(l10n.bookmarkUpdateFailed)),
      );
    }
  }
}

enum _ImportAnswer { import, exportFirst }

/// What importing [plan] will do. Journeys whose progress here is replaced
/// come first, each with the number of steps lost.
class _ImportDialog extends StatelessWidget {
  const _ImportDialog({required this.plan, required this.journeyNames});

  final ImportPlan plan;
  final Map<String, String> journeyNames;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final format = DisplayFormatter.of(context);
    final items = plan.newBookmarks.length;
    final texts = plan.progressToSave.length;
    final reviews = plan.reviewsToSave.length;
    final journeys = plan.changedJourneys;
    final replaced = plan.replacedJourneys;
    final warns = replaced.isNotEmpty;

    return AlertDialog(
      title: Text(l10n.importConfirmTitle),
      scrollable: true,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (warns) ...[
            Text(l10n.importReplacesJourneys(replaced.length)),
            const SizedBox(height: AppSpacing.xs),
            for (final r in replaced)
              Text(
                l10n.importReplacedSteps(
                  journeyNames[r.journeyId] ?? l10n.importUnknownJourney,
                  r.steps,
                  format.integer(r.steps),
                ),
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
            const SizedBox(height: AppSpacing.md),
          ],
          Text(
            [
              if (items + texts > 0)
                l10n.importConfirmMessage(
                  l10n.countItems(items, format.integer(items)),
                  l10n.countTexts(texts, format.integer(texts)),
                ),
              if (reviews > 0) l10n.importReviewCount(format.integer(reviews)),
              if (journeys > 0)
                l10n.importJourneyCount(format.integer(journeys)),
              if (warns) l10n.importKeepsRest else l10n.importKeepsAll,
            ].join('\n'),
          ),
          if (warns) ...[
            const SizedBox(height: AppSpacing.md),
            Text(l10n.importReplaceQuestion),
          ],
        ],
      ),
      actions: [
        if (warns)
          TextButton(
            onPressed: () =>
                Navigator.of(context).pop(_ImportAnswer.exportFirst),
            child: Text(l10n.importExportFirst),
          ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(_ImportAnswer.import),
          child: Text(warns ? l10n.importReplace : l10n.importConfirm),
        ),
      ],
    );
  }
}

/// Deletes review history and journey progress together; nothing else.
/// Returns the number of rows deleted.
Future<int> clearLearningData(AppDatabase db) => db.transaction(() async {
  final reviews = await db.delete(db.reviewItems).go();
  final steps = await db.delete(db.journeyProgressEntries).go();
  final journeys = await db.delete(db.journeyEnrollments).go();
  return reviews + steps + journeys;
});
