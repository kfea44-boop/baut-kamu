class TransactionModel {
  final int? id;
  final String createdAt;
  final double totalAmount;
  final double payAmount;
  final double changeAmount;

  const TransactionModel({
    this.id,
    required this.createdAt,
    required this.totalAmount,
    required this.payAmount,
    required this.changeAmount,
  });

  Map<String, dynamic> toMap() {
    final map = <String, dynamic>{
      'created_at': createdAt,
      'total_amount': totalAmount,
      'pay_amount': payAmount,
      'change_amount': changeAmount,
    };
    if (id != null) {
      map['id'] = id;
    }
    return map;
  }

  factory TransactionModel.fromMap(Map<String, dynamic> map) {
    return TransactionModel(
      id: map['id'] as int?,
      createdAt: map['created_at'] as String,
      totalAmount: (map['total_amount'] as num).toDouble(),
      payAmount: (map['pay_amount'] as num).toDouble(),
      changeAmount: (map['change_amount'] as num).toDouble(),
    );
  }

  TransactionModel copyWith({
    int? id,
    String? createdAt,
    double? totalAmount,
    double? payAmount,
    double? changeAmount,
  }) {
    return TransactionModel(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      totalAmount: totalAmount ?? this.totalAmount,
      payAmount: payAmount ?? this.payAmount,
      changeAmount: changeAmount ?? this.changeAmount,
    );
  }
}