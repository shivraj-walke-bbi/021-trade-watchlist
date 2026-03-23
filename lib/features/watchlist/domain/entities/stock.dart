import 'package:equatable/equatable.dart';

enum Exchange { nse, bse }

enum Segment { equity, idx, monthly }

class Stock extends Equatable {
  final String id;
  final String symbol;
  final Exchange exchange;
  final Segment segment;
  final double price;
  final double change;
  final double changePercent;

  const Stock({
    required this.id,
    required this.symbol,
    required this.exchange,
    required this.segment,
    required this.price,
    required this.change,
    required this.changePercent,
  });

  bool get isPositive => change >= 0;
  bool get isNeutral => change == 0;

  String get exchangeLabel {
    switch (exchange) {
      case Exchange.nse:
        return 'NSE';
      case Exchange.bse:
        return 'BSE';
    }
  }

  String get segmentLabel {
    switch (segment) {
      case Segment.equity:
        return 'EQ';
      case Segment.idx:
        return 'IDX';
      case Segment.monthly:
        return 'Monthly';
    }
  }

  String get formattedPrice {
    if (price >= 100000) {
      final lakh = price / 100000;
      final remainder = price % 100000;
      return '${lakh.toInt()},${_formatIndian(remainder.toInt())}.${_decimals(price)}';
    }
    return _formatWithDecimals(price);
  }

  String get formattedChange {
    final sign = change >= 0 ? '' : '';
    return '$sign${_formatWithDecimals(change.abs())}';
  }

  String get formattedChangePercent {
    return '(${changePercent >= 0 ? '' : ''}${changePercent.toStringAsFixed(2)}%)';
  }

  static String _formatIndian(int n) {
    final s = n.toString().padLeft(5, '0');
    return '${s.substring(0, 2)},${s.substring(2)}';
  }

  static String _decimals(double v) {
    return (v * 100 % 100).toInt().toString().padLeft(2, '0');
  }

  static String _formatWithDecimals(double v) {
    return v.toStringAsFixed(2).replaceAllMapped(
          RegExp(r'(\d)(?=(\d{3})+\.)'),
          (m) => '${m[1]},',
        );
  }

  Stock copyWith({
    String? id,
    String? symbol,
    Exchange? exchange,
    Segment? segment,
    double? price,
    double? change,
    double? changePercent,
  }) {
    return Stock(
      id: id ?? this.id,
      symbol: symbol ?? this.symbol,
      exchange: exchange ?? this.exchange,
      segment: segment ?? this.segment,
      price: price ?? this.price,
      change: change ?? this.change,
      changePercent: changePercent ?? this.changePercent,
    );
  }

  @override
  List<Object?> get props =>
      [id, symbol, exchange, segment, price, change, changePercent];
}
