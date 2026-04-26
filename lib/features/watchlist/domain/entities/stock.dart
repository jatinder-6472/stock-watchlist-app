class Stock {
  final int? id;
  final String? name;
  final String? price;
  final String? symbol;
  final String? type;

  Stock({this.id,this.name,this.price,this.symbol,this.type});

  factory Stock.fromJson(Map<String, dynamic> json) {
    return Stock(
      id: json['id'],
      name: json['name'],
      symbol: json['symbol'],
      price: json['price'],
      type: json['type'],
    );
  }
}