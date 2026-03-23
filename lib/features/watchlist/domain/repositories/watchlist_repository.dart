import '../entities/stock.dart';

abstract class WatchlistRepository {
  Future<List<Stock>> getWatchlist(int watchlistIndex);
  Future<List<Stock>> reorderWatchlist({
    required int watchlistIndex,
    required int oldIndex,
    required int newIndex,
  });
  Future<List<Stock>> removeFromWatchlist({
    required int watchlistIndex,
    required String stockId,
  });
}
