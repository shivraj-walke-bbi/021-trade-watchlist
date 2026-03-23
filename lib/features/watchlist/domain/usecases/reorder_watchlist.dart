import '../entities/stock.dart';
import '../repositories/watchlist_repository.dart';

class ReorderWatchlist {
  final WatchlistRepository repository;

  const ReorderWatchlist(this.repository);

  Future<List<Stock>> call({
    required int watchlistIndex,
    required int oldIndex,
    required int newIndex,
  }) {
    return repository.reorderWatchlist(
      watchlistIndex: watchlistIndex,
      oldIndex: oldIndex,
      newIndex: newIndex,
    );
  }
}
