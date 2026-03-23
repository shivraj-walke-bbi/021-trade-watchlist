import '../entities/stock.dart';
import '../repositories/watchlist_repository.dart';

class GetWatchlist {
  final WatchlistRepository repository;

  const GetWatchlist(this.repository);

  Future<List<Stock>> call(int watchlistIndex) {
    return repository.getWatchlist(watchlistIndex);
  }
}
