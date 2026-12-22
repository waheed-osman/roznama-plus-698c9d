import 'package:flutter_test/flutter_test.dart';
import 'package:roznama_plus/models/shopping_item.dart';

void main() {
  test('ShoppingItem model serialization test', () {
    final item = ShoppingItem(
      id: 'test-id',
      title: 'تفاح أخضر',
      category: 'فواكه',
      quantity: 5,
      unit: 'حبات',
      isCompleted: false,
    );

    final json = item.toJson();
    expect(json['id'], 'test-id');
    expect(json['title'], 'تفاح أخضر');
    expect(json['quantity'], 5.0);

    final restored = ShoppingItem.fromJson(json);
    expect(restored.id, item.id);
    expect(restored.title, item.title);
    expect(restored.isCompleted, false);
  });
}
