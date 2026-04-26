import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stock_watchlist/features/watchlist/presentation/bloc/stock_bloc.dart';
import 'package:stock_watchlist/features/watchlist/presentation/bloc/stock_event.dart';
import 'package:stock_watchlist/features/watchlist/presentation/bloc/stock_state.dart';

class StockEditScreen extends StatefulWidget {
  const StockEditScreen({super.key});

  @override
  State<StockEditScreen> createState() => _StockEditScreenState();
}

class _StockEditScreenState extends State<StockEditScreen> {
  @override
  
    Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Watchlist"),
        centerTitle: true,
      ),
      body: BlocBuilder<StockBloc, StockState>(
        builder: (context, state) {

        if (state is StockDataGet) {
          final data = state.data;

         return ReorderableListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: data.length,
            onReorder: (oldIndex, newIndex) {
              context.read<StockBloc>().add(
                ReorderStocks(oldIndex, newIndex),
              );
            },
            itemBuilder: (context, index) {
              final stock = data[index];
              return Card(
                key: ValueKey(stock.id),
                margin: const EdgeInsets.symmetric(vertical: 6),
                child: ListTile(
                  title: Text(
                    stock.name ?? stock.name!,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text("\$${stock.price}"),
                  trailing: const Icon(Icons.drag_handle),
                ),
              );
            },
          );
        }
        return const SizedBox();
      })
    );
  }
}