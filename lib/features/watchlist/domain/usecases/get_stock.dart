import '../entities/stock.dart';
import '../repositories/stock_repo.dart';

class GetStocks {
  final StockRepository repository;

  GetStocks(this.repository);

  List<Stock> getStocksData() {
    return repository.getStocksData();
  }
}