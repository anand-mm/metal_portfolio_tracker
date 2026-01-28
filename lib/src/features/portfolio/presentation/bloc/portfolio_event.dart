import 'package:equatable/equatable.dart';
import '../../domain/entities/holding.dart';
import '../../domain/entities/holding_item.dart';

abstract class PortfolioEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadPortfolio extends PortfolioEvent {}

class AddHoldingEvent extends PortfolioEvent {
  final HoldingItem holdingItem;

  AddHoldingEvent(this.holdingItem);

  @override
  List<Object?> get props => [holdingItem];
}

class UpdateHoldingEvent extends PortfolioEvent {
  final int key;
  final Holding holding;

  UpdateHoldingEvent(this.key, this.holding);

  @override
  List<Object?> get props => [key, holding];
}

class RemoveHoldingEvent extends PortfolioEvent {
  final int key;

  RemoveHoldingEvent(this.key);

  @override
  List<Object?> get props => [key];
}

class RefreshPrices extends PortfolioEvent {}
