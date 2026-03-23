import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/stock.dart';

class StockTile extends StatelessWidget {
  final Stock stock;
  final bool isEditMode;
  final VoidCallback? onDelete;

  const StockTile({
    super.key,
    required this.stock,
    this.isEditMode = false,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.background,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: isEditMode ? _buildEditRow() : _buildDisplayRow(),
    );
  }

  Widget _buildDisplayRow() {
    final changeColor = stock.isNeutral
        ? AppColors.neutral
        : stock.isPositive
            ? AppColors.positive
            : AppColors.negative;

    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                stock.symbol,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                '${stock.exchangeLabel} | ${stock.segmentLabel}',
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              stock.formattedPrice,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: changeColor,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              '${stock.formattedChange} ${stock.formattedChangePercent}',
              style: TextStyle(fontSize: 12, color: changeColor),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildEditRow() {
    return Row(
      children: [
        const Icon(
          Icons.drag_handle,
          color: AppColors.textSecondary,
          size: 24,
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Text(
            stock.symbol,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: AppColors.textSecondary,
            ),
          ),
        ),
        IconButton(
          icon: const Icon(Icons.delete_outline, size: 24),
          color: AppColors.textPrimary,
          onPressed: onDelete,
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
        ),
      ],
    );
  }
}
