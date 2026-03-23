import '../../domain/entities/stock.dart';
import '../../domain/repositories/watchlist_repository.dart';
import '../datasources/watchlist_local_datasource.dart';

class WatchlistRepositoryImpl implements WatchlistRepository {
  final WatchlistLocalDatasource datasource;

  const WatchlistRepositoryImpl({required this.datasource});

  @override
  Future<List<Stock>> getWatchlist(int watchlistIndex) async {
    final models = await datasource.getWatchlist(watchlistIndex);
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<List<Stock>> reorderWatchlist({
    required int watchlistIndex,
    required int oldIndex,
    required int newIndex,
  }) async {
    final models = await datasource.reorderWatchlist(
      watchlistIndex: watchlistIndex,
      oldIndex: oldIndex,
      newIndex: newIndex,
    );
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<List<Stock>> removeFromWatchlist({
    required int watchlistIndex,
    required String stockId,
  }) async {
    final models = await datasource.removeFromWatchlist(
      watchlistIndex: watchlistIndex,
      stockId: stockId,
    );
    return models.map((m) => m.toEntity()).toList();
  }
}
