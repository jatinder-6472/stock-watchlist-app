import '../../domain/entities/stock.dart';

class StockModel extends Stock {
  StockModel({
    required int id,
    required String name,
    required int price,
  });

  factory StockModel.fromJson(Map<String, dynamic> json) {
    return StockModel(
      id: json['id'],
      name: json['name'],
      price: json['price'],
    );
  }
}