import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('offline reader asset and Android identity are wired', () {
    final pubspec = File('pubspec.yaml').readAsStringSync();
    expect(pubspec.contains('assets/tafheemul-quran-v2.html'), isTrue);

    final manifest =
        File('android/app/src/main/AndroidManifest.xml').readAsStringSync();
    expect(manifest.contains('তাফহীমুল কুরআন'), isTrue);

    final gradle = File('android/app/build.gradle.kts').readAsStringSync();
    expect(gradle.contains('bd.tafheemulquran.app'), isTrue);
  });
}
