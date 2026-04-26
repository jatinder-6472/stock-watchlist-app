import '../../domain/entities/stock.dart';

abstract class StockState {}

class StockInit extends StockState {}
class StockLoaderRun extends StockState {}

class StockDataGet extends StockState {
  final List<Stock> data;

  StockDataGet(this.data);
}

