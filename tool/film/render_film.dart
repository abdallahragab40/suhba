// Draws a film's frames; run by film.py.
import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'film.dart';

/// What each line of a summary shows, by Companion.
Map<String, List<Shot>> _films(Map<String, dynamic> film) {
  final starts = (film['starts'] as Map<String, dynamic>).cast<String, num>();
  double at(String unit) => starts[unit]!.toDouble();
  final spoken = (film['spoken'] as num).toDouble();
  return {
    'abu-bakr': [
      Shot(0, home(says: 'جدّي، احكِ لنا عن أبي بكر الصدّيق!')),
      Shot(at('name') - 0.5, title(film['name'] as String)),
      Shot(at('summary'), home(grandfather: false)),
      Shot(
        at('overview.0'),
        tree(root: 'مُرّة بن كعب', right: 'أبو بكر', left: 'النبي ﷺ'),
      ),
      Shot(at('overview.1'), makkah),
      Shot(at('overview.2'), cave),
      Shot(at('overview.3'), mosque),
      Shot(at('overview.4'), quran),
      Shot(spoken + 0.2, home(says: 'حكاية جميلة يا جدّي!')),
      Shot(spoken + 3.6, ending),
    ],
  };
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final env = Platform.environment;

  test('film', timeout: Timeout.none, () async {
    for (final (family, files) in const [
      (
        'Plex',
        [
          'ibm_plex_sans_arabic/IBMPlexSansArabic-Medium.ttf',
          'ibm_plex_sans_arabic/IBMPlexSansArabic-Bold.ttf',
        ],
      ),
      ('Amiri', ['amiri/Amiri-Regular.ttf']),
    ]) {
      final loader = FontLoader(family);
      for (final file in files) {
        loader.addFont(
          File('assets/fonts/$file').readAsBytes().then(ByteData.sublistView),
        );
      }
      await loader.load();
    }
    final film =
        jsonDecode(File(env['FILM']!).readAsStringSync())
            as Map<String, dynamic>;
    final fps = film['fps'] as int;
    final length = (film['length'] as num).toDouble();
    final shots = _films(film)[film['id']]!;
    final captions = [
      for (final line
          in (film['captions'] as List<dynamic>).cast<Map<String, dynamic>>())
        Caption(
          (line['start'] as num).toDouble(),
          (line['end'] as num).toDouble(),
          line['text'] as String,
        ),
    ];

    Future<Uint8List> frame(double t, ui.ImageByteFormat format) async {
      final recorder = ui.PictureRecorder();
      paintFilm(
        ui.Canvas(recorder),
        t,
        shots: shots,
        length: length,
        captions: captions,
      );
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
      for (final t in stills.split(',')) {
        File('${env['OUT']}/$t.png').writeAsBytesSync(
          await frame(double.parse(t), ui.ImageByteFormat.png),
        );
      }
      return;
    }
    final writer = await Process.start(env['WRITER']!, [
      '${filmSize.width.toInt()}',
      '${filmSize.height.toInt()}',
      '$fps',
      env['AUDIO']!,
      '${film['lead']}',
      env['OUT']!,
    ]);
    final log = writer.stderr.transform(utf8.decoder).join();
    for (var i = 0; i < length * fps; i++) {
      writer.stdin.add(await frame(i / fps, ui.ImageByteFormat.rawRgba));
      await writer.stdin.flush();
    }
    await writer.stdin.close();
    expect(await writer.exitCode, 0, reason: await log);
  });
}
