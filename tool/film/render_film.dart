// Draws a film's frames; run by film.py.
import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:suhba/core/design_system/tokens/fonts.dart';
import 'package:suhba/features/films/presentation/film.dart';
import 'package:suhba/features/narration/domain/narration.dart';

const _fps = 24;

/// Silent pictures before and after the reading, in seconds.
const _lead = 3.4;
const _thanks = 3.4;
const _credits = 3.2;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final env = Platform.environment;

  test('film', timeout: Timeout.none, () async {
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
    final track = parseNarrationIndex(
      File('assets/narration/index.json').readAsStringSync(),
    )[env['TRACK']]!;
    final texts =
        jsonDecode(File(env['TEXTS']!).readAsStringSync())
            as Map<String, dynamic>;
    final film = films[track.id]!;
    final spoken = _lead + track.duration.inMilliseconds / 1000;
    final length = spoken + _thanks + _credits;
    final shots = [
      Shot(0, film.opening),
      for (final shot in film.shots(track))
        // The story's name is read over the opening.
        if (shot.start > 0 || track.parts.first.unit != 'title')
          Shot(shot.start + _lead, shot.scene),
      if (!track.id.startsWith('seerah/'))
        Shot(spoken + 0.2, home(says: 'حكاية جميلة يا جدّي!')),
      Shot(spoken + _thanks, _ending(family: !track.id.startsWith('seerah/'))),
    ];
    final captions = <({double from, double to, String text})>[];
    for (final (i, part) in track.parts.indexed) {
      if (i == 0) continue; // The name.
      final from = _lead + part.start.inMilliseconds / 1000;
      final to = i + 1 < track.parts.length
          ? _lead + track.parts[i + 1].start.inMilliseconds / 1000
          : spoken;
      for (final c in captionsOf(texts[part.unit] as String)) {
        captions.add((
          from: from + (to - from) * c.from,
          to: from + (to - from) * c.to,
          text: c.text,
        ));
      }
    }

    Future<Uint8List> frame(double t, ui.ImageByteFormat format) async {
      final recorder = ui.PictureRecorder();
      final canvas = Canvas(recorder);
      paintFilm(canvas, t, shots: shots, length: length);
      for (final caption in captions) {
        if (t >= caption.from && t < caption.to) _caption(canvas, caption.text);
      }
      final picture = recorder.endRecording();
      final image = await picture.toImage(
        filmSize.width.toInt(),
        filmSize.height.toInt(),
      );
      final data = await image.toByteData(format: format);
      image.dispose();
      picture.dispose();
      return data!.buffer.asUint8List();
    }

    if (env['STILLS'] case final stills? when stills.isNotEmpty) {
      // `mid`: the middle of every picture.
      final times = stills == 'mid'
          ? [
              for (var i = 0; i < shots.length; i++)
                shots[i].start +
                    0.7 *
                        ((i + 1 < shots.length ? shots[i + 1].start : length) -
                            shots[i].start),
            ]
          : stills.split(',').map(double.parse);
      for (final (i, t) in times.indexed) {
        File(
          '${env['OUT']}/${track.id.split('/').last}-${'$i'.padLeft(2, '0')}.png',
        ).writeAsBytesSync(await frame(t, ui.ImageByteFormat.png));
      }
      return;
    }
    final writer = await Process.start(env['WRITER']!, [
      '${filmSize.width.toInt()}',
      '${filmSize.height.toInt()}',
      '$_fps',
      track.asset,
      '$_lead',
      env['OUT']!,
    ]);
    final log = writer.stderr.transform(utf8.decoder).join();
    for (var i = 0; i < length * _fps; i++) {
      writer.stdin.add(await frame(i / _fps, ui.ImageByteFormat.rawRgba));
      await writer.stdin.flush();
    }
    await writer.stdin.close();
    expect(await writer.exitCode, 0, reason: await log);
  });
}

Scene _ending({required bool family}) => (c, m) {
  c.drawRect(Offset.zero & filmSize, Paint()..color = const Color(0xFF153D30));
  _text(c, 'صُحبة', 300, 110, const Color(0xFFE9CF95));
  _text(
    c,
    family
        ? 'الصوت مولّد بالحاسوب، والجدّ وحفيداه من الخيال'
        : 'الصوت مولّد بالحاسوب',
    420,
    28,
    const Color(0xFFCFDAD3),
  );
};

TextPainter _words(String text, double size, Color color) => TextPainter(
  text: TextSpan(
    text: text,
    style: TextStyle(
      fontFamily: AppFonts.plexArabic,
      fontFamilyFallback: const [AppFonts.amiri],
      fontSize: size,
      height: 1.5,
      color: color,
      fontWeight: FontWeight.w700,
    ),
  ),
  textAlign: TextAlign.center,
  textDirection: TextDirection.rtl,
)..layout(maxWidth: 1060);

void _text(Canvas c, String text, double y, double size, Color color) {
  final p = _words(text, size, color);
  p.paint(c, Offset(640 - p.width / 2, y - p.height / 2));
}

void _caption(Canvas c, String text) {
  final p = _words(text, 33, Colors.white);
  final box = Rect.fromCenter(
    center: Offset(640, 688 - p.height / 2),
    width: p.width + 56,
    height: p.height + 14,
  );
  c.drawRRect(
    RRect.fromRectAndRadius(box, const Radius.circular(18)),
    Paint()..color = const Color(0xD90F221C),
  );
  p.paint(c, box.center - Offset(p.width / 2, p.height / 2));
}
