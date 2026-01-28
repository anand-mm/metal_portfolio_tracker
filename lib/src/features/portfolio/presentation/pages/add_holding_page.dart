import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/holding.dart';
import '../../../../core/enums/asset_type.dart';
import '../bloc/portfolio_bloc.dart';
import '../bloc/portfolio_event.dart';

class AddHoldingPage extends StatefulWidget {
  final Holding? existingHolding;
  final int? holdingKey;

  const AddHoldingPage({super.key, this.existingHolding, this.holdingKey});

  @override
  State<AddHoldingPage> createState() => _AddHoldingPageState();
}

class _AddHoldingPageState extends State<AddHoldingPage> {
  final _formKey = GlobalKey<FormState>();

  final _symbolController = TextEditingController();
  final _nameController = TextEditingController();
  final _qtyController = TextEditingController();
  final _avgPriceController = TextEditingController();

  AssetType _assetType = AssetType.gold;
  final DateTime _buyDate = DateTime.now();

  @override
  void initState() {
    super.initState();

    if (widget.existingHolding != null) {
      final h = widget.existingHolding!;
      _symbolController.text = h.symbol;
      _nameController.text = h.name;
      _qtyController.text = h.quantity.toString();
      _avgPriceController.text = h.avgPrice.toString();
      _assetType = h.assetType;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Holding')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              DropdownButtonFormField<AssetType>(
                initialValue: _assetType,
                items: const [
                  DropdownMenuItem(value: AssetType.gold, child: Text('Gold')),
                  DropdownMenuItem(value: AssetType.silver, child: Text('Silver')),
                  DropdownMenuItem(value: AssetType.stock, child: Text('Stock')),
                ],
                onChanged: (val) => setState(() => _assetType = val!),
                decoration: const InputDecoration(labelText: 'Asset Type'),
              ),
              TextFormField(
                controller: _symbolController,
                decoration: const InputDecoration(labelText: 'Symbol (e.g GOLDBEES)'),
                validator: (v) => v == null || v.isEmpty ? 'Enter symbol' : null,
              ),
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: 'Name'),
                validator: (v) => v == null || v.isEmpty ? 'Enter name' : null,
              ),
              TextFormField(
                controller: _qtyController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Quantity'),
                validator: (v) => v == null || double.tryParse(v) == null ? 'Enter valid quantity' : null,
              ),
              TextFormField(
                controller: _avgPriceController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Average Buy Price'),
                validator: (v) => v == null || double.tryParse(v) == null ? 'Enter valid price' : null,
              ),
              const SizedBox(height: 16),
              ElevatedButton(onPressed: _saveHolding, child: const Text('Save Holding')),
            ],
          ),
        ),
      ),
    );
  }

  void _saveHolding() async {
    if (!_formKey.currentState!.validate()) return;

    final symbol = _symbolController.text.trim().toUpperCase();

    final isValid = await _isValidSymbol(context, symbol);

    if (!isValid) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Invalid symbol. Please check NSE symbol.')));
      return;
    }

    final holding = Holding(
      symbol: _symbolController.text.trim().toUpperCase(),
      name: _nameController.text.trim(),
      quantity: double.parse(_qtyController.text),
      avgPrice: double.parse(_avgPriceController.text),
      buyDate: _buyDate,
      assetType: _assetType,
    );

  final bloc = context.read<PortfolioBloc>();

  if (widget.holdingKey != null) {
    bloc.add(UpdateHoldingEvent(widget.holdingKey!, holding));
  } else {
    bloc.add(AddHoldingEvent(holding));
  }

  Navigator.pop(context);
  }

  Future<bool> _isValidSymbol(BuildContext context, String symbol) async {
    try {
      final priceRepo = context.read<PortfolioBloc>().priceRepository;
      await priceRepo.getPrice(symbol);
      return true;
    } catch (_) {
      return false;
    }
  }
}
