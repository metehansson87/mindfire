import 'seen_queue.dart';
import '../data/wordsnap_categories.dart';
import '../data/numduel_questions.dart';
import '../data/anagram_words.dart';
import '../data/target_word_questions.dart';

/// Tek bir maç oturumunu yönetir.
/// Tüm oyunlar için tekrarsız sıralama garantisi sağlar.
class GameSessionManager {
  final String language;

  late final SeenQueue<WordSnapCategory> _wordSnapQueue;
  late final SeenQueue<NumDuelQuestion> _numDuelQueue;
  late final SeenQueue<AnagramWord> _anagramQueue;
  late final SeenQueue<TargetWordQuestion> _targetWordQueue;

  GameSessionManager({this.language = 'tr'}) {
    // WordSnap — tüm kategoriler
    _wordSnapQueue = SeenQueue(wordSnapCategories);

    // NumDuel — tüm sorular karıştırılmış
    _numDuelQueue = SeenQueue(numDuelQuestions);

    // Anagram — dile göre filtreli
    final langWords = anagramWords.where((w) => w.language == language).toList();
    _anagramQueue = SeenQueue(langWords.isNotEmpty ? langWords : anagramWords);

    // Target Word — dile göre filtreli
    final langQuestions = targetWordQuestions.where((q) => q.language == language).toList();
    _targetWordQueue = SeenQueue(langQuestions.isNotEmpty ? langQuestions : targetWordQuestions);
  }

  WordSnapCategory nextWordSnapCategory() => _wordSnapQueue.next();
  NumDuelQuestion nextNumDuelQuestion() => _numDuelQueue.next();
  AnagramWord nextAnagramWord() => _anagramQueue.next();
  TargetWordQuestion nextTargetWordQuestion() => _targetWordQueue.next();

  void resetAll() {
    _wordSnapQueue.reset();
    _numDuelQueue.reset();
    _anagramQueue.reset();
    _targetWordQueue.reset();
  }

  // İstatistikler
  Map<String, int> get remainingCounts => {
    'wordSnap': _wordSnapQueue.remainingCount,
    'numDuel': _numDuelQueue.remainingCount,
    'anagram': _anagramQueue.remainingCount,
    'targetWord': _targetWordQueue.remainingCount,
  };
}
