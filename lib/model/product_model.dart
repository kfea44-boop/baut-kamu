class Product {
  final int? id;
  final String name;
  final double price;
  final int stock;
  final String? unit;
  final String? image;

  const Product({
    this.id,
    required this.name,
    required this.price,
    this.stock = 0,
    this.unit,
    this.image,
  });

  Map<String, dynamic> toMap() {
    final map = <String, dynamic>{
      'name': name,
      'price': price,
      'stock': stock,
      'unit': unit,
      'image': image,
    };
    if (id != null) {
      map['id'] = id;
    }
    return map;
  }

  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      id: map['id'] as int?,
      name: map['name'] as String,
      price: (map['price'] as num).toDouble(),
      stock: (map['stock'] as num?)?.toInt() ?? 0,
      unit: map['unit'] as String?,
      image: map['image'] as String?,
    );
  }

  Product copyWith({
    int? id,
    String? name,
    double? price,
    int? stock,
    String? unit,
    String? image,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      price: price ?? this.price,
      stock: stock ?? this.stock,
      unit: unit ?? this.unit,
      image: image ?? this.image,
    );
  }
}