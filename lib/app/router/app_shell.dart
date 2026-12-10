import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:suhba/app/router/routes.dart';
import 'package:suhba/core/design_system/tokens/app_icons.dart';
import 'package:suhba/core/feedback/haptics.dart';
import 'package:suhba/core/l10n/generated/app_localizations.dart';
import 'package:suhba/features/narration/presentation/narration_bar.dart';

/// The navigation shell: a bottom bar on phones and a rail on wide screens.
/// In RTL the first destination (home) sits on the right (or the top of the
/// rail). Each destination keeps its own navigation stack.
class AppShell extends StatelessWidget {
  const AppShell({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  static const homeBranch = 0;

  /// From this width the destinations move to a side rail.
  static const railBreakpoint = 840.0;

  /// Largest text scale for destination labels. Five labels share a phone's
  /// width; past this they wrap mid-word. Screen readers still get the full
  /// label, and every other screen keeps the reader's text size.
  static const maxLabelScale = 1.1;

  /// Lays the destinations one above the other, only the current one shown,
  /// as `StatefulShellRoute.indexedStack` does. The others stay alive with
  /// their tickers and heroes off: two destinations may show the same
  /// companion at once (Home's companion of the day, the directory), and a
  /// route opened above the tabs must find each hero tag only once.
  static Widget branchContainer(
    BuildContext context,
    StatefulNavigationShell shell,
    List<Widget> children,
  ) => IndexedStack(
    index: shell.currentIndex,
    children: [
      for (var i = 0; i < children.length; i++)
        Offstage(
          offstage: i != shell.currentIndex,
          child: TickerMode(
            enabled: i == shell.currentIndex,
            child: HeroMode(
              enabled: i == shell.currentIndex,
              child: children[i],
            ),
          ),
        ),
    ],
  );

  void _select(BuildContext context, int index) {
    Haptics.selection(context);
    // Tapping the current destination again returns it to its root.
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final onHome = navigationShell.currentIndex == homeBranch;
    final destinations = [
      (Icons.home_outlined, Icons.home, l10n.tabHome),
      (Icons.auto_stories_outlined, Icons.auto_stories, l10n.tabSeerah),
      (AppIcons.companions, AppIcons.companionsSelected, l10n.tabCompanions),
      (AppIcons.prophets, AppIcons.prophetsSelected, l10n.tabProphets),
      (Icons.explore_outlined, Icons.explore, l10n.tabExplore),
    ];
    final wide = MediaQuery.sizeOf(context).width >= railBreakpoint;

    return PopScope(
      // Back from another destination's root goes home before leaving.
      canPop: onHome,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) navigationShell.goBranch(homeBranch);
      },
      child: wide
          ? Scaffold(
              body: Row(
                children: [
                  MediaQuery.withClampedTextScaling(
                    maxScaleFactor: maxLabelScale,
                    child: NavigationRail(
                      selectedIndex: navigationShell.currentIndex,
                      onDestinationSelected: (i) => _select(context, i),
                      labelType: NavigationRailLabelType.all,
                      destinations: [
                        for (final (icon, selected, label) in destinations)
                          NavigationRailDestination(
                            icon: Icon(icon),
                            selectedIcon: Icon(selected),
                            label: Text(label),
                          ),
                      ],
                    ),
                  ),
                  const VerticalDivider(width: 1),
                  Expanded(
                    child: Column(
                      children: [
                        Expanded(child: navigationShell),
                        const NarrationBar(atScreenEdge: true),
                      ],
                    ),
                  ),
                ],
              ),
            )
          : Scaffold(
              body: navigationShell,
              bottomNavigationBar: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const NarrationBar(),
                  MediaQuery.withClampedTextScaling(
                    maxScaleFactor: maxLabelScale,
                    child: NavigationBar(
                      selectedIndex: navigationShell.currentIndex,
                      onDestinationSelected: (i) => _select(context, i),
                      destinations: [
                        for (final (icon, selected, label) in destinations)
                          NavigationDestination(
                            icon: Icon(icon),
                            selectedIcon: Icon(selected),
                            label: label,
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}

/// The app bar actions every destination shares: search, then settings
/// (which is no longer a destination of its own).
List<Widget> shellActions(BuildContext context) {
  final l10n = AppLocalizations.of(context);
  return [
    IconButton(
      tooltip: l10n.searchTooltip,
      icon: const Icon(Icons.search),
      onPressed: () => context.push(AppRoutes.search),
    ),
    IconButton(
      tooltip: l10n.tabSettings,
      icon: const Icon(Icons.settings_outlined),
      onPressed: () => context.push(AppRoutes.settings),
    ),
  ];
}
