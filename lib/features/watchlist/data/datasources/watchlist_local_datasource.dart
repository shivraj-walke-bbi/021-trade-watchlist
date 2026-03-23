import '../models/stock_model.dart';

abstract class WatchlistLocalDatasource {
  Future<List<StockModel>> getWatchlist(int watchlistIndex);
  Future<List<StockModel>> reorderWatchlist({
    required int watchlistIndex,
    required int oldIndex,
    required int newIndex,
  });
  Future<List<StockModel>> removeFromWatchlist({
    required int watchlistIndex,
    required String stockId,
  });
}

class WatchlistLocalDatasourceImpl implements WatchlistLocalDatasource {
  final Map<int, List<StockModel>> _watchlists = {
    0: [
      const StockModel(
        id: 'reliance_nse',
        symbol: 'RELIANCE',
        exchange: 'NSE',
        segment: 'EQ',
        price: 1374.10,
        change: -4.40,
        changePercent: -0.32,
      ),
      const StockModel(
        id: 'hdfcbank_nse',
        symbol: 'HDFCBANK',
        exchange: 'NSE',
        segment: 'EQ',
        price: 966.85,
        change: 0.85,
        changePercent: 0.09,
      ),
      const StockModel(
        id: 'asianpaint_nse',
        symbol: 'ASIANPAINT',
        exchange: 'NSE',
        segment: 'EQ',
        price: 2537.40,
        change: 6.60,
        changePercent: 0.26,
      ),
      const StockModel(
        id: 'nifty_it',
        symbol: 'NIFTY IT',
        exchange: 'NSE',
        segment: 'INDEX',
        price: 35187.30,
        change: 876.86,
        changePercent: 2.56,
      ),
      const StockModel(
        id: 'reliance_sep_1880_ce',
        symbol: 'RELIANCE SEP 1880 CE',
        exchange: 'NSE',
        segment: 'MONTHLY',
        price: 0.00,
        change: 0.00,
        changePercent: 0.00,
      ),
      const StockModel(
        id: 'reliance_sep_1370_pe',
        symbol: 'RELIANCE SEP 1370 PE',
        exchange: 'NSE',
        segment: 'MONTHLY',
        price: 19.20,
        change: 1.00,
        changePercent: 5.49,
      ),
      const StockModel(
        id: 'mrf_nse',
        symbol: 'MRF',
        exchange: 'NSE',
        segment: 'EQ',
        price: 147625.00,
        change: 550.00,
        changePercent: 0.37,
      ),
      const StockModel(
        id: 'mrf_bse',
        symbol: 'MRF',
        exchange: 'BSE',
        segment: 'EQ',
        price: 147439.45,
        change: 463.80,
        changePercent: 0.32,
      ),
    ],
    1: [],
    2: [],
  };

  @override
  Future<List<StockModel>> getWatchlist(int watchlistIndex) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return List<StockModel>.from(_watchlists[watchlistIndex] ?? []);
  }

  @override
  Future<List<StockModel>> reorderWatchlist({
    required int watchlistIndex,
    required int oldIndex,
    required int newIndex,
  }) async {
    final list = _watchlists[watchlistIndex];
    if (list == null) return [];

    final item = list.removeAt(oldIndex);
    list.insert(newIndex, item);

    return List<StockModel>.from(list);
  }

  @override
  Future<List<StockModel>> removeFromWatchlist({
    required int watchlistIndex,
    required String stockId,
  }) async {
    final list = _watchlists[watchlistIndex];
    if (list == null) return [];

    list.removeWhere((s) => s.id == stockId);
    return List<StockModel>.from(list);
  }
}
