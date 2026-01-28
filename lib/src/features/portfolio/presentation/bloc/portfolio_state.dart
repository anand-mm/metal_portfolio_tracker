import 'package:equatable/equatable.dart';
import '../../domain/entities/holding.dart';
import '../../domain/entities/holding_item.dart';

class PortfolioState extends Equatable {
  final List<HoldingItem> items;
  final Map<String, double> prices;
  final double totalValue;
  final double goldPercentage;
  final double silverPercentage;
  final bool loading;

  const PortfolioState({
    required this.items,
    required this.prices,
    required this.totalValue,
    required this.goldPercentage,
    required this.silverPercentage,
    required this.loading,
  });

  factory PortfolioState.initial() {
    return const PortfolioState(items: [], prices: {}, totalValue: 0, goldPercentage: 0, silverPercentage: 0, loading: false);
  }

  PortfolioState copyWith({
    List<HoldingItem>? items,
    Map<String, double>? prices,
    double? totalValue,
    double? goldPercentage,
    double? silverPercentage,
    bool? loading,
  }) {
    return PortfolioState(
      items: items ?? this.items,
      prices: prices ?? this.prices,
      totalValue: totalValue ?? this.totalValue,
      goldPercentage: goldPercentage ?? this.goldPercentage,
      silverPercentage: silverPercentage ?? this.silverPercentage,
      loading: loading ?? this.loading,
    );
  }

  @override
  List<Object?> get props => [items, prices, totalValue, goldPercentage, silverPercentage, loading];
}
