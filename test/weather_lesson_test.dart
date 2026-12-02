import 'package:flutter_test/flutter_test.dart';
import 'package:greek_anki/data/learning_curriculum.dart';
import 'package:greek_anki/domain/curriculum.dart';
import 'package:greek_anki/domain/greek_answer.dart';
import 'package:greek_anki/domain/vocabulary_category.dart';

void main() {
  test(
    'weather spans word categories and retains existing card identities',
    () {
      final now = DateTime(2026, 12, 2);
      for (final (collectionId, oldId, newId) in [
        ('words-nouns', 'nov05-winter', 'dec02-nature'),
        ('words-adjectives', 'nov05-cold-adjective', 'dec02-warm'),
        ('words-adverbs', 'work-life-outside', null),
      ]) {
        final collection = learningCollections.singleWhere(
          (c) => c.deck.id == collectionId,
        );
        expect(collection.availableThemes, contains(LearningTheme.weather));
        final filtered = collection.filter(
          theme: LearningTheme.weather,
          now: now,
        );
        final existing = collection.deck.cards.singleWhere(
          (c) => c.id == oldId,
        );
        expect(
          filtered.cards.singleWhere((c) => c.id == oldId),
          same(existing),
        );
        expect(existing.addedWeek, isNot('2026-11-30'));
        expect(
          filtered.cards.map((c) => c.id).toSet().length,
          filtered.cards.length,
        );
        final thisWeek = collection.filter(
          theme: LearningTheme.weather,
          period: VocabularyPeriod.thisWeek,
          now: now,
        );
        expect(thisWeek.cards.any((c) => c.id == oldId), isFalse);
        if (newId != null) {
          expect(thisWeek.cards.map((c) => c.id), contains(newId));
        }
        final excluded = collection.filter(
          excludedThemes: {LearningTheme.weather},
          now: now,
        );
        expect(excluded.cards.any((c) => filtered.cards.contains(c)), isFalse);
      }
    },
  );

  test('synonyms and lexical plurals do not create duplicate basic cards', () {
    const matcher = GreekAnswer();
    final words = learningCollections
        .where((c) => c.section == LearningSection.words)
        .expand((c) => c.deck.cards);
    final computer = words.singleWhere(
      (c) => c.id == 'everyday-nouns.computer',
    );
    for (final answer in [
      'υπολογιστής',
      'ο υπολογιστής',
      'κομπιούτερ',
      'το κομπιούτερ',
    ]) {
      expect(matcher.matches(answer, computer), isTrue, reason: answer);
    }
    expect(matcher.matches('ο κομπιούτερ', computer), isFalse);
    expect(words.where((c) => c.greek == 'κομπιούτερ'), isEmpty);
    final some = words.singleWhere((c) => c.id == 'dec02-some');
    for (final answer in ['μερικοί', 'μερικές', 'μερικά']) {
      expect(matcher.matches(answer, some), isTrue);
    }
    for (final answer in ['μερικός', 'μερική', 'μερικό', 'μερικοι']) {
      expect(matcher.matches(answer, some), isFalse);
    }
    final sunny = words.singleWhere((c) => c.id == 'dec02-sunny');
    for (final answer in ['ηλιόλουστος', 'ηλιόλουστη', 'ηλιόλουστο']) {
      expect(matcher.matches(answer, sunny), isTrue);
    }
    expect(matcher.matches('ηλιολουστος', sunny), isFalse);
  });
}
