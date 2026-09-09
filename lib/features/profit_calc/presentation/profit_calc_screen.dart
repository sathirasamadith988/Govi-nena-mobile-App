import 'package:flutter/material.dart';

import '../domain/market_prices.dart';

class ProfitCalcScreen extends StatefulWidget {
  const ProfitCalcScreen({super.key});

  @override
  State<ProfitCalcScreen> createState() => _ProfitCalcScreenState();
}

class _ProfitCalcScreenState extends State<ProfitCalcScreen> {
  final TextEditingController _weightController = TextEditingController();
  final TextEditingController _transportController = TextEditingController();
  WholesaleMarket _selectedMarket = WholesaleMarket.dambulla;
  double? _netProfit;

  @override
  void dispose() {
    _weightController.dispose();
    _transportController.dispose();
    super.dispose();
  }

  void _calculate() {
    final weight = double.tryParse(_weightController.text.trim()) ?? 0;
    final transportCost = double.tryParse(_transportController.text.trim()) ?? 0;
    final gross = weight * marketPricePerKgLkr[_selectedMarket]!;
    setState(() {
      _netProfit = gross - transportCost;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: <Widget>[
        Text(
          'Net Farmgate Profit Calculator',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _weightController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: const InputDecoration(
            labelText: 'Harvest Weight (kg)',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 12),
        DropdownButtonFormField<WholesaleMarket>(
          value: _selectedMarket,
          decoration: const InputDecoration(
            labelText: 'Wholesale Market',
            border: OutlineInputBorder(),
          ),
          items: WholesaleMarket.values
              .map(
                (market) => DropdownMenuItem<WholesaleMarket>(
                  value: market,
                  child: Text(marketLabel(market)),
                ),
              )
              .toList(),
          onChanged: (market) {
            if (market == null) {
              return;
            }
            setState(() {
              _selectedMarket = market;
            });
          },
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _transportController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: const InputDecoration(
            labelText: 'Transport Cost (LKR)',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 16),
        FilledButton.icon(
          onPressed: _calculate,
          icon: const Icon(Icons.calculate_outlined),
          label: const Text('Calculate Net Profit'),
        ),
        const SizedBox(height: 16),
        if (_netProfit != null)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    'Estimated Net Profit',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'LKR ${_netProfit!.toStringAsFixed(2)}',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
