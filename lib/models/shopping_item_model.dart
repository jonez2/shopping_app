class ShoppingItemModel {
  final String id;
  final String name;
  final String category;
  final int quantity;
  final double price;
  final bool isBought;

  ShoppingItemModel({
    required this.id,
    required this.name,
    required this.category,
    required this.quantity,
    required this.price,
    this.isBought = false,
  });

  double get totalPrice => quantity * price;

  ShoppingItemModel copyWith({
    String? name,
    String? category,
    int? quantity,
    double? price,
    bool? isBought,
  })
  {
    return ShoppingItemModel(
      id: id,
      name: name ?? this.name,
      category: category ?? this.category,
      quantity: quantity ?? this.quantity,
      price: price ?? this.price,
      isBought: isBought ?? this.isBought,
    );
  }

  //this converts our object to map(toJson)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'quantity': quantity,
      'price': price,
      'isBought': isBought,
    };
  }

  //this basically coverts our map to object (fromJson)
  factory ShoppingItemModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return ShoppingItemModel(
      id: json['id'],
      name: json['name'],
      category: json['category'],
      quantity: json['quantity'],
      price: (json['price'] as num).toDouble(),
      isBought: json['isBought'],
    );
  }
}