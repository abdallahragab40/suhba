import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Flutter bundles only the folders pubspec.yaml names, not their
/// subfolders: a content folder left out ships an app without it, while
/// tests that read the files from disk still pass.
void main() {
  test('every folder of bundled content and recordings is declared', () {
    final declared = {
      for (final line in File('pubspec.yaml').readAsLinesSync())
        if (RegExp(r'^\s+- (assets/\S+/)$').firstMatch(line) case final m?)
          m.group(1)!,
    };
    final folders = [
      for (final root in ['assets/content', 'assets/narration'])
        Directory(root),
      for (final root in ['assets/content', 'assets/narration'])
        ...Directory(root).listSync(recursive: true).whereType<Directory>(),
    ];
    for (final dir in folders) {
      final files = dir.listSync().whereType<File>();
      if (files.isEmpty) continue;
      expect(declared, contains('${dir.path}/'), reason: dir.path);
    }
  });
}
