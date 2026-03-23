import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_watchlist.dart';
import '../../domain/usecases/reorder_watchlist.dart';
import '../../domain/usecases/remove_from_watchlist.dart';
import 'watchlist_event.dart';
import 'watchlist_state.dart';

class WatchlistBloc extends Bloc<WatchlistEvent, WatchlistState> {
  final GetWatchlist getWatchlist;
  final ReorderWatchlist reorderWatchlist;
  final RemoveFromWatchlist removeFromWatchlist;

  WatchlistBloc({
    required this.getWatchlist,
    required this.reorderWatchlist,
    required this.removeFromWatchlist,
  }) : super(const WatchlistState()) {
    on<LoadWatchlist>(_onLoadWatchlist);
    on<ReorderStocks>(_onReorderStocks);
    on<RemoveStock>(_onRemoveStock);
    on<ToggleEditMode>(_onToggleEditMode);
    on<SwitchWatchlist>(_onSwitchWatchlist);
  }

  Future<void> _onLoadWatchlist(
    LoadWatchlist event,
    Emitter<WatchlistState> emit,
  ) async {
    emit(state.copyWith(status: WatchlistStatus.loading));
    try {
      final stocks = await getWatchlist(event.watchlistIndex);
      emit(state.copyWith(
        status: WatchlistStatus.loaded,
        stocks: stocks,
        activeWatchlistIndex: event.watchlistIndex,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: WatchlistStatus.error,
        errorMessage: 'Failed to load watchlist',
      ));
    }
  }

  Future<void> _onReorderStocks(
    ReorderStocks event,
    Emitter<WatchlistState> emit,
  ) async {
    final currentStocks = List.of(state.stocks);
    final item = currentStocks.removeAt(event.oldIndex);
    currentStocks.insert(event.newIndex, item);
    emit(state.copyWith(stocks: currentStocks));

    try {
      await reorderWatchlist(
        watchlistIndex: state.activeWatchlistIndex,
        oldIndex: event.oldIndex,
        newIndex: event.newIndex,
      );
    } catch (e) {
      final reverted = await getWatchlist(state.activeWatchlistIndex);
      emit(state.copyWith(stocks: reverted));
    }
  }

  Future<void> _onRemoveStock(
    RemoveStock event,
    Emitter<WatchlistState> emit,
  ) async {
    try {
      final stocks = await removeFromWatchlist(
        watchlistIndex: state.activeWatchlistIndex,
        stockId: event.stockId,
      );
      emit(state.copyWith(stocks: stocks));
    } catch (e) {
      emit(state.copyWith(
        status: WatchlistStatus.error,
        errorMessage: 'Failed to remove stock',
      ));
    }
  }

  void _onToggleEditMode(
    ToggleEditMode event,
    Emitter<WatchlistState> emit,
  ) {
    emit(state.copyWith(isEditMode: !state.isEditMode));
  }

  Future<void> _onSwitchWatchlist(
    SwitchWatchlist event,
    Emitter<WatchlistState> emit,
  ) async {
    emit(state.copyWith(
      isEditMode: false,
      status: WatchlistStatus.loading,
    ));
    try {
      final stocks = await getWatchlist(event.watchlistIndex);
      emit(state.copyWith(
        status: WatchlistStatus.loaded,
        stocks: stocks,
        activeWatchlistIndex: event.watchlistIndex,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: WatchlistStatus.error,
        errorMessage: 'Failed to load watchlist',
      ));
    }
  }
}
