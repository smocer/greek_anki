import '../domain/app_language.dart';
import '../domain/curriculum.dart';
import '../domain/vocabulary.dart';

const examRevisionId = 'words-exam-revision';

/// A focused view of existing cards: identities, audio, answers and review
/// history remain owned by their original collections. Overlapping topics show
/// a card once, with all applicable filters.
LearningCollection examRevisionCollection(List<LearningCollection> catalog) {
  final sources = {
    for (final collection in catalog)
      for (final card in collection.deck.cards)
        '${collection.deck.id}/${card.id}': card,
  };
  final cards = <String, VocabularyCard>{};
  final themes = <String, Set<LearningTheme>>{};
  for (final group in _topics.entries) {
    for (final source in group.value) {
      final card = sources[source];
      if (card == null) {
        throw StateError('Exam revision source is missing: $source');
      }
      cards[card.id] = card;
      (themes[card.id] ??= {}).add(group.key);
    }
  }
  return LearningCollection(
    section: LearningSection.words,
    deck: VocabularyDeck(
      id: examRevisionId,
      title: const LocalizedText(
        en: 'Exam revision',
        ru: 'К экзамену',
        zh: '考前复习',
      ),
      subtitle: const LocalizedText(
        en: 'Weather, clothes, food and everyday expressions',
        ru: 'Погода, одежда, продукты и повседневные выражения',
        zh: '天气、衣着、食材与日常表达',
      ),
      note: const LocalizedText(
        en: 'Includes hair colours. Choose a topic in Filters. Progress is shared with the original categories.',
        ru: 'Здесь также есть цвета волос. Выберите тему в фильтрах. Прогресс общий с основными категориями.',
        zh: '还包括发色词汇。可在筛选中选择主题，学习进度与原分类共用。',
      ),
      cover: 'επανάληψη',
      cards: cards.values.toList(growable: false),
    ),
    themes: themes,
  );
}

