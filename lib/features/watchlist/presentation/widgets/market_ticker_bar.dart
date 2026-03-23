import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class MarketTicker {
  final String label;
  final String exchange;
  final double value;
  final double change;
  final double changePercent;

  const MarketTicker({
    required this.label,
    required this.exchange,
    required this.value,
    required this.change,
    required this.changePercent,
  });

  bool get isPositive => change >= 0;
}

class MarketTickerBar extends StatelessWidget {
  const MarketTickerBar({super.key});

  static const List<MarketTicker> _tickers = [
    MarketTicker(
      label: 'SENSEX 18TH SEP 8...',
      exchange: 'BSE',
      value: 1225.55,
      change: 144.50,
      changePercent: 13.3,
    ),
    MarketTicker(
      label: 'NIFTY BANK',
      exchange: '',
      value: 54170.15,
      change: -16.75,
      changePercent: -0.03,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: AppColors.divider, width: 0.5),
        ),
      ),
      child: Row(
        children: [
          ..._tickers.map((t) => Expanded(child: _TickerItem(ticker: t))),
          const Icon(Icons.chevron_right, color: AppColors.textSecondary),
        ],
      ),
    );
  }
}

class _TickerItem extends StatelessWidget {
  final MarketTicker ticker;

  const _TickerItem({required this.ticker});

  @override
  Widget build(BuildContext context) {
    final changeColor =
        ticker.isPositive ? AppColors.positive : AppColors.negative;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Flexible(
              child: Text(
                ticker.label,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (ticker.exchange.isNotEmpty) ...[
              const SizedBox(width: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(2),
                ),
                child: Text(
                  ticker.exchange,
                  style: const TextStyle(
                      fontSize: 10, color: AppColors.textSecondary),
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: 4),
        Row(
          children: [
            Text(
              ticker.value.toStringAsFixed(2),
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(width: 6),
            Text(
              '${ticker.change >= 0 ? '' : ''}${ticker.change.toStringAsFixed(2)} (${ticker.changePercent.toStringAsFixed(1)}...)',
              style: TextStyle(fontSize: 12, color: changeColor),
            ),
          ],
        ),
      ],
    );
  }
}
