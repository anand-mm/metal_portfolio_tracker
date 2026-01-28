import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/repositories/portfolio_repository.dart';
import '../../domain/repositories/price_repository.dart';
import '../../domain/entities/holding.dart';
import '../../../../core/enums/asset_type.dart';
import '../../../../core/utils/calculations.dart';
import 'portfolio_event.dart';
import 'portfolio_state.dart';

class PortfolioBloc extends Bloc<PortfolioEvent, PortfolioState> {
  final PortfolioRepository portfolioRepository;
  final PriceRepository priceRepository;

  PortfolioBloc({required this.portfolioRepository, required this.priceRepository}) : super(PortfolioState.initial()) {
    on<LoadPortfolio>(_onLoadPortfolio);
    on<AddHoldingEvent>(_onAddHolding);
    on<RefreshPrices>(_onRefreshPrices);
    on<UpdateHoldingEvent>(_onUpdateHolding);
    on<RemoveHoldingEvent>(_onRemoveHolding);
  }

  Future<void> _onLoadPortfolio(LoadPortfolio event, Emitter<PortfolioState> emit) async {
    emit(state.copyWith(loading: true));

    final holdings = await portfolioRepository.getHoldings();
    emit(state.copyWith(holdings: holdings, loading: false));
  }

  Future<void> _onRemoveHolding(RemoveHoldingEvent event, Emitter<PortfolioState> emit) async {
    await portfolioRepository.removeHolding(event.key);
    add(LoadPortfolio());
    add(RefreshPrices());
  }

  Future<void> _onUpdateHolding(UpdateHoldingEvent event, Emitter<PortfolioState> emit) async {
    await portfolioRepository.updateHolding(event.key, event.holding);
    add(LoadPortfolio());
    add(RefreshPrices());
  }

  Future<void> _onAddHolding(AddHoldingEvent event, Emitter<PortfolioState> emit) async {
    await portfolioRepository.addHolding(event.holding);
    add(LoadPortfolio());
    add(RefreshPrices());
  }

  Future<void> _onRefreshPrices(RefreshPrices event, Emitter<PortfolioState> emit) async {
    emit(state.copyWith(loading: true));

    final prices = <String, double>{};

    for (Holding holding in state.holdings) {
      try {
        final price = await priceRepository.getPrice(holding.symbol);
        prices[holding.symbol] = price.ltp;
      } catch (e) {
        // fallback if price fetch fails
        prices[holding.symbol] = 0;
      }
    }

    double totalValue = 0;
    double goldValue = 0;
    double silverValue = 0;

    for (Holding holding in state.holdings) {
      final ltp = prices[holding.symbol] ?? 0;
      final value = calculateCurrentValue(quantity: holding.quantity, ltp: ltp);

      totalValue += value;

      if (holding.assetType == AssetType.gold) {
        goldValue += value;
      } else if (holding.assetType == AssetType.silver) {
        silverValue += value;
      }
    }

    emit(
      state.copyWith(
        prices: prices,
        totalValue: totalValue,
        goldPercentage: calculatePercentage(part: goldValue, total: totalValue),
        silverPercentage: calculatePercentage(part: silverValue, total: totalValue),
        loading: false,
      ),
    );
  }
}
