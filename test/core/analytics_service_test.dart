import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:suhba/app/router/app_router.dart';
import 'package:suhba/core/analytics/analytics_service.dart';

import '../helpers/recording_usage.dart';

void main() {
  test(
    'nothing is sent before the reader agrees, or after a refusal',
    () async {
      final sent = RecordingUsage();
      final analytics = AnalyticsService(sent)
        ..screen('home')
        ..event(AnalyticsEvents.updateStoreOpened)
        ..report(StateError('early'), StackTrace.empty);
      await pumpEventQueue();
      expect(sent.log, isEmpty);

      await analytics.enable();
      // The screen already in front, then what follows.
      analytics.event(AnalyticsEvents.updateStoreOpened);
      expect(sent.log, [
        'start',
        'screen home',
        'event update_store_opened {}',
      ]);

      final off = analytics.disable();
      analytics.event(AnalyticsEvents.updateStoreOpened);
      await off;
      analytics.screen('quiz');
      expect(sent.log.skip(3), ['stop']);
    },
  );

  test('a backend that fails never reaches the app', () async {
    final analytics = AnalyticsService(RecordingUsage(fails: true));
    await analytics.enable();
    analytics.event(AnalyticsEvents.updateStoreOpened);
    await pumpEventQueue();
  });

  test('only slugs and fixed words leave in an event', () async {
    final sent = RecordingUsage();
    final analytics = AnalyticsService(sent);
    await analytics.enable();
    for (final typed in ['أبو بكر', 'me@example.com', 'two words', '']) {
      expect(
        () => analytics.event('x', {AnalyticsParams.contentId: typed}),
        throwsAssertionError,
      );
    }
    analytics.event('x', {AnalyticsParams.contentId: 'abu-bakr/early-life'});
    expect(sent.log.last, 'event x {content_id: abu-bakr/early-life}');
  });

  test('an error leaves without the data it quotes', () async {
    final sent = RecordingUsage();
    final analytics = AnalyticsService(sent);
    await analytics.enable();
    analytics.report(
      const FormatException('Unexpected character', '{"saved": "private"}', 3),
      StackTrace.empty,
      context: 'platform',
      fatal: true,
    );
    expect(sent.log.last, contains('Unexpected character'));
    expect(sent.log.last, isNot(contains('private')));
    expect(sent.log.last, endsWith('platform fatal'));
  });

  test('ranges', () {
    expect([0, 3, 4, 6, 7, 9, 10].map((s) => analyticsScoreRange(s, 10)), [
      '0_39',
      '0_39',
      '40_69',
      '40_69',
      '70_99',
      '70_99',
      '100',
    ]);
    expect([1, 5, 6, 11, 21].map(analyticsCardsRange), [
      '1_5',
      '1_5',
      '6_10',
      '11_20',
      'over_20',
    ]);
  });

  test('every route has a screen name, and every name a route', () {
    final router = buildAppRouter();
    addTearDown(router.dispose);
    final patterns = <String>{};
    void walk(List<RouteBase> routes, String parent) {
      for (final route in routes) {
        final path = route is! GoRoute
            ? parent
            : route.path.startsWith('/')
            ? route.path
            : '$parent/${route.path}';
        if (route is GoRoute) patterns.add(path);
        walk(route.routes, path);
      }
    }

    walk(router.configuration.routes, '');
    expect(patterns, isNotEmpty);
    for (final pattern in patterns) {
      expect(
        AnalyticsScreens.ofRoute(pattern),
        isNot(AnalyticsScreens.notFound),
        reason: pattern,
      );
    }
    expect(AnalyticsScreens.byRoute.keys.toSet().difference(patterns), isEmpty);
  });
}
