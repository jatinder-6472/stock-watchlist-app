import '../../domain/entities/stock.dart';
import '../../domain/repositories/stock_repo.dart';
import '../datasource/sample_stock_data.dart';

class StockRepoImpl implements StockRepository {
  @override
  List<Stock> getStocksData() {
    return stocksJson
        .map((e) => Stock(
              id: e['id'],
              name: e['name'],
              price: e['price'],
              symbol: e['symbol'],
              type: e['type'],
            ))
        .toList();
  }
}