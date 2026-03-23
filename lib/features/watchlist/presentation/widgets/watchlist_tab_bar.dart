import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class WatchlistTabBar extends StatelessWidget {
  final int activeIndex;
  final ValueChanged<int> onTabChanged;

  static const List<String> _tabLabels = [
    'Watchlist 1',
    'Watchlist 5',
    'Watchlist 6'
  ];

  const WatchlistTabBar({
    super.key,
    required this.activeIndex,
    required this.onTabChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: AppColors.divider, width: 0.5),
        ),
      ),
      child: Row(
        children: List.generate(_tabLabels.length, (i) {
          final isActive = i == activeIndex;
          return GestureDetector(
            onTap: () => onTabChanged(i),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 4),
              margin: const EdgeInsets.only(right: 24),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color:
                        isActive ? AppColors.textPrimary : Colors.transparent,
                    width: 2,
                  ),
                ),
              ),
              child: Text(
                _tabLabels[i],
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                  color: isActive
                      ? AppColors.textPrimary
                      : AppColors.textSecondary,
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
