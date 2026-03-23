import 'package:get_it/get_it.dart';
import '../features/watchlist/data/datasources/watchlist_local_datasource.dart';
import '../features/watchlist/data/repositories/watchlist_repository_impl.dart';
import '../features/watchlist/domain/repositories/watchlist_repository.dart';
import '../features/watchlist/domain/usecases/get_watchlist.dart';
import '../features/watchlist/domain/usecases/reorder_watchlist.dart';
import '../features/watchlist/domain/usecases/remove_from_watchlist.dart';
import '../features/watchlist/presentation/bloc/watchlist_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  sl.registerFactory(
    () => WatchlistBloc(
      getWatchlist: sl(),
      reorderWatchlist: sl(),
      removeFromWatchlist: sl(),
    ),
  );

  sl.registerLazySingleton(() => GetWatchlist(sl()));
  sl.registerLazySingleton(() => ReorderWatchlist(sl()));
  sl.registerLazySingleton(() => RemoveFromWatchlist(sl()));

  sl.registerLazySingleton<WatchlistRepository>(
    () => WatchlistRepositoryImpl(datasource: sl()),
  );

  sl.registerLazySingleton<WatchlistLocalDatasource>(
    () => WatchlistLocalDatasourceImpl(),
  );
}
