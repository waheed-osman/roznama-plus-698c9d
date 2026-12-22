class ShoppingItem {
  final String id;
  final String title;
  final String category;
  final double quantity;
  final String unit;
  final bool isCompleted;

  ShoppingItem({
    required this.id,
    required this.title,
    required this.category,
    this.quantity = 1.0,
    this.unit = 'وحدة',
    this.isCompleted = false,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'category': category,
      'quantity': quantity,
      'unit': unit,
      'isCompleted': isCompleted,
    };
  }

  factory ShoppingItem.fromJson(Map<String, dynamic> json) {
    return ShoppingItem(
      id: json['id'] as String,
      title: json['title'] as String,
      category: json['category'] as String,
      quantity: (json['quantity'] as num?)?.toDouble() ?? 1.0,
      unit: json['unit'] as String? ?? 'وحدة',
      isCompleted: json['isCompleted'] as bool? ?? false,
    );
  }

  ShoppingItem copyWith({
    String? id,
    String? title,
    String? category,
    double? quantity,
    String? unit,
    bool? isCompleted,
  }) {
    return ShoppingItem(
      id: id ?? this.id,
      title: title ?? this.title,
      category: category ?? this.category,
      quantity: quantity ?? this.quantity,
      unit: unit ?? this.unit,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}
