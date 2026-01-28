import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/portfolio_bloc.dart';
import '../bloc/portfolio_event.dart';
import '../bloc/portfolio_state.dart';
import '../widgets/holding_list_item.dart';
import '../widgets/portfolio_summary_card.dart';
import 'add_holding_page.dart';

class PortfolioDashboardPage extends StatelessWidget {
  const PortfolioDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Portfolio'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const AddHoldingPage()));
            },
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              context.read<PortfolioBloc>().add(RefreshPrices());
            },
          ),
        ],
      ),
      body: BlocBuilder<PortfolioBloc, PortfolioState>(
        builder: (context, state) {
          if (state.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.holdings.isEmpty) {
            return const Center(child: Text('No holdings added'));
          }

          return Column(
            children: [
              PortfolioSummaryCard(state: state),
              const Divider(),
              Expanded(
                child: ListView.builder(
                  itemCount: state.holdings.length,
                  itemBuilder: (context, index) {
                    final holding = state.holdings[index];
                    final ltp = state.prices[holding.symbol] ?? 0;

                    return HoldingListItem(holding: holding, ltp: ltp, holdingKey: index);
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
