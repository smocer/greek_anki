import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:greek_anki/app.dart';
import 'package:greek_anki/data/dictionary_audio.dart';
import 'package:greek_anki/data/exam_revision.dart';
import 'package:greek_anki/data/learning_curriculum.dart';
import 'package:greek_anki/domain/app_language.dart';
import 'package:greek_anki/domain/curriculum.dart';
import 'package:greek_anki/domain/learning_progress.dart';
import 'package:greek_anki/domain/vocabulary.dart';
import 'package:greek_anki/domain/word_search.dart';
import 'package:greek_anki/presentation/app_strings.dart';
import 'package:greek_anki/presentation/study_screen.dart';
import 'support/memory_language_store.dart';
import 'support/memory_progress_store.dart';
import 'support/memory_study_session_store.dart';

void main() {
  LearningCollection revision() =>
      practiceCollections.singleWhere((c) => c.deck.id == examRevisionId);

  test('priority topics cover vocabulary and contextual expressions', () {
    final collection = revision();
    expect(collection.section, LearningSection.words);
    expect(collection.availableThemes, {
      LearningTheme.weather,
      LearningTheme.clothing,
      LearningTheme.produceAndMeat,
      LearningTheme.hairColour,
      LearningTheme.everydayExpressions,
    });
    final examples = {
      LearningTheme.weather: [
        'χειμώνας',
        'καλοκαίρι',
        'άνοιξη',
        'φθινόπωρο',
        'ηλιόλουστος',
        'συννεφιασμένος',
        'Ιανουάριος',
        'Δεκέμβριος',
        'Χιονίζει.',
      ],
      LearningTheme.clothing: [
        'παλτό',
        'κάλτσα',
        'πουκάμισο',
        'δοκιμάζω',
        'Μου κάνει.',
      ],
      LearningTheme.produceAndMeat: [
        'μοσχαρίσιος',
        'χοιρινό',
        'κιμάς',
        'λάχανο',
        'βερίκοκο',
        'Τίποτα άλλο;',
      ],
      LearningTheme.hairColour: ['μαλλί', 'ξανθός', 'μελαχρινός', 'γκρίζος'],
      LearningTheme.everydayExpressions: [
        'συχνά',
        'σπάνια',
        'κάτι',
        'άλλος',
        'τίποτα',
        'Μερικές φορές.',
      ],
    };
    for (final entry in examples.entries) {
      final cards = collection
          .filter(theme: entry.key, now: DateTime(2026, 12, 12))
          .cards;
      expect(cards.map((c) => c.greek), containsAll(entry.value));
    }
    expect(
      collection.deck.cards.any((c) => c.greek == 'ηλεκτρολόγος'),
      isFalse,
    );
    expect(collection.deck.cards.any((c) => c.greek == 'Ισπανός'), isFalse);
  });

  test(
    'cards stay unique and reuse original identities, answers and audio',
    () {
      final originals = learningCollections
          .expand((c) => c.deck.cards)
          .toList();
      final cards = revision().deck.cards;
      expect(cards.map((c) => c.id).toSet().length, cards.length);
      expect(
        cards
            .map((c) => c.reviewIdentity!.key(StudyMode.typing))
            .toSet()
            .length,
        cards.length,
      );
      for (final card in cards) {
        expect(
          originals.any((original) => identical(original, card)),
          isTrue,
          reason: card.greek,
        );
      }
      final coat = cards.singleWhere((c) => c.greek == 'παλτό');
      expect(dictionaryAudioFor(coat), isNotEmpty);
      expect(
        WordSearch(practiceCollections).cards.length,
        WordSearch(learningCollections).cards.length,
      );
      expect(
        WordSearch(
          practiceCollections,
        ).find('παλτό').map((c) => c.id).toSet().length,
        WordSearch(practiceCollections).find('παλτό').length,
      );
    },
  );

  test('review history is shared both ways and survives reload', () async {
    final store = MemoryProgressStore();
    final progress = LearningProgress(store);
    final focused = revision().deck;
    final card = focused.cards.singleWhere((c) => c.greek == 'παλτό');
    final original = learningDecks.singleWhere((d) => d.cards.contains(card));
    for (final mode in StudyMode.values) {
      await progress.record(
        deck: focused,
        mode: mode,
        card: card,
        correct: true,
      );
      expect(
        progress.schedule(original, mode, card),
        same(progress.schedule(focused, mode, card)),
      );
      await progress.record(
        deck: original,
        mode: mode,
        card: card,
        correct: false,
      );
      final reloaded = LearningProgress(store);
      await reloaded.load(learningDecks);
      expect(reloaded.schedule(focused, mode, card)?.level, 0);
      expect(
        reloaded.schedule(focused, mode, card),
        same(reloaded.schedule(original, mode, card)),
      );
    }
    expect(store.records.length, StudyMode.values.length);
  });

  for (final language in AppLanguage.values) {
    for (final size in [
      const Size(320, 568),
      const Size(390, 700),
      const Size(568, 320),
    ]) {
      for (final scale in [1.0, 2.0]) {
        testWidgets(
          'revision category and filters fit $language $size at $scale',
          (tester) async {
            tester.view.physicalSize = size;
            tester.view.devicePixelRatio = 1;
            tester.platformDispatcher.textScaleFactorTestValue = scale;
            addTearDown(tester.view.resetPhysicalSize);
            addTearDown(tester.view.resetDevicePixelRatio);
            addTearDown(
              tester.platformDispatcher.clearTextScaleFactorTestValue,
            );
            final strings = AppStrings(language);
            await tester.pumpWidget(
              GreekAnkiApp(
                sessionStore: MemoryStudySessionStore(),
                store: MemoryProgressStore(),
                languageStore: MemoryLanguageStore(language: language),
              ),
            );
            await tester.pumpAndSettle();
            final category = find.byKey(const ValueKey('collection-words'));
            await tester.scrollUntilVisible(
              category,
              120,
              scrollable: find.byType(Scrollable).first,
            );
            await tester.pumpAndSettle();
            await tester.tap(category);
            await tester.pumpAndSettle();
            final title = revision().deck.title.resolve(language);
            await tester.ensureVisible(find.text(title).last);
            await tester.tap(find.text(title).last);
            await tester.pumpAndSettle();
            final filters = find.byKey(const ValueKey('choose-category'));
            await tester.scrollUntilVisible(
              filters,
              120,
              scrollable: find.byType(Scrollable).first,
            );
            await tester.pumpAndSettle();
            await tester.tap(filters);
            await tester.pumpAndSettle();
            final topic = find.byKey(const ValueKey('collection-theme'));
            await tester.ensureVisible(topic);
            await tester.pumpAndSettle();
            await tester.tap(topic);
            await tester.pumpAndSettle();
            final topicLabel = LearningTheme.hairColour.title.resolve(language);
            final choice = find.text(topicLabel);
            await tester.scrollUntilVisible(
              choice,
              60,
              scrollable: find.byType(Scrollable).last,
            );
            await tester.pumpAndSettle();
            expect(
              tester.renderObject<RenderParagraph>(choice).didExceedMaxLines,
              isFalse,
            );
            await tester.tap(choice);
            await tester.pumpAndSettle();
            expect(tester.takeException(), isNull);
            final apply = find.byKey(const ValueKey('use-category'));
            await tester.ensureVisible(apply);
            await tester.tap(apply);
            await tester.pumpAndSettle();
            // Real navigation must pass the focused deck to the existing modes.
            if (size == const Size(390, 700) && scale == 1) {
              for (final label in [strings.flashcards, strings.hardMode]) {
                final mode = find.text(label);
                await tester.ensureVisible(mode);
                await tester.pumpAndSettle();
                await tester.tap(mode);
                await tester.pumpAndSettle();
                expect(
                  tester.widget<StudyScreen>(find.byType(StudyScreen)).deck.id,
                  examRevisionId,
                );
                final context = tester.element(find.byType(StudyScreen));
                Navigator.of(context).pop();
                await tester.pumpAndSettle();
              }
            }
          },
        );
      }
    }
  }
}
