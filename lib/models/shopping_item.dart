class ShoppingItem {
  final String id;
  final String title;
  final String category;
  final double quantity;
  final String unit;
  bool isCompleted;

  ShoppingItem({
    required this.id,
    required this.title,
    required this.category,
    required this.quantity,
    this.unit = 'قطعة',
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
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      category: json['category'] ?? 'عام',
      quantity: (json['quantity'] as num?)?.toDouble() ?? 1.0,
      unit: json['unit'] ?? 'قطعة',
      isCompleted: json['isCompleted'] == true,
    );
  }
}
