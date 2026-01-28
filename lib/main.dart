import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:http/http.dart' as http;

import 'src/core/enums/asset_type_adapter.dart';
import 'src/features/portfolio/data/datasource/nse_price_remote_datasource.dart';
import 'src/features/portfolio/data/models/holding_hive_model.dart';
import 'src/features/portfolio/data/repositories/portfolio_repository_impl.dart';
import 'src/features/portfolio/data/repositories/price_repository_impl.dart';
import 'src/features/portfolio/presentation/bloc/portfolio_bloc.dart';
import 'src/features/portfolio/presentation/bloc/portfolio_event.dart';
import 'src/features/portfolio/presentation/pages/portfolio_dashboard_page.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() async {
  await Hive.initFlutter();

  Hive.registerAdapter(AssetTypeAdapter());
  Hive.registerAdapter(HoldingHiveModelAdapter());

  await Hive.openBox<HoldingHiveModel>('holdings');
final holdingsBox = Hive.box<HoldingHiveModel>('holdings');

final portfolioRepository = PortfolioRepositoryImpl(holdingsBox);
final priceRepository = PriceRepositoryImpl(NsePriceRemoteDataSourceImpl(http.Client()));

  runApp(MyApp(portfolioRepository: portfolioRepository, priceRepository: priceRepository));
}

class MyApp extends StatelessWidget {
  final PortfolioRepositoryImpl portfolioRepository;
  final PriceRepositoryImpl priceRepository;

  const MyApp({super.key, required this.portfolioRepository, required this.priceRepository});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => PortfolioBloc(portfolioRepository: portfolioRepository, priceRepository: priceRepository)
            ..add(LoadPortfolio())
            ..add(RefreshPrices()),
        ),
      ],
      child: const MaterialApp(debugShowCheckedModeBanner: false, home: PortfolioDashboardPage()),
    );
  }
}
