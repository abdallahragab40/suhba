import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:suhba/app/router/app_router.dart';
import 'package:suhba/core/analytics/analytics_service.dart';

/// Tells analytics which screen is in front. A listener on the router rather
/// than a navigator observer: changing tabs pushes nothing.
final screenTrackingProvider = Provider<void>((ref) {
  final router = ref.watch(appRouterProvider);
  final analytics = ref.watch(analyticsProvider);
  final delegate = router.routerDelegate;
  String? last;

  void onRoute() {
    final found = delegate.currentConfiguration.isNotEmpty;
    final path = found ? router.state.uri.path : '';
    if (path == last) return;
    last = path;
    analytics.screen(
      found
          ? AnalyticsScreens.ofRoute(router.state.fullPath)
          : AnalyticsScreens.notFound,
    );
  }

  delegate.addListener(onRoute);
  ref.onDispose(() => delegate.removeListener(onRoute));
});
