import 'package:equatable/equatable.dart';

abstract class WatchlistEvent extends Equatable {
  const WatchlistEvent();

  @override
  List<Object?> get props => [];
}

class LoadWatchlist extends WatchlistEvent {
  final int watchlistIndex;

  const LoadWatchlist({required this.watchlistIndex});

  @override
  List<Object?> get props => [watchlistIndex];
}

class ReorderStocks extends WatchlistEvent {
  final int oldIndex;
  final int newIndex;

  const ReorderStocks({
    required this.oldIndex,
    required this.newIndex,
  });

  @override
  List<Object?> get props => [oldIndex, newIndex];
}

class RemoveStock extends WatchlistEvent {
  final String stockId;

  const RemoveStock({required this.stockId});

  @override
  List<Object?> get props => [stockId];
}

class ToggleEditMode extends WatchlistEvent {
  const ToggleEditMode();
}

class SwitchWatchlist extends WatchlistEvent {
  final int watchlistIndex;

  const SwitchWatchlist({required this.watchlistIndex});

  @override
  List<Object?> get props => [watchlistIndex];
}
