class Price {
  final String id;
  final String productId;
  final String supermarketId;
  final double price;
  final DateTime updatedAt;

  Price({
    required this.id,
    required this.productId,
    required this.supermarketId,
    required this.price,
    required this.updatedAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'productId': productId,
      'supermarketId': supermarketId,
      'price': price,
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory Price.fromMap(Map<String, dynamic> map) {
    return Price(
      id: map['id'] ?? '',
      productId: map['productId'] ?? '',
      supermarketId: map['supermarketId'] ?? '',
      price: (map['price'] ?? 0).toDouble(),
      updatedAt: DateTime.parse(map['updatedAt']),
    );
  }
}
