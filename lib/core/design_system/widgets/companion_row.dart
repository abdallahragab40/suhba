import 'package:flutter/material.dart';
import 'package:suhba/core/design_system/tokens/spacing.dart';
import 'package:suhba/core/design_system/tokens/suhba_colors.dart';
import 'package:suhba/core/design_system/widgets/companion_card.dart';
import 'package:suhba/core/design_system/widgets/draft_badge.dart';

/// A companion in a scannable list (review F07): a picture from the
/// companion's life, the name, the honorific, and one line of kunya and titles.
/// About a third of a [CompanionCard]'s height.
class CompanionRow extends StatelessWidget {
  const CompanionRow({
    required this.name,
    required this.honorific,
    required this.picture,
    this.subtitle,
    this.depth,
    this.isDraft = false,
    this.isPreliminary = false,
    this.onTap,
    this.heroTag,
    super.key,
  });

  final String name;
  final String honorific;

  /// Filled into [pictureSize]; decoration only.
  final Widget picture;
  final String? subtitle;

  /// "تعريف موجز"; nothing for a full biography.
  final String? depth;
  final bool isDraft;
  final bool isPreliminary;
  final VoidCallback? onTap;

  /// Shared with the profile header for the hero transition.
  final Object? heroTag;

  static const pictureSize = Size(80, 64);

  /// The name in a row: the title face, a step above the subtitle; the
  /// hero grows it into the profile header.
  static TextStyle? nameStyle(BuildContext context) =>
      Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 17);

  @override
  Widget build(BuildContext context) {
    final colors = SuhbaColors.of(context);
    final textTheme = Theme.of(context).textTheme;
    final subtitle = this.subtitle;
    final depth = this.depth;

    Widget nameText = Text(name, style: nameStyle(context));
    if (heroTag != null) {
      nameText = Hero(
        tag: heroTag!,
        child: Material(type: MaterialType.transparency, child: nameText),
      );
    }

    return MergeSemantics(
      child: InkWell(
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 64),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.sm,
              vertical: AppSpacing.sm,
            ),
            child: Row(
              children: [
                ExcludeSemantics(
                  child: SizedBox.fromSize(size: pictureSize, child: picture),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      nameText,
                      Text(
                        honorific,
                        style: textTheme.labelSmall?.copyWith(
                          color: colors.link,
                        ),
                      ),
                      if (subtitle != null && subtitle.isNotEmpty) ...[
                        const SizedBox(height: 2),
                        Text(
                          subtitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.bodySmall?.copyWith(
                            color: colors.onSurfaceDim,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                if (depth != null) ...[
                  const SizedBox(width: AppSpacing.xs),
                  Text(
                    depth,
                    style: textTheme.labelSmall?.copyWith(
                      color: colors.onSurfaceDim,
                    ),
                  ),
                ],
                if (isDraft) ...[
                  const SizedBox(width: AppSpacing.xs),
                  DraftBadge.mark(preliminary: isPreliminary),
                ],
                const SizedBox(width: AppSpacing.xxs),
                ExcludeSemantics(
                  child: Icon(
                    Icons.chevron_right,
                    size: 20,
                    color: colors.onSurfaceDim,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
