import '../../domain/entities/stock.dart';

class StockModel {
  final String id;
  final String symbol;
  final String exchange;
  final String segment;
  final double price;
  final double change;
  final double changePercent;

  const StockModel({
    required this.id,
    required this.symbol,
    required this.exchange,
    required this.segment,
    required this.price,
    required this.change,
    required this.changePercent,
  });

  Stock toEntity() {
    return Stock(
      id: id,
      symbol: symbol,
      exchange: _parseExchange(exchange),
      segment: _parseSegment(segment),
      price: price,
      change: change,
      changePercent: changePercent,
    );
  }

  static Exchange _parseExchange(String val) {
    switch (val.toUpperCase()) {
      case 'BSE':
        return Exchange.bse;
      default:
        return Exchange.nse;
    }
  }

  static Segment _parseSegment(String val) {
    switch (val.toUpperCase()) {
      case 'IDX':
      case 'INDEX':
        return Segment.idx;
      case 'MONTHLY':
        return Segment.monthly;
      default:
        return Segment.equity;
    }
  }

  factory StockModel.fromJson(Map<String, dynamic> json) {
    return StockModel(
      id: json['id'] as String,
      symbol: json['symbol'] as String,
      exchange: json['exchange'] as String,
      segment: json['segment'] as String,
      price: (json['price'] as num).toDouble(),
      change: (json['change'] as num).toDouble(),
      changePercent: (json['changePercent'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'symbol': symbol,
      'exchange': exchange,
      'segment': segment,
      'price': price,
      'change': change,
      'changePercent': changePercent,
    };
  }
}
