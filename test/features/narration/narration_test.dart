import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:suhba/app/router/routes.dart';
import 'package:suhba/core/storage/settings_store.dart';
import 'package:suhba/features/narration/domain/narration.dart';
import 'package:suhba/features/narration/domain/narration_player.dart';
import 'package:suhba/features/narration/presentation/narration_bar.dart';
import 'package:suhba/features/narration/presentation/narration_button.dart';
import 'package:suhba/features/narration/presentation/narration_controller.dart';
import 'package:suhba/features/settings/presentation/feedback_tile.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/content_bundle.dart';
import '../../helpers/fake_narration_player.dart';

final _index = jsonEncode({
  'seerah/beginning-of-revelation': {
    'file': 'seerah_beginning-of-revelation.m4a',
    'seconds': 60,
    'parts': [
      {'unit': 'name', 'start': 0.0},
      {'unit': 'block.0', 'start': 10.0},
      {'unit': 'block.1', 'start': 25.5},
    ],
  },
});

const _ten = Duration(seconds: 10);

void main() {
  final track = parseNarrationIndex(_index).values.single;

  group('a track', () {
    test('knows the line at a position', () {
      expect(track.partAt(Duration.zero), 0);
      expect(track.partAt(_ten), 1);
      expect(track.partAt(const Duration(seconds: 59)), 2);
      expect(track.parts[1].reads('block', 0), isTrue);
      expect(track.parts[1].reads('block', 1), isFalse);
      expect(track.parts[0].reads('block', 0), isFalse);
    });

    test('moves by lines, and first back to the start of this one', () {
      expect(track.lineFrom(Duration.zero, 1), _ten);
      expect(track.lineFrom(const Duration(seconds: 20), -1), _ten);
      expect(track.lineFrom(const Duration(seconds: 11), -1), Duration.zero);
      expect(track.lineFrom(Duration.zero, -1), Duration.zero);
      expect(track.lineFrom(const Duration(seconds: 30), 1), isNull);
    });
  });

  group('listening', () {
    late FakeNarrationPlayer player;
    late MemorySettingsStore settings;
    late ProviderContainer container;

    setUp(() {
      player = FakeNarrationPlayer();
      settings = MemorySettingsStore();
      container = ProviderContainer(
        overrides: [
          narrationPlayerProvider.overrideWithValue(player),
          settingsStoreProvider.overrideWithValue(settings),
        ],
      );
    });
    tearDown(() async {
      container.dispose();
      await player.close();
    });

    NarrationController controller() =>
        container.read(narrationProvider.notifier);
    Future<bool> start() =>
        controller().start(track, title: 'بدء الوحي', subtitle: 'السيرة');

    test('reopens a track where it was left', () async {
      await start();
      player.tell(PlayerStatus.playing, const Duration(seconds: 31));
      controller().close();
      expect(container.read(narrationProvider), isNull);

      await start();
      expect(
        player.calls,
        contains('load seerah/beginning-of-revelation at 31'),
      );
      expect(container.read(narrationProvider)?.playing, isTrue);
    });

    test('starts a finished track from the beginning', () async {
      await start();
      player
        ..tell(PlayerStatus.playing, const Duration(seconds: 31))
        ..tell(PlayerStatus.ended, track.duration);
      expect(container.read(narrationProvider), isNull);

      await start();
      expect(player.calls.where((c) => c.startsWith('load')), [
        'load seerah/beginning-of-revelation at 0',
        'load seerah/beginning-of-revelation at 0',
      ]);
    });

    test('closing it from the lock screen keeps the place', () async {
      await start();
      player
        ..tell(PlayerStatus.playing, const Duration(seconds: 12))
        ..tell(PlayerStatus.stopped, Duration.zero);
      expect(container.read(narrationProvider), isNull);
      await start();
      expect(
        player.calls,
        contains('load seerah/beginning-of-revelation at 12'),
      );
    });

    test('remembers the speed', () async {
      await start();
      controller()
        ..setSpeed(1.25)
        ..close();
      await start();
      expect(container.read(narrationProvider)?.speed, 1.25);
    });

    test('a recording that cannot play closes the player', () async {
      final reported = <FlutterErrorDetails>[];
      final previous = FlutterError.onError;
      FlutterError.onError = reported.add;
      addTearDown(() => FlutterError.onError = previous);
      player.broken = true;
      expect(await start(), isFalse);
      expect(container.read(narrationProvider), isNull);
      expect(reported, hasLength(1));
    });
  });

  testApp('a chapter is listened to, marked line by line', (tester) async {
    final player = FakeNarrationPlayer();
    final bundle = MemoryAssetBundle.builtContent();
    bundle.files['assets/narration/index.json'] = _index;
    await AppUnderTest(
      location: AppRoutes.seerahChapter('beginning-of-revelation'),
      bundle: bundle,
      overrides: [narrationPlayerProvider.overrideWithValue(player)],
    ).pump(tester);

    // While the film moves there is always a next frame, so nothing settles.
    Future<void> wait() async {
      for (var i = 0; i < 10; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
    }

    final watch = find.bySemanticsLabel('شاهد الفيلم');
    await tester.ensureVisible(watch);
    await tester.pumpAndSettle();
    await tester.tap(watch);
    await wait();
    expect(player.calls.last, 'play');

    Color? mark(int line) =>
        (tester
                    .widget<AnimatedContainer>(
                      find.descendant(
                        of: find.byWidgetPredicate(
                          (w) => w is NarrationHighlight && w.index == line,
                        ),
                        matching: find.byType(AnimatedContainer),
                      ),
                    )
                    .decoration!
                as BoxDecoration)
            .color;
    expect(mark(0)!.a, 0);
    player.tell(PlayerStatus.playing, _ten);
    await wait();
    expect(mark(0)!.a, 1);

    // The bar at the foot of the screen opens every control.
    await tester.tap(find.byTooltip('أغلق الاستماع').hitTestable());
    await tester.pumpAndSettle();
    expect(player.calls.last, 'stop');
    expect(find.byTooltip('أغلق الاستماع'), findsNothing);
  });

  testApp('a mistake in the reading is reported with its place', (
    tester,
  ) async {
    final player = FakeNarrationPlayer();
    Uri? mail;
    await AppUnderTest(
      location: AppRoutes.companion('bilal'),
      overrides: [
        narrationPlayerProvider.overrideWithValue(player),
        mailLauncherProvider.overrideWithValue((uri) async {
          mail = uri;
          return true;
        }),
      ],
    ).pump(tester);
    final container = ProviderScope.containerOf(
      tester.element(find.byType(NarrationBar).first),
    );
    await container
        .read(narrationProvider.notifier)
        .start(track, title: 'بدء الوحي', subtitle: 'السيرة');
    player.tell(PlayerStatus.playing, const Duration(seconds: 31));
    await tester.pumpAndSettle();

    await tester.tap(find.text('بدء الوحي').hitTestable());
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('أبلغ عن خطأ في القراءة'));
    await tester.tap(find.text('أبلغ عن خطأ في القراءة'));
    await tester.pumpAndSettle();
    expect(player.calls.last, 'pause');

    // The track closing leaves the message being written alone.
    player.tell(PlayerStatus.stopped, Duration.zero);
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'كلمة غير صحيحة');
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('اكتب الرسالة في البريد'));
    await tester.tap(find.text('اكتب الرسالة في البريد'));
    await tester.pumpAndSettle();
    expect(
      mail?.queryParameters['body'],
      allOf(
        contains('كلمة غير صحيحة'),
        contains('بدء الوحي'),
        contains('التسجيل الصوتي، عند ٠:٣١'),
      ),
    );
  });

  // The way back if listening ever goes wrong: ship an empty index.
  for (final location in [
    AppRoutes.home,
    AppRoutes.companion('bilal'),
    AppRoutes.seerahChapter('beginning-of-revelation'),
  ]) {
    testApp('without recordings $location offers none', (tester) async {
      final bundle = MemoryAssetBundle.builtContent();
      bundle.files['assets/narration/index.json'] = '{}';
      await AppUnderTest(location: location, bundle: bundle).pump(tester);
      expect(find.byIcon(Icons.headphones_outlined), findsNothing);
      expect(find.byTooltip('استمع إلى الاسم'), findsNothing);
      expect(find.bySemanticsLabel('شاهد الفيلم'), findsNothing);
    });
  }

  testApp("a Companion's name is said on its own", (tester) async {
    final player = FakeNarrationPlayer();
    await AppUnderTest(
      location: AppRoutes.companion('bilal'),
      overrides: [narrationPlayerProvider.overrideWithValue(player)],
    ).pump(tester);
    await tester.tap(find.byTooltip('استمع إلى الاسم'));
    await tester.pumpAndSettle();
    expect(player.calls, ['say companions/bilal to 1790']);
  });
}
