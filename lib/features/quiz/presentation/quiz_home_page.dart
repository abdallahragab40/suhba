import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:suhba/app/router/routes.dart';
import 'package:suhba/core/design_system/theme/app_theme.dart';
import 'package:suhba/core/design_system/tokens/app_icons.dart';
import 'package:suhba/core/design_system/tokens/motion.dart';
import 'package:suhba/core/design_system/tokens/radii.dart';
import 'package:suhba/core/design_system/tokens/spacing.dart';
import 'package:suhba/core/design_system/tokens/suhba_colors.dart';
import 'package:suhba/core/design_system/tokens/typography.dart';
import 'package:suhba/core/design_system/widgets/scene_backdrop.dart';
import 'package:suhba/core/format/display_formatter.dart';
import 'package:suhba/core/l10n/generated/app_localizations.dart';
import 'package:suhba/features/quiz/domain/quiz_question.dart';
import 'package:suhba/features/quiz/presentation/quiz_providers.dart';
import 'package:suhba/features/review/presentation/review_page.dart';
import 'package:suhba/features/review/presentation/review_providers.dart';
import 'package:suhba/shared/content/providers.dart';

/// The quiz's front page: what it is, and a card for each mode with the
/// best result so far. The cards slide in one after another.
class QuizHomePage extends ConsumerStatefulWidget {
  const QuizHomePage({super.key});

  @override
  ConsumerState<QuizHomePage> createState() => _QuizHomePageState();
}

class _QuizHomePageState extends ConsumerState<QuizHomePage>
    with SingleTickerProviderStateMixin {
  late final _entrance = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _entrance.value = 1;
    } else if (_entrance.value == 0 && !_entrance.isAnimating) {
      _entrance.forward();
    }
  }

  @override
  void dispose() {
    _entrance.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final best = ref.watch(quizBestProvider);
    final hasDue = ref.watch(dueReviewsProvider).value?.isNotEmpty ?? false;
    final modes = [
      (
        QuizMode.mixed,
        l10n.quizModeMixed,
        l10n.quizModeMixedHint,
        Icons.shuffle,
      ),
      (
        QuizMode.companions,
        l10n.quizModeCompanions,
        l10n.quizModeCompanionsHint,
        AppIcons.companions,
      ),
      (
        QuizMode.seerah,
        l10n.quizModeSeerah,
        l10n.quizModeSeerahHint,
        Icons.auto_stories_outlined,
      ),
      (
        QuizMode.prophets,
        l10n.quizModeProphets,
        l10n.quizModeProphetsHint,
        AppIcons.prophets,
      ),
    ];

    final feature = AppTheme.featureOf(context);
    final ground = feature.colorScheme.surface;
    final onGround = feature.colorScheme.onSurface;
    final dim = feature.extension<SuhbaColors>()!.onSurfaceDim;
    return Theme(
      data: feature,
      child: AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle.light,
        child: Scaffold(
          backgroundColor: ground,
          body: CustomScrollView(
            slivers: [
              SliverAppBar(
                pinned: true,
                expandedHeight: 240,
                backgroundColor: ground,
                flexibleSpace: FlexibleSpaceBar(
                  background: Stack(
                    fit: StackFit.expand,
                    children: [
                      const SceneBackdrop(kind: SceneKind.nightDesert),
                      // A scrim, so the title reads over the dunes.
                      DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            stops: const [0.25, 1],
                            colors: [
                              ground.withValues(alpha: 0),
                              ground.withValues(alpha: 0.92),
                            ],
                          ),
                        ),
                      ),
                      PositionedDirectional(
                        start: AppSpacing.gutter,
                        end: AppSpacing.gutter,
                        bottom: AppSpacing.lg,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Semantics(
                              header: true,
                              child: Text(
                                textScaler: AppTypography.displayScaler(
                                  context,
                                ),
                                l10n.quizTitle,
                                style: Theme.of(context).textTheme.displaySmall
                                    ?.copyWith(color: onGround),
                              ),
                            ),
                            const SizedBox(height: AppSpacing.xs),
                            Text(
                              l10n.quizSubtitle,
                              style: SuhbaTextStyles.of(
                                context,
                              ).reading.copyWith(color: onGround),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.all(AppSpacing.gutter),
                sliver: SliverList.list(
                  children: [
                    if (hasDue) const DueReviewTile(),
                    for (var i = 0; i < modes.length; i++)
                      _Entrance(
                        animation: CurvedAnimation(
                          parent: _entrance,
                          // Each card starts a step after the last, and
                          // the last ends with the animation.
                          curve: Interval(
                            i * 0.45 / modes.length,
                            0.55 + i * 0.45 / modes.length,
                            curve: AppMotion.easeStandard,
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: AppSpacing.md),
                          child: _ModeCard(
                            title: modes[i].$2,
                            hint: modes[i].$3,
                            icon: modes[i].$4,
                            best: best[modes[i].$1],
                            onTap: () => context.push(
                              AppRoutes.quizPlay(modes[i].$1.name),
                            ),
                          ),
                        ),
                      ),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.school_outlined),
                      title: Text(l10n.learnedTitle),
                      onTap: () => context.push(AppRoutes.learned),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      (ref.watch(contentManifestProvider).value?.isDraft ??
                              true)
                          ? l10n.quizNote
                          : l10n.quizNotePublished,
                      style: Theme.of(
                        context,
                      ).textTheme.bodySmall?.copyWith(color: dim),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Entrance extends StatelessWidget {
  const _Entrance({required this.animation, required this.child});

  final Animation<double> animation;
  final Widget child;

  @override
  Widget build(BuildContext context) => FadeTransition(
    opacity: animation,
    child: SlideTransition(
      position: Tween(
        begin: const Offset(0, 0.25),
        end: Offset.zero,
      ).animate(animation),
      child: child,
    ),
  );
}

class _ModeCard extends StatelessWidget {
  const _ModeCard({
    required this.title,
    required this.hint,
    required this.icon,
    required this.best,
    required this.onTap,
  });

  final String title;
  final String hint;
  final IconData icon;
  final int? best;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final format = DisplayFormatter.of(context);
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final scheme = theme.colorScheme;
    final colors = SuhbaColors.of(context);
    final score = best;
    return Material(
      color: scheme.surfaceContainer,
      shape: RoundedRectangleBorder(
        borderRadius: const BorderRadius.all(AppRadii.lg),
        side: BorderSide(color: colors.line),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: scheme.surfaceContainerHighest,
                  border: Border.all(color: colors.accent),
                ),
                child: Icon(icon, color: colors.accent),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: textTheme.titleLarge?.copyWith(
                        color: scheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xxs),
                    Text(
                      hint,
                      style: textTheme.bodyMedium?.copyWith(
                        color: colors.onSurfaceDim,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      score == null
                          ? l10n.quizNoBest
                          : l10n.quizBest(
                              format.integer(score),
                              format.integer(10),
                            ),
                      style: textTheme.labelMedium?.copyWith(
                        color: colors.accent,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, color: colors.onSurfaceDim),
            ],
          ),
        ),
      ),
    );
  }
}
