import 'package:flutter_test/flutter_test.dart';
import 'package:islam_app/data/list/lsit_remembrances.dart/list_remembrances_evening.dart';
import 'package:islam_app/data/list/lsit_remembrances.dart/lsit_remembrances_morning.dart';
import 'package:islam_app/pages/remembrance/remembrances_evening.dart';
import 'package:islam_app/pages/sounds/islamic_songs.dart';
import 'package:islam_app/pages/sounds/stories.dart';
import 'package:islam_app/pages/sounds/voice_roquia.dart';
import 'package:islam_app/shared/dark_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group('adhkar data', () {
    test('morning list is not empty and every item has text', () {
      expect(textRemembrancesMorning.length, 23);
      for (final item in textRemembrancesMorning) {
        expect(item.text2, isNotEmpty);
        expect(item.repeat, isNotEmpty);
      }
    });

    test('evening list is not empty and every item has text', () {
      expect(textRemembrancesEvening.length, 22);
      for (final item in textRemembrancesEvening) {
        expect(item.text2, isNotEmpty);
        expect(item.repeat, isNotEmpty);
      }
    });
  });

  test('evening counters cover every item', () {
    expect(RemembrancesEvening.counts.length, textRemembrancesEvening.length);
  });

  test('audio lists have one name per file', () {
    expect(IslamicSongs.paths.length, IslamicSongs.names.length);
    expect(Stories.paths.length, Stories.names.length);
    expect(VoiceRoquia.paths.length, VoiceRoquia.names.length);
  });

  group('ThemeProvider', () {
    setUp(() => SharedPreferences.setMockInitialValues({}));

    test('starts light and toggles', () async {
      final provider = ThemeProvider();
      await Future<void>.delayed(Duration.zero);
      expect(provider.isDarkModeEnabled, isFalse);
      provider.toggleTheme();
      expect(provider.isDarkModeEnabled, isTrue);
    });

    test('restores the saved dark mode', () async {
      SharedPreferences.setMockInitialValues({'isDarkModeEnabled': true});
      final provider = ThemeProvider();
      await Future<void>.delayed(const Duration(milliseconds: 50));
      expect(provider.isDarkModeEnabled, isTrue);
    });
  });
}
