import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:suhba/core/design_system/theme/app_theme.dart';
import 'package:suhba/core/design_system/tokens/spacing.dart';
import 'package:suhba/core/design_system/tokens/suhba_colors.dart';
import 'package:suhba/core/design_system/tokens/typography.dart';
import 'package:suhba/core/design_system/widgets/brand_mark.dart';
import 'package:suhba/core/design_system/widgets/scene_backdrop.dart';
import 'package:suhba/core/l10n/generated/app_localizations.dart';
import 'package:suhba/features/app_update/presentation/open_store_page.dart';

/// Says that the store has a newer version and offers to open its page
/// there. Never forced: everything in the app works without the update, so
/// «لاحقًا» and Back both return to the app. Drawn like the welcome screens.
class UpdatePage extends ConsumerWidget {
  const UpdatePage({super.key});

  /// The scene's height; on a screen too short for [_minArt] it is left out.
  static const _minArt = 120.0;
  static const _maxArt = 260.0;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return Theme(
      data: AppTheme.featureOf(context),
      child: Builder(
        builder: (context) {
          final theme = Theme.of(context);
          final scheme = theme.colorScheme;
          final styles = SuhbaTextStyles.of(context);
          return AnnotatedRegion<SystemUiOverlayStyle>(
            // Light status bar text on the green.
            value: SystemUiOverlayStyle.light,
            child: Scaffold(
              backgroundColor: scheme.surface,
              body: SafeArea(
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxWidth:
                          AppSpacing.readingMaxWidth + 2 * AppSpacing.gutter,
                    ),
                    child: Padding(
                      padding: const EdgeInsetsDirectional.fromSTEB(
                        AppSpacing.gutter,
                        AppSpacing.md,
                        AppSpacing.gutter,
                        AppSpacing.lg,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(
                            child: LayoutBuilder(
                              builder: (context, box) {
                                final art = (box.maxHeight * 0.42).clamp(
                                  0.0,
                                  _maxArt,
                                );
                                return SingleChildScrollView(
                                  child: ConstrainedBox(
                                    constraints: BoxConstraints(
                                      minHeight: box.maxHeight,
                                    ),
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.stretch,
                                      children: [
                                        if (art >= _minArt) ...[
                                          _Art(height: art),
                                          const SizedBox(height: AppSpacing.xl),
                                        ],
                                        Text(
                                          l10n.updateKicker,
                                          style: styles.kicker.copyWith(
                                            color: SuhbaColors.of(
                                              context,
                                            ).accent,
                                          ),
                                        ),
                                        const SizedBox(height: AppSpacing.xs),
                                        Semantics(
                                          header: true,
                                          child: Text(
                                            l10n.updateTitle,
                                            style: theme.textTheme.displaySmall
                                                ?.copyWith(
                                                  color: scheme.onSurface,
                                                ),
                                            textScaler:
                                                AppTypography.displayScaler(
                                                  context,
                                                ),
                                          ),
                                        ),
                                        const SizedBox(height: AppSpacing.md),
                                        Text(
                                          l10n.updateBody,
                                          style: styles.reading.copyWith(
                                            color: scheme.onSurface,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                          const SizedBox(height: AppSpacing.md),
                          FilledButton(
                            onPressed: () => openStorePage(context, ref),
                            child: Text(l10n.updateFrom(updateStoreName)),
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          TextButton(
                            onPressed: () => Navigator.of(context).pop(),
                            child: Text(l10n.updateLater),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _Art extends StatelessWidget {
  const _Art({required this.height});

  final double height;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: SizedBox(
        height: height,
        child: Stack(
          fit: StackFit.expand,
          children: [
            const SceneBackdrop(kind: SceneKind.nightDesert),
            Align(
              alignment: const Alignment(0, -0.35),
              child: BrandMark(size: height),
            ),
          ],
        ),
      ),
    ),
  );
}
