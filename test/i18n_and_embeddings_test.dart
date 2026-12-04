import 'package:flutter_test/flutter_test.dart';
import 'package:cubiclm/core/languages.dart';
import 'package:cubiclm/core/app_translations.dart';
import 'package:cubiclm/core/ui_translations.dart';
import 'package:cubiclm/utils/semantic_vectors.dart';
import 'package:cubiclm/models/chat_session.dart';

void main() {
  group('i18n key parity', () {
    test('hard-coded interface labels are localized for Chinese only', () {
      expect(hardcodedChineseUi.length, greaterThan(1000));
      for (final entry in hardcodedChineseUi.entries) {
        expect(entry.key, isNotEmpty);
        expect(entry.value.trim(), isNotEmpty, reason: 'Empty UI value: ${entry.key}');
        if (entry.key != 'assets/image.png' && entry.key != 'Abir Hasan Siam') {
          expect(entry.value, contains(RegExp(r'[\u4e00-\u9fff]')),
              reason: 'UI label lacks Chinese: ${entry.key}');
        }
      }
      expect(AppTranslations.uiForLocale('Cancel', 'zh'), '取消');
      expect(AppTranslations.uiForLocale('Deploy project', 'zh'), '部署项目');
      expect(AppTranslations.uiForLocale('Unmapped label', 'zh'), 'Unmapped label');
      expect(AppTranslations.uiForLocale('Cancel', 'en'), 'Cancel');
    });

    test('Simplified Chinese is the first-run and unknown-code fallback', () {
      expect(AppLanguage.supported.first.code, 'zh');
      expect(AppLanguage.fromCode('unsupported').code, 'zh');
      expect(AppLanguage.localeFromCode('unsupported').languageCode, 'zh');
      expect(AppLanguage.fromCode('en').locale.languageCode, 'en');
    });

    test('all locales expose the same translation keys', () {
      final keys = AppTranslations().keys;
      expect(keys.isNotEmpty, isTrue);
      final en = keys['en'];
      expect(en, isNotNull, reason: 'English map missing');
      final english = en!;
      final enKeys = english.keys.toSet();

      final missing = <String, List<String>>{};
      for (final entry in keys.entries) {
        final k = entry.value.keys.toSet();
        final lack = enKeys.difference(k).toList()..sort();
        final extra = k.difference(enKeys).toList()..sort();
        if (lack.isNotEmpty || extra.isNotEmpty) {
          missing[entry.key] = [
            if (lack.isNotEmpty) 'missing: ${lack.take(20).join(', ')}',
            if (extra.isNotEmpty) 'extra: ${extra.take(20).join(', ')}',
          ];
        }
      }
      expect(
        missing,
        isEmpty,
        reason:
            'Locale key drift:\n${missing.entries.map((e) => '${e.key}: ${e.value.join(' | ')}').join('\n')}',
      );

      final zh = keys['zh']!;
      expect(zh.keys.toList(), english.keys.toList(),
          reason: 'Chinese translation order must follow English');
      for (final key in english.keys) {
        expect(zh[key]!.trim(), isNotEmpty, reason: 'Empty zh value: $key');
        final placeholders = RegExp(r'\{\{[^}]+\}\}|\{[^}]+\}|%\d+\$[a-zA-Z]|%[a-zA-Z]')
            .allMatches(english[key]!)
            .map((m) => m.group(0))
            .toList();
        final translatedPlaceholders = RegExp(r'\{\{[^}]+\}\}|\{[^}]+\}|%\d+\$[a-zA-Z]|%[a-zA-Z]')
            .allMatches(zh[key]!)
            .map((m) => m.group(0))
            .toList();
        expect(translatedPlaceholders, placeholders,
            reason: 'Placeholder mismatch for zh.$key');
      }
    });

    test('composer tool strings exist in English', () {
      final en = AppTranslations().keys['en']!;
      for (final key in const [
        'chat_deep_search',
        'chat_live_vision',
        'chat_polish_prompt',
        'chat_stop_generation',
        'chat_hands_free_on',
        'chat_voice_input',
        'chat_more_tools',
        'chat_queued',
      ]) {
        expect(en.containsKey(key), isTrue, reason: 'Missing $key');
        expect(en[key]!.isNotEmpty, isTrue);
      }
    });
  });

  group('semantic embeddings (local API)', () {
    test('vector is unit-norm and deterministic', () {
      final a = semanticVector('hello cubiclm');
      final b = semanticVector('hello cubiclm');
      expect(a.length, semanticDims);
      expect(a, equals(b));
      var norm = 0.0;
      for (final x in a) {
        norm += x * x;
      }
      expect(norm, closeTo(1.0, 0.01));
    });

    test('similar phrases score higher than unrelated ones', () {
      final q = semanticVector('my project deadline');
      final related = semanticVector('the app I am building deadline');
      final unrelated = semanticVector('banana smoothie recipe');
      final hi = cosineSimilarity(q, related);
      final lo = cosineSimilarity(q, unrelated);
      expect(hi, greaterThan(lo));
    });

    test('empty text yields zero vector', () {
      final v = semanticVector('   ');
      expect(v.every((x) => x == 0), isTrue);
    });
  });

  group('ChatSession persona', () {
    test('defaults empty and round-trips through map', () {
      final s = ChatSession(id: 'abc', title: 'T');
      expect(s.persona, '');
      final m = s.toMap();
      expect(m['persona'], '');
      final back = ChatSession.fromMap(m);
      expect(back.persona, '');
      expect(back.id, 'abc');
    });

    test('persona survives copyWith and map round-trip', () {
      final s = ChatSession(id: 'x').copyWith(persona: 'Be concise');
      expect(s.persona, 'Be concise');
      final back = ChatSession.fromMap(s.toMap());
      expect(back.persona, 'Be concise');
    });
  });
}
