// Build-time exporter only. The browser receives JSON and PNG files.
import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'dart:ui' as ui;

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:suhba/core/design_system/tokens/fonts.dart';
import 'package:suhba/core/format/digits.dart';
import 'package:suhba/core/format/display_formatter.dart';
import 'package:suhba/core/l10n/generated/app_localizations.dart';
import 'package:suhba/features/films/presentation/film.dart';
import 'package:suhba/features/narration/domain/narration.dart';
import 'package:suhba/features/quiz/domain/quiz_generator.dart';
import 'package:suhba/features/quiz/domain/quiz_question.dart';
import 'package:suhba/features/quiz/presentation/quiz_providers.dart';
import 'package:suhba/features/quiz/presentation/quiz_widgets.dart';
import 'package:suhba/shared/content/providers.dart';

const out = 'build/site-data';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test(
    'export published questions and illustrations',
    timeout: Timeout.none,
    () async {
      Directory('$out/scenes').createSync(recursive: true);
      final container = ProviderContainer(
        overrides: [contentIsolateThresholdProvider.overrideWithValue(null)],
      );
      addTearDown(container.dispose);
      final content = await container.read(quizContentProvider.future);
      final generator = QuizGenerator(content, random: Random(42));
      final strings = lookupAppLocalizations(const ui.Locale('ar'));
      final format = DisplayFormatter(strings, DigitStyle.arabicIndic);
      final questions = <Map<String, Object?>>[];
      for (final kind in QuizKind.values) {
        if (kind == QuizKind.passage) continue;
        final batch = generator.questionsOf(kind);
        expect(batch, isNotEmpty, reason: kind.name);
        for (final q in batch) {
          questions.add({
            'id': q.key,
            'group': switch (kind.mode) {
              QuizMode.companions => 'الصحابة',
              QuizMode.prophets => 'الأنبياء',
              QuizMode.seerah => 'السيرة النبوية',
              QuizMode.mixed => 'جولة متنوعة',
            },
            'prompt': quizPrompt(strings, q),
            'options': [
              quizChoiceLabel(format, q.answer),
              for (final c in q.choices)
                if (c != q.answer) quizChoiceLabel(format, c),
            ],
            'evidence': q.explanation?.ar ?? '',
          });
        }
      }
      File('$out/questions.json').writeAsStringSync(jsonEncode(questions));
      for (final (family, files) in const [
        (
          AppFonts.plexArabic,
          [
            'ibm_plex_sans_arabic/IBMPlexSansArabic-Medium.ttf',
            'ibm_plex_sans_arabic/IBMPlexSansArabic-Bold.ttf',
          ],
        ),
        (AppFonts.amiri, ['amiri/Amiri-Regular.ttf']),
      ]) {
        final loader = FontLoader(family);
        for (final file in files) {
          loader.addFont(
            File('assets/fonts/$file').readAsBytes().then(ByteData.sublistView),
          );
        }
        await loader.load();
      }
      final tracks = parseNarrationIndex(
        File('assets/narration/index.json').readAsStringSync(),
      );
      Directory('$out/covers').createSync(recursive: true);
      final slides = <String, List<Map<String, Object>>>{};
      for (final track in tracks.values) {
        final film = films[track.id];
        if (film == null) continue;
        // Match the native FilmCover painter, including its settled scene.
        final cover = film.cover;
        if (cover != null) {
          final recorder = ui.PictureRecorder();
          final canvas = ui.Canvas(recorder)..scale(0.375);
          cover(canvas, const Moment(9, 10));
          final picture = recorder.endRecording();
          final image = await picture.toImage(480, 270);
          final data = await image.toByteData(format: ui.ImageByteFormat.png);
          image.dispose();
          picture.dispose();
          File(
            '$out/covers/${track.id.replaceAll('/', '-')}.png',
          ).writeAsBytesSync(data!.buffer.asUint8List());
        }
        final shots = film.shots(track);
        if (shots.isEmpty || shots.first.start > 0) {
          shots.insert(0, Shot(0, film.opening));
        }
        final images = slides[track.id] = [];
        for (final (i, shot) in shots.indexed) {
          final recorder = ui.PictureRecorder();
          final canvas = ui.Canvas(recorder)..scale(0.625);
          paintFilm(
            canvas,
            shot.start,
            shots: shots,
            length: track.duration.inMilliseconds / 1000,
            still: true,
          );
          final picture = recorder.endRecording();
          final image = await picture.toImage(800, 450);
          final data = await image.toByteData(format: ui.ImageByteFormat.png);
          image.dispose();
          picture.dispose();
          final file = '${track.id.replaceAll('/', '-')}_$i.png';
          File(
            '$out/scenes/$file',
          ).writeAsBytesSync(data!.buffer.asUint8List());
          images.add({'start': shot.start, 'image': file});
        }
      }
      File('$out/slides.json').writeAsStringSync(jsonEncode(slides));
    },
  );
}
