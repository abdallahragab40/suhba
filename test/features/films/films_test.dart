import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:suhba/app/router/routes.dart';
import 'package:suhba/features/films/presentation/film.dart';
import 'package:suhba/features/narration/domain/narration_player.dart';
import 'package:suhba/features/narration/presentation/narration_controller.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/content_bundle.dart';
import '../../helpers/fake_narration_player.dart';

final _index = jsonEncode({
  'stories/little-bird.1': {
    'file': 'stories_little-bird.1.m4a',
    'seconds': 60,
    'parts': [
      {'unit': 'title', 'start': 0.0},
      {'unit': 'block.0', 'start': 4.0},
      {'unit': 'block.1', 'start': 20.0},
    ],
  },
});

void main() {
  test('every scene belongs to a line of its recording, and draws', () {
    for (final MapEntry(key: id, value: film) in films.entries) {
      final lines = {
        for (final line in File(
          'content/narration/$id.tsv',
        ).readAsLinesSync().where((l) => !l.startsWith('#')))
          line.split('\t').first,
      };
      expect(lines, containsAll(film.scenes.keys), reason: id);
      // The first line has its picture, so the film never opens on nothing.
      expect(film.scenes.keys.first, lines.first, reason: id);

      for (final scene in [film.opening, ...film.scenes.values]) {
        for (final t in const [0.0, 0.1, 6.0, 12.0]) {
          final recorder = ui.PictureRecorder();
          scene(Canvas(recorder), Moment(t, 12));
          recorder.endRecording().dispose();
        }
      }
    }
  });

  test('every Companion has a picture for the list', () {
    for (final file in Directory('content/companions').listSync()) {
      final id = file.uri.pathSegments.last.split('.').first;
      expect(films['companions/$id']?.cover, isNotNull, reason: id);
    }
  });

  testApp('a story is watched, on its page and on the whole screen', (
    tester,
  ) async {
    final awake = <Object?>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('suhba/screen'),
      (call) async => awake.add(call.arguments),
    );
    final player = FakeNarrationPlayer();
    final bundle = MemoryAssetBundle.builtContent();
    bundle.files['assets/narration/index.json'] = _index;
    await AppUnderTest(
      location: AppRoutes.chapter('little-bird', 'little-bird.1'),
      bundle: bundle,
      overrides: [narrationPlayerProvider.overrideWithValue(player)],
    ).pump(tester);

    // While the film moves there is always a next frame, so nothing settles.
    Future<void> wait() async {
      for (var i = 0; i < 10; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
    }

    expect(find.byIcon(Icons.headphones_outlined), findsNothing);
    await tester.tap(find.bySemanticsLabel('شاهد الفيلم'));
    await wait();
    expect(player.calls.last, 'play');
    expect(awake, [true]);

    await tester.tap(find.byTooltip('ملء الشاشة'));
    await wait();
    player.tell(PlayerStatus.playing, const Duration(seconds: 5));
    await wait();
    final words = jsonDecode(
      File('content/stories/little-bird.json').readAsStringSync(),
    );
    final text =
        // The JSON is the app's own content.
        // ignore: avoid_dynamic_calls
        words['chapters'][0]['blocks'][0]['text']['ar'] as String;
    expect(find.text(captionsOf(text).first.text), findsOneWidget);

    await tester.tap(find.byTooltip('الكلام مكتوبًا على الشاشة'));
    await wait();
    expect(find.text(captionsOf(text).first.text), findsNothing);
    await tester.tap(find.byTooltip('سرعة القراءة').last);
    await wait();
    expect(player.calls.last, 'speed 1.25');
    expect(find.text('١٫٢٥×'), findsOneWidget);
    await tester.tapAt(tester.getCenter(find.byType(Slider).last));
    await wait();
    expect(player.position.inSeconds, closeTo(30, 1));

    // A moving film is left alone.
    for (var i = 0; i < 4; i++) {
      await wait();
    }
    expect(find.byType(Slider), findsNothing);

    await tester.tap(find.byTooltip('أغلق ملء الشاشة'));
    await wait();
    expect(awake, [true], reason: 'it is still playing');
    await tester.tap(find.bySemanticsLabel('أوقف الاستماع مؤقتًا').first);
    await tester.pumpAndSettle();
    expect(player.calls.last, 'pause');
    expect(awake, [true, false]);
  });
}
