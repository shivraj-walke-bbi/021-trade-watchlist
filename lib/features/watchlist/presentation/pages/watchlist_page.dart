import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/stock.dart';
import '../bloc/watchlist_bloc.dart';
import '../bloc/watchlist_event.dart';
import '../bloc/watchlist_state.dart';
import '../widgets/market_ticker_bar.dart';
import '../widgets/watchlist_tab_bar.dart';
import '../widgets/stock_tile.dart';

class WatchlistPage extends StatelessWidget {
  const WatchlistPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WatchlistBloc, WatchlistState>(
      builder: (context, state) {
        return Scaffold(
          body: SafeArea(
            child: state.isEditMode
                ? _EditView(stocks: state.stocks)
                : _WatchlistView(state: state),
          ),
          bottomNavigationBar: state.isEditMode
              ? null
              : BottomNavigationBar(
                  currentIndex: 0,
                  items: const [
                    BottomNavigationBarItem(
                      icon: Icon(Icons.bookmark_outline),
                      activeIcon: Icon(Icons.bookmark),
                      label: 'Watchlist',
                    ),
                    BottomNavigationBarItem(
                      icon: Icon(Icons.shopping_cart_outlined),
                      label: 'Orders',
                    ),
                    BottomNavigationBarItem(
                      icon: Icon(Icons.flash_on_outlined),
                      label: 'GTT+',
                    ),
                    BottomNavigationBarItem(
                      icon: Icon(Icons.calendar_today_outlined),
                      label: 'Portfolio',
                    ),
                    BottomNavigationBarItem(
                      icon: Icon(Icons.account_balance_outlined),
                      label: 'Funds',
                    ),
                    BottomNavigationBarItem(
                      icon: Icon(Icons.person_outline),
                      label: 'Profile',
                    ),
                  ],
                ),
        );
      },
    );
  }
}

class _WatchlistView extends StatelessWidget {
  final WatchlistState state;

  const _WatchlistView({required this.state});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const MarketTickerBar(),
        Padding(
          padding: const EdgeInsets.all(16),
          child: GestureDetector(
            onTap: () {},
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Row(
                children: [
                  Icon(Icons.search, color: AppColors.textSecondary, size: 20),
                  SizedBox(width: 12),
                  Text(
                    'Search for instruments',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        // Tab bar
        WatchlistTabBar(
          activeIndex: state.activeWatchlistIndex,
          onTabChanged: (i) {
            context
                .read<WatchlistBloc>()
                .add(SwitchWatchlist(watchlistIndex: i));
          },
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: [
              _buildChip(
                icon: Icons.tune,
                label: 'Sort by',
                onTap: () {},
              ),
              const Spacer(),
              GestureDetector(
                onTap: () {
                  context.read<WatchlistBloc>().add(const ToggleEditMode());
                },
                child: const Text(
                  'Edit',
                  style: TextStyle(
                    color: AppColors.accent,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
        Expanded(child: _buildStockList(context, state)),
      ],
    );
  }

  Widget _buildChip({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: AppColors.textPrimary),
            const SizedBox(width: 6),
            Text(
              label,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStockList(BuildContext context, WatchlistState state) {
    if (state.status == WatchlistStatus.loading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.status == WatchlistStatus.error) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(state.errorMessage ?? 'Something went wrong'),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                context.read<WatchlistBloc>().add(
                      LoadWatchlist(watchlistIndex: state.activeWatchlistIndex),
                    );
              },
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    if (state.stocks.isEmpty) {
      return const Center(
        child: Text(
          'No stocks in this watchlist',
          style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
        ),
      );
    }

    return ListView.separated(
      padding: EdgeInsets.zero,
      itemCount: state.stocks.length,
      separatorBuilder: (_, __) => const Divider(),
      itemBuilder: (_, i) => StockTile(stock: state.stocks[i]),
    );
  }
}

class _EditView extends StatelessWidget {
  final List<Stock> stocks;

  const _EditView({required this.stocks});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: Row(
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () {
                  context.read<WatchlistBloc>().add(const ToggleEditMode());
                },
              ),
              const SizedBox(width: 8),
              const Text(
                'Edit Watchlist 1',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.divider),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                const Expanded(
                  child: Text(
                    'Watchlist 1',
                    style:
                        TextStyle(fontSize: 15, color: AppColors.textPrimary),
                  ),
                ),
                Icon(Icons.edit, size: 20, color: Colors.grey.shade400),
              ],
            ),
          ),
        ),
        Expanded(
          child: ReorderableListView.builder(
            buildDefaultDragHandles: false,
            itemCount: stocks.length,
            proxyDecorator: (child, index, animation) {
              return AnimatedBuilder(
                animation: animation,
                builder: (context, child) {
                  final elevation = Tween<double>(begin: 0, end: 6)
                      .animate(CurvedAnimation(
                        parent: animation,
                        curve: Curves.easeInOut,
                      ))
                      .value;
                  return Material(
                    elevation: elevation,
                    shadowColor: Colors.black26,
                    color: AppColors.background,
                    child: child,
                  );
                },
                child: child,
              );
            },
            onReorder: (oldIndex, newIndex) {
              if (newIndex > oldIndex) newIndex--;
              context.read<WatchlistBloc>().add(
                    ReorderStocks(oldIndex: oldIndex, newIndex: newIndex),
                  );
            },
            itemBuilder: (context, i) {
              final stock = stocks[i];
              return Column(
                key: ValueKey(stock.id),
                children: [
                  ReorderableDragStartListener(
                    index: i,
                    child: StockTile(
                      stock: stock,
                      isEditMode: true,
                      onDelete: () {
                        context.read<WatchlistBloc>().add(
                              RemoveStock(stockId: stock.id),
                            );
                      },
                    ),
                  ),
                  const Divider(),
                ],
              );
            },
          ),
        ),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      side: const BorderSide(color: AppColors.divider),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'Edit other watchlists',
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      context.read<WatchlistBloc>().add(const ToggleEditMode());
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.textPrimary,
                      foregroundColor: AppColors.background,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      elevation: 0,
                    ),
                    child: const Text(
                      'Save Watchlist',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class AnimatedBuilder extends StatelessWidget {
  final Animation<double> animation;
  final Widget Function(BuildContext, Widget?) builder;
  final Widget? child;

  const AnimatedBuilder({
    super.key,
    required this.animation,
    required this.builder,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder2(
      animation: animation,
      builder: builder,
      child: child,
    );
  }
}

class AnimatedBuilder2 extends AnimatedWidget {
  final Widget Function(BuildContext, Widget?) builder;
  final Widget? child;

  const AnimatedBuilder2({
    super.key,
    required Animation<double> animation,
    required this.builder,
    this.child,
  }) : super(listenable: animation);

  @override
  Widget build(BuildContext context) {
    return builder(context, child);
  }
}
