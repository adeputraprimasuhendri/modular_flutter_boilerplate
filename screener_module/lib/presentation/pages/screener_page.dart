import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:screener_module/presentation/bloc/screener_cubit.dart';
import 'package:screener_module/presentation/bloc/screener_state.dart';

class ScreenerPage extends StatefulWidget {
  const ScreenerPage({super.key});

  @override
  State<ScreenerPage> createState() => _ScreenerPageState();
}

class _ScreenerPageState extends State<ScreenerPage> {
  @override
  void initState() {
    super.initState();
    context.read<ScreenerCubit>().loadStocks();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Market Screener')),
      body: BlocBuilder<ScreenerCubit, ScreenerState>(
        builder: (context, state) {
          if (state is ScreenerLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is ScreenerError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(state.message),
                  ElevatedButton(
                    onPressed: () => context.read<ScreenerCubit>().loadStocks(),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          } else if (state is ScreenerLoaded) {
            return ListView.builder(
              itemCount: state.stocks.length,
              itemBuilder: (context, index) {
                final stock = state.stocks[index];
                return ListTile(
                  title: Text(stock.symbol),
                  subtitle: Text(stock.name),
                  trailing: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text('\$${stock.price.toStringAsFixed(2)}'),
                      Text(
                        '${stock.change >= 0 ? '+' : ''}${stock.change.toStringAsFixed(2)}%',
                        style: TextStyle(
                          color: stock.change >= 0 ? Colors.green : Colors.red,
                        ),
                      ),
                    ],
                  ),
                );
              },
            );
          }
          return const Center(child: Text('Initial State'));
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddSymbolDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showAddSymbolDialog(BuildContext context) {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder:
          (dialogContext) => AlertDialog(
            title: const Text('Add Symbol'),
            content: TextField(
              controller: controller,
              decoration: const InputDecoration(hintText: 'e.g. BTCUSDT'),
              textCapitalization: TextCapitalization.characters,
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: const Text('Cancel'),
              ),
              TextButton(
                onPressed: () {
                  final symbol = controller.text;
                  if (symbol.isNotEmpty) {
                    context.read<ScreenerCubit>().addSymbol(symbol);
                  }
                  Navigator.pop(dialogContext);
                },
                child: const Text('Add'),
              ),
            ],
          ),
    );
  }
}
