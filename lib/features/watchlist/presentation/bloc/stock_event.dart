abstract class StockEvent {}

class GetStocksList extends StockEvent {}

class ReorderStocks extends StockEvent {
  final int oldIndex;
  final int newIndex;

  ReorderStocks(this.oldIndex, this.newIndex);
}