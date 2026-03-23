import 'package:equatable/equatable.dart';
import '../../domain/entities/stock.dart';

enum WatchlistStatus { initial, loading, loaded, error }

class WatchlistState extends Equatable {
  final WatchlistStatus status;
  final List<Stock> stocks;
  final int activeWatchlistIndex;
  final bool isEditMode;
  final String? errorMessage;

  const WatchlistState({
    this.status = WatchlistStatus.initial,
    this.stocks = const [],
    this.activeWatchlistIndex = 0,
    this.isEditMode = false,
    this.errorMessage,
  });

  WatchlistState copyWith({
    WatchlistStatus? status,
    List<Stock>? stocks,
    int? activeWatchlistIndex,
    bool? isEditMode,
    String? errorMessage,
  }) {
    return WatchlistState(
      status: status ?? this.status,
      stocks: stocks ?? this.stocks,
      activeWatchlistIndex: activeWatchlistIndex ?? this.activeWatchlistIndex,
      isEditMode: isEditMode ?? this.isEditMode,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props =>
      [status, stocks, activeWatchlistIndex, isEditMode, errorMessage];
}
