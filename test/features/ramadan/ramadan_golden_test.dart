@Tags(['golden'])
library;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:suhba/core/domain/umm_al_qura.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/pump_app.dart';

void main() {
  setUpAll(loadAppFonts);

  for (final (name, month, day, brightness) in [
    ('approaching_light', 8, 24, Brightness.light),
    ('ramadan_light', 9, 3, Brightness.light),
    ('ramadan_dark', 9, 3, Brightness.dark),
    ('last_ten_light', 9, 23, Brightness.light),
    ('eid_light', 10, 1, Brightness.light),
  ]) {
    testApp(name, (tester) async {
      tester.view
        ..devicePixelRatio = 1
        ..physicalSize = const Size(400, 900);
      tester.platformDispatcher.platformBrightnessTestValue = brightness;
      addTearDown(() {
        tester.view.reset();
        tester.platformDispatcher.clearPlatformBrightnessTestValue();
      });
      await AppUnderTest(
        now: UmmAlQuraDate(1448, month, day).toGregorian(),
      ).pump(tester);
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('goldens/home_$name.png'),
      );
      final handle = tester.ensureSemantics();
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      await expectLater(tester, meetsGuideline(textContrastGuideline));
      handle.dispose();
      // The largest text: nothing overflows.
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  }
}
