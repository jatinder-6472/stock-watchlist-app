import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/repositories/stock_repo.dart';
import 'stock_event.dart';
import 'stock_state.dart';

class StockBloc extends Bloc<StockEvent, StockState> {
  final StockRepository repo;

  StockBloc(this.repo) : super(StockInit()) {

    on<GetStocksList>((event, emit) async {
      emit(StockLoaderRun());
      final data = repo.getStocksData();
      emit(StockDataGet(data));
    });

    on<ReorderStocks>((event, emit) {
      final currentState = state;

      if (currentState is StockDataGet) {
        final currentList = List.of(currentState.data);

        int oldIndex = event.oldIndex;
        int newIndex = event.newIndex;

        if (newIndex > oldIndex) {
          newIndex -= 1;
        }

        final item = currentList.removeAt(oldIndex);
        currentList.insert(newIndex, item);

        emit(StockDataGet(currentList));
      }
    });
  }
}