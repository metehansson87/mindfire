import 'dart:collection';

/// Tekrarsız sıralı çıkarım motoru.
/// Bir eleman havuzdan seçilince, tüm havuz tükenmeden yeniden seçilemez.
class SeenQueue<T> {
  final List<T> _pool;
  final Queue<T> _seen = Queue();
  final List<T> _remaining;

  SeenQueue(List<T> pool)
      : _pool = List.from(pool),
        _remaining = List.from(pool)..shuffle();

  T next() {
    if (_remaining.isEmpty) {
      // Tüm elemanlar gösterildi — havuzu sıfırla
      _remaining.addAll(_pool);
      _remaining.shuffle();
    }
    final item = _remaining.removeAt(0);
    _seen.add(item);
    return item;
  }

  void reset() {
    _remaining.clear();
    _remaining.addAll(_pool);
    _remaining.shuffle();
    _seen.clear();
  }

  int get remainingCount => _remaining.length;
  int get totalCount => _pool.length;
}