// Explicit source IDs keep this revision set focused and make missing/renamed
// source cards detectable. Greek comments make topic coverage reviewable.
const _topics = <LearningTheme, Set<String>>{
  LearningTheme.weather: {
    'words-nouns/nov05-weather', // καιρός
    'words-nouns/nov05-heat', // ζέστη
    'words-nouns/nov05-cold', // κρύο
    'words-nouns/nature-geography.sun', // ήλιος
    'words-nouns/nature-geography.sky', // ουρανός
    'words-nouns/languages-rain', // βροχή
    'words-nouns/languages-umbrella', // ομπρέλα
    'words-nouns/nov05-cloud', // σύννεφο
    'words-nouns/nov05-cloudiness', // συννεφιά
    'words-nouns/nov05-wind', // αέρας
    'words-nouns/journeys-summer', // καλοκαίρι
    'words-nouns/nov05-winter', // χειμώνας
    'words-nouns/nov05-spring', // άνοιξη
    'words-nouns/nov05-autumn', // φθινόπωρο
    'words-nouns/nov05-month', // μήνας
    'words-nouns/nov05-january', // Ιανουάριος
    'words-nouns/nov05-february', // Φεβρουάριος
    'words-nouns/nov05-march', // Μάρτιος
    'words-nouns/nov05-april', // Απρίλιος
    'words-nouns/nov05-may', // Μάιος
    'words-nouns/nov05-june', // Ιούνιος
    'words-nouns/nov05-july', // Ιούλιος
    'words-nouns/nov05-august', // Αύγουστος
    'words-nouns/nov05-september', // Σεπτέμβριος
    'words-nouns/nov05-october', // Οκτώβριος
    'words-nouns/nov05-november', // Νοέμβριος
    'words-nouns/nov05-december', // Δεκέμβριος
    'words-adjectives/nov05-cold-adjective', // κρύος
    'words-adjectives/dec02-warm', // ζεστός
    'words-adjectives/dec02-sunny', // ηλιόλουστος
    'words-adjectives/dec02-cloudy', // συννεφιασμένος
    'words-adjectives/languages-wet', // βρεγμένος
    'words-adjectives/objects-good', // καλός
    'words-adjectives/dec02-bad', // κακός
    'words-adjectives/dec02-ugly', // άσχημος
    'words-adjectives/dec02-strong', // δυνατός
    'words-verbs/nov05-blow', // φυσάω
    'words-verbs/languages-get-wet', // βρέχομαι
    'phrases-everyday/languages-raining-outside', // Έξω βρέχει.
    'phrases-everyday/languages-no-umbrella', // Δεν έχω ομπρέλα.
    'phrases-everyday/nov05-practice-weather-question', // Τι καιρό κάνει;
    'phrases-everyday/nov05-practice-hot-weather', // Κάνει ζέστη.
    'phrases-everyday/nov05-practice-cold-weather', // Κάνει κρύο.
    'phrases-everyday/nov05-practice-sunny', // Έχει ήλιο.
    'phrases-everyday/nov05-practice-cloudy', // Έχει συννεφιά.
    'grammar-verbs/nov05-practice-snow', // Χιονίζει.
    'grammar-verbs-b1/nov05-practice-windy', // Φυσάει.
  },
  LearningTheme.clothing: {
    'words-nouns/everyday-nouns.bag', // τσάντα
    'words-nouns/october-lesson.number', // νούμερο
    'words-nouns/nov05-shopping', // ψώνια
    'words-nouns/nov05-card', // κάρτα
    'words-nouns/nov05-cash', // μετρητά
    'words-nouns/nov05-discount', // έκπτωση
    'words-nouns/nov05-total', // σύνολο
    'words-nouns/nov25-receipt', // απόδειξη
    'words-nouns/nov18-cardigan', // ζακέτα
    'words-nouns/nov25-garment', // ρούχο
    'words-nouns/dec02-trousers', // παντελόνι
    'words-nouns/dec02-jeans', // τζιν
    'words-nouns/dec02-shirt', // πουκάμισο
    'words-nouns/dec02-colour', // χρώμα
    'words-nouns/dec07-dress', // φόρεμα
    'words-nouns/dec07-shop-window', // βιτρίνα
    'words-nouns/dec07-fitting-room', // δοκιμαστήριο
    'words-nouns/dec07-shop', // κατάστημα
    'words-nouns/dec07-top', // μπλούζα
    'words-nouns/dec07-shoe', // παπούτσι
    'words-nouns/dec07-blazer', // σακάκι
    'words-nouns/dec07-tie', // γραβάτα
    'words-nouns/dec07-suit', // κοστούμι
    'words-nouns/dec07-sweater', // πουλόβερ
    'words-nouns/dec07-undershirt', // φανέλα
    'words-nouns/dec07-underwear', // εσώρουχο
    'words-nouns/dec07-skirt', // φούστα
    'words-nouns/dec07-pair', // ζευγάρι
    'words-nouns/dec07-boot', // μπότα
    'words-nouns/dec07-slipper', // παντόφλα
    'words-nouns/dec07-sandal', // πέδιλο
    'words-nouns/dec07-sock', // κάλτσα
    'words-nouns/dec07-glove', // γάντι
    'words-nouns/dec07-hat', // καπέλο
    'words-nouns/dec07-beanie', // σκούφος
    'words-nouns/dec07-shorts', // σορτς
    'words-nouns/dec07-outer-jacket', // μπουφάν
    'words-nouns/dec07-coat', // παλτό
    'words-nouns/dec07-scarf', // κασκόλ
    'words-nouns/dec07-tights', // καλσόν
    'words-nouns/dec07-accessory', // αξεσουάρ
    'words-nouns/dec07-price', // τιμή
    'words-nouns/shops-services.shop', // μαγαζί
    'words-nouns/work-life-cash-desk', // ταμείο
    'words-nouns/professions-cashier', // ταμίας
    'words-nouns/professions-salesperson-male', // πωλητής
    'words-nouns/nov05-customer', // πελάτης
    'words-verbs/dec02-wear', // φοράω
    'words-verbs/journeys-try', // δοκιμάζω
    'words-verbs/buy-present.i', // αγοράζω
    'words-verbs/work-life-choose', // διαλέγω
    'words-verbs/likes-prefer', // προτιμώ
    'words-verbs/pay-present.i', // πληρώνω
    'words-verbs/journeys-cost', // κοστίζω
    'words-verbs/nov25-fit', // ταιριάζω
    'words-verbs/dec02-need', // χρειάζομαι
    'words-verbs/nov05-shop', // ψωνίζω
    'words-verbs/transport-change', // αλλάζω
    'words-verbs/dec07-combine', // συνδυάζω
    'words-adjectives/transport-big', // μεγάλος
    'words-adjectives/transport-small', // μικρός
    'words-adjectives/dec02-tight', // στενός
    'words-adjectives/dec02-expensive', // ακριβός
    'words-adjectives/nov25-cheap', // φτηνός
    'words-adjectives/dec02-new', // καινούριος
    'words-adjectives/dec02-old', // παλιός
    'words-adjectives/dec02-modern', // μοντέρνος
    'words-adjectives/dec07-sporty', // αθλητικός
    'words-adjectives/oct16-red', // κόκκινος
    'words-adjectives/nov18-black', // μαύρος
    'words-adjectives/nov18-white', // άσπρος
    'words-adjectives/dec02-green', // πράσινος
    'words-adjectives/dec02-yellow', // κίτρινος
    'words-adjectives/dec02-light-blue', // γαλάζιος
    'words-adjectives/dec02-beige', // μπεζ
    'words-adjectives/dec07-dark', // σκούρος
    'words-adjectives/dec07-light', // ανοιχτός
    'words-adjectives/dec07-gray', // γκρίζος
    'words-adjectives/dec07-orange-colour', // πορτοκαλί
    'words-adjectives/dec07-blue', // μπλε
    'words-adjectives/dec07-brown', // καφέ
    'words-adjectives/dec07-purple', // μοβ
    'words-adjectives/dec07-pink', // ροζ
    'words-adjectives/dec02-short', // κοντός
    'words-adjectives/dec02-thin', // λεπτός
    'words-adjectives/dec02-thick', // χοντρός
    'words-adjectives/dec02-warm', // ζεστός
    'phrases-everyday/dec02-what-size', // Τι νούμερο φοράτε;
    'phrases-everyday/dec02-fits-me', // Μου κάνει.
    'phrases-everyday/dec02-too-tight', // Μου είναι λίγο στενό.
    'phrases-everyday/dec07-suits-me', // Μου πάει.
    'phrases-everyday/dec07-looks-good', // Σου πάει πολύ.
    'phrases-everyday/dec07-look', // Ρίχνω μια ματιά.
    'phrases-everyday/dec07-size', // Το έχετε στο νούμερό μου;
    'phrases-everyday/dec07-fitting-at-back', // Το δοκιμαστήριο είναι στο βάθος.
    'phrases-everyday/dec07-colour-preference', // Τι χρώμα σας αρέσει;
    'phrases-everyday/dec07-which-size-larger', // Έχετε πιο μεγάλο νούμερο;
    'phrases-everyday/nov25-can-help', // Μπορώ να βοηθήσω;
    'phrases-everyday/transport-how-much', // Πόσο κάνει;
    'phrases-everyday/nov18-how-much-all', // Πόσο κάνουν όλα;
    'phrases-everyday/nov05-practice-by-card', // Με κάρτα.
    'phrases-everyday/nov05-practice-go-shopping', // Πάω για ψώνια.
    'phrases-everyday/nov05-practice-do-shopping', // Κάνω ψώνια.
  },
  LearningTheme.produceAndMeat: {
    'words-nouns/transport-meat', // κρέας
    'words-nouns/nov25-chicken', // κοτόπουλο
    'words-nouns/nov25-mince', // κιμάς
    'words-nouns/nov25-steak', // μπριζόλα
    'words-nouns/nov25-pork', // χοιρινό
    'words-nouns/nov25-fish', // ψάρι
    'words-nouns/nov25-salami', // σαλάμι
    'words-nouns/likes-souvlaki', // σουβλάκι
    'words-nouns/nov25-vegetable', // λαχανικό
    'words-nouns/nov18-tomato', // ντομάτα
    'words-nouns/nov18-cucumber', // αγγούρι
    'words-nouns/nov18-onion', // κρεμμύδι
    'words-nouns/nov25-potato', // πατάτα
    'words-nouns/nov25-carrot', // καρότο
    'words-nouns/nov25-pepper', // πιπεριά
    'words-nouns/nov25-cabbage', // λάχανο
    'words-nouns/nov25-cauliflower', // κουνουπίδι
    'words-nouns/nov25-lettuce', // μαρούλι
    'words-nouns/nov25-bean', // φασόλι
    'words-nouns/nov25-olive', // ελιά
    'words-nouns/nov18-salad', // σαλάτα
    'words-nouns/nov18-fruit', // φρούτο
    'words-nouns/nov18-apple', // μήλο
    'words-nouns/nov18-orange', // πορτοκάλι
    'words-nouns/nov25-pear', // αχλάδι
    'words-nouns/nov25-banana', // μπανάνα
    'words-nouns/nov25-mandarin', // μανταρίνι
    'words-nouns/everyday-nouns.watermelon', // καρπούζι
    'words-nouns/nov25-melon', // πεπόνι
    'words-nouns/nov25-grape', // σταφύλι
    'words-nouns/nov25-strawberry', // φράουλα
    'words-nouns/nov25-cherry', // κεράσι
    'words-nouns/nov25-peach', // ροδάκινο
    'words-nouns/nov25-apricot', // βερίκοκο
    'words-nouns/nov18-coconut', // καρύδα
    'words-nouns/nov18-almond', // αμύγδαλο
    'words-nouns/transport-street-market', // λαϊκή
    'words-nouns/nov18-greengrocer', // μανάβης
    'words-nouns/nov25-greengrocery', // μανάβικο
    'words-nouns/everyday-places.supermarket', // σουπερμάρκετ
    'words-nouns/nov18-kilogram', // κιλό
    'words-nouns/nov25-gram', // γραμμάριο
    'words-nouns/nov18-fridge', // ψυγείο
    'words-nouns/nov25-foodstuff', // τρόφιμο
    'words-nouns/nov05-food', // φαγητό
    'words-adjectives/nov25-beef-adjective', // μοσχαρίσιος
    'words-adjectives/nov25-pork-adjective', // χοιρινός
    'words-adjectives/nov18-fresh', // φρέσκος
    'words-adjectives/dec02-tasty', // νόστιμος
    'words-adjectives/dec02-bland', // άνοστος
    'words-adjectives/nov18-sweet-adjective', // γλυκός
    'words-adjectives/journeys-half', // μισός
    'words-adjectives/nov25-much', // πολύς
    'words-verbs/buy-present.i', // αγοράζω
    'words-verbs/nov05-shop', // ψωνίζω
    'words-verbs/work-life-cook', // μαγειρεύω
    'words-verbs/objects-eat', // τρώω
    'words-verbs/nov05-wash', // πλένω
    'words-verbs/nov25-give', // δίνω
    'words-verbs/nov05-put', // βάζω
    'words-nouns/dec07-price', // τιμή
    'words-adjectives/nov25-cheap', // φτηνός
    'words-adjectives/dec02-expensive', // ακριβός
    'phrases-everyday/transport-how-much', // Πόσο κάνει;
    'phrases-everyday/nov18-how-much-all', // Πόσο κάνουν όλα;
    'phrases-everyday/nov05-practice-by-card', // Με κάρτα.
    'phrases-everyday/nov18-your-change', // Τα ρέστα σας.
    'phrases-everyday/nov18-have-change', // Έχετε ψιλά;
    'phrases-everyday/nov18-anything-else', // Τίποτα άλλο;
  },
  LearningTheme.hairColour: {
    'words-nouns/nov25-hair', // μαλλί
    'words-nouns/dec02-colour', // χρώμα
    'words-nouns/professions-hairdresser-male', // κομμωτής
    'words-adjectives/dec02-blond', // ξανθός
    'words-adjectives/dec02-dark-haired', // μελαχρινός
    'words-adjectives/nov18-black', // μαύρος
    'words-adjectives/nov18-white', // άσπρος
    'words-adjectives/dec07-gray', // γκρίζος
    'words-adjectives/dec07-brown', // καφέ
    'words-adjectives/oct16-red', // κόκκινος
    'words-adjectives/dec07-dark', // σκούρος
    'words-adjectives/dec07-light', // ανοιχτός
    'words-adjectives/dec02-short', // κοντός
  },
  LearningTheme.everydayExpressions: {
    'words-adverbs/lesson-connectors.always', // πάντα
    'words-adverbs/nov05-usually', // συνήθως
    'words-adverbs/nov05-often', // συχνά
    'words-adverbs/nov05-rarely', // σπάνια
    'words-adverbs/oct16-ever-never', // ποτέ
    'words-adverbs/nov05-sometime', // κάποτε
    'words-adverbs/again', // ξανά
    'words-adverbs/lesson-connectors.still-yet', // ακόμα
    'words-adverbs/only', // μόνο
    'words-adverbs/small-words.also', // επίσης
    'words-adverbs/work-life-together', // μαζί
    'words-adverbs/journeys-approximately', // περίπου
    'words-adverbs/journeys-exactly', // ακριβώς
    'words-adverbs/nov05-almost', // σχεδόν
    'words-adverbs/languages-fairly', // αρκετά
    'words-adverbs/languages-little', // λίγο
    'words-adverbs/languages-not-at-all', // καθόλου
    'words-adverbs/languages-so', // τόσο
    'words-adverbs/work-life-very', // πολύ
    'words-adverbs/oct16-perhaps', // ίσως
    'words-adverbs/transport-certainly', // σίγουρα
    'words-adverbs/nov05-early', // νωρίς
    'words-adverbs/nov05-late', // αργά
    'words-adverbs/small-words.now', // τώρα
    'words-adverbs/transport-afterwards', // μετά
    'words-adverbs/nov18-first-adverb', // πρώτα
    'words-adverbs/nov18-afterwards', // ύστερα
    'words-adverbs/nov25-then', // τότε
    'words-adverbs/dec07-immediately', // αμέσως
    'words-adverbs/dec07-probably', // μάλλον
    'words-adverbs/dec02-naturally', // φυσικά
    'words-adverbs/nov25-of-course', // βεβαίως
    'words-adverbs/languages-unfortunately', // δυστυχώς
    'words-adverbs/nov25-fortunately', // ευτυχώς
    'words-adverbs/transport-so', // λοιπόν
    'words-adverbs/nov18-somewhere', // κάπου
    'words-adverbs/dec07-elsewhere', // αλλού
    'words-adverbs/journeys-everywhere', // παντού
    'words-adverbs/journeys-nowhere', // πουθενά
    'words-adverbs/small-words.here', // εδώ
    'words-adverbs/small-words.there', // εκεί
    'words-adverbs/work-life-outside', // έξω
    'words-adverbs/dec07-inside', // μέσα
    'words-adverbs/small-words.today', // σήμερα
    'words-adverbs/small-words.tomorrow', // αύριο
    'words-adverbs/nov05-day-after-tomorrow', // μεθαύριο
    'words-adverbs/nov05-tonight', // απόψε
    'words-adverbs/nov25-this-year', // φέτος
    'words-pronouns/objects-something', // κάτι
    'words-pronouns/objects-every', // κάθε
    'words-pronouns/journeys-extra-other', // άλλος
    'words-pronouns/journeys-extra-someone', // κάποιος
    'words-pronouns/nov05-nothing', // τίποτα
    'words-pronouns/nov18-nobody', // κανείς
    'words-pronouns/dec02-some', // μερικοί
    'words-pronouns/family-everyone', // όλοι
    'words-pronouns/family-everything', // όλα
    'words-adjectives/transport-same', // ίδιος
    'words-adjectives/transport-next', // επόμενος
    'words-adjectives/dec02-previous', // προηγούμενος
    'words-adjectives/nov18-last', // τελευταίος
    'words-nouns/nov05-time-occasion', // φορά
    'words-nouns/objects-day', // μέρα
    'words-nouns/nov05-week', // εβδομάδα
    'words-nouns/nov05-month', // μήνας
    'phrases-everyday/objects-every-day', // Κάθε μέρα.
    'phrases-everyday/nov05-practice-many-times', // Πολλές φορές.
    'phrases-everyday/nov05-practice-sometimes', // Μερικές φορές.
    'phrases-everyday/nov05-practice-occasionally', // Κάπου κάπου.
    'phrases-everyday/nov05-practice-now-and-then', // Πότε πότε.
    'phrases-everyday/nov18-once-week', // Μία φορά την εβδομάδα.
    'phrases-everyday/nov18-anything-else', // Τίποτα άλλο;
    'phrases-everyday/nov25-next-time', // Την επόμενη φορά.
    'phrases-everyday/dec07-both', // Και οι δύο.
    'phrases-everyday/likes-like-it', // Μου αρέσει.
    'phrases-everyday/likes-dislike-it', // Δεν μου αρέσει.
    'phrases-everyday/dec02-not-sure', // Δεν είμαι σίγουρος.
    'phrases-everyday/dec02-dont-mind', // Δεν με πειράζει.
    'phrases-everyday/dec07-right', // Έχεις δίκιο.
  },
};
