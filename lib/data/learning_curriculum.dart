import '../domain/curriculum.dart';
import '../domain/vocabulary.dart';
import 'dictionary.dart';
import 'exam_revision.dart';

// Number cards remain in the source archive for old identities; practice uses
// the infinite number drill instead of a finite vocabulary collection.
List<LearningCollection> get learningCollections => currentDictionary
    .collections
    .where((collection) => collection.deck.id != 'words-numbers')
    .toList(growable: false);
List<VocabularyDeck> get learningDecks => learningCollections
    .map((collection) => collection.deck)
    .toList(growable: false);

/// Home-screen choices can include focused views of the canonical catalog.
/// Keep the catalog itself unique for content audits, lookup and audio export.
List<LearningCollection> get practiceCollections {
  final catalog = learningCollections;
  return [catalog.first, examRevisionCollection(catalog), ...catalog.skip(1)];
}
