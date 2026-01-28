import '../../domain/entities/market_price.dart';
import '../../domain/repositories/price_repository.dart';
import '../datasource/nse_price_remote_datasource.dart';

class PriceRepositoryImpl implements PriceRepository {
  final NsePriceRemoteDataSource remoteDataSource;

  PriceRepositoryImpl(this.remoteDataSource);

  @override
  Future<MarketPrice> getPrice(String symbol) async {
    return remoteDataSource.fetchPrice(symbol);
  }
}
