import '../entities/stock.dart';
import '../repositories/watchlist_repository.dart';

class RemoveFromWatchlist {
  final WatchlistRepository repository;

  const RemoveFromWatchlist(this.repository);

  Future<List<Stock>> call({
    required int watchlistIndex,
    required String stockId,
  }) {
    return repository.removeFromWatchlist(
      watchlistIndex: watchlistIndex,
      stockId: stockId,
    );
  }
}
