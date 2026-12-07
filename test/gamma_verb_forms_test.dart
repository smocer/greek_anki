import 'package:flutter_test/flutter_test.dart';
import 'package:greek_anki/data/dictionary.dart';
import 'package:greek_anki/domain/curriculum.dart';
import 'package:greek_anki/domain/greek_answer.dart';

void main() {
  test('Γ1 and Γ2 use their own six-person present-tense category', () {
    final collection = currentDictionary.collections.singleWhere(
      (collection) => collection.deck.id == 'grammar-verbs-gamma',
    );
    expect(collection.section, LearningSection.grammar);
    expect(collection.deck.cards, hasLength(12));

    const matcher = GreekAnswer();
    const persons = ['i', 'you', 'he', 'we', 'you-plural', 'they'];
    for (final (group, forms) in [
      (
        'g1',
        ['έρχομαι', 'έρχεσαι', 'έρχεται', 'ερχόμαστε', 'έρχεστε', 'έρχονται'],
      ),
      (
        'g2',
        ['φοβάμαι', 'φοβάσαι', 'φοβάται', 'φοβόμαστε', 'φοβάστε', 'φοβούνται'],
      ),
    ]) {
      for (final (index, person) in persons.indexed) {
        final card = collection.deck.cards.singleWhere(
          (card) => card.id == 'dec07-$group-$person',
        );
        expect(card.reviewIdentity!.deckId, collection.deck.id);
        for (final (answerIndex, form) in forms.indexed) {
          expect(matcher.matches(form, card), answerIndex == index);
        }
      }
    }

    final come = collection.deck.cards.singleWhere(
      (card) => card.id == 'dec07-g1-you-plural',
    );
    final afraid = collection.deck.cards.singleWhere(
      (card) => card.id == 'dec07-g2-you-plural',
    );
    expect(matcher.matches('εσείς ερχόσαστε', come), isTrue);
    expect(matcher.matches('εσείς φοβόσαστε', afraid), isTrue);
    expect(matcher.matches('ερχοσαστε', come), isFalse);
    expect(matcher.matches('φοβοσαστε', afraid), isFalse);
  });
}
