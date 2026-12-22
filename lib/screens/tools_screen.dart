import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import '../core/app_theme.dart';
import '../models/shopping_item.dart';
import '../providers/app_provider.dart';
import '../widgets/tasbih_badge.dart';

class ToolsScreen extends StatelessWidget {
  const ToolsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final primaryColor = Theme.of(context).colorScheme.primary;

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppTheme.pagePadding),
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: AppTheme.heroGradient,
                borderRadius: BorderRadius.circular(AppTheme.cardRadius),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'الأدوات اليومية',
                        style: TextStyle(color: AppTheme.onHero, fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'كل ما تحتاجه في مكان واحد لتنظيم يومك',
                        style: TextStyle(color: Colors.white70, fontSize: 14),
                      ),
                    ],
                  ),
                  const TasbihBadge(),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Shopping List Section Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'قائمة التسوق والمشتريات',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                TextButton.icon(
                  onPressed: () => _showAddShoppingDialog(context, provider),
                  icon: const Icon(Icons.add_rounded),
                  label: const Text('إضافة'),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Card(
              elevation: 0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppTheme.cardRadius)),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: provider.shoppingItems.isEmpty
                    ? const Padding(
                        padding: EdgeInsets.all(20),
                        child: Center(child: Text('قائمة التسوق فارغة.. أضف طلباً جديداً')),
                      )
                    : ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: provider.shoppingItems.length,
                        separatorBuilder: (context, index) => const Divider(height: 1),
                        itemBuilder: (context, index) {
                          final item = provider.shoppingItems[index];
                          return CheckboxListTile(
                            title: Text(
                              item.title,
                              style: TextStyle(
                                decoration: item.isCompleted ? TextDecoration.lineThrough : null,
                                color: item.isCompleted ? Colors.grey : null,
                              ),
                            ),
                            subtitle: Text('${item.quantity} ${item.unit} (${item.category})'),
                            value: item.isCompleted,
                            activeColor: primaryColor,
                            onChanged: (val) {
                              provider.toggleShoppingItem(item.id);
                            },
                            secondary: IconButton(
                              icon: const Icon(Icons.delete_outline_rounded, color: Colors.redAccent),
                              onPressed: () => provider.removeShoppingItem(item.id),
                            ),
                          );
                        },
                      ),
              ),
            ),
            const SizedBox(height: 24),

            // Utilities Grid
            const Text(
              'أدوات سريعة',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.4,
              children: [
                _buildToolCard(context, 'قارئ الباركود', 'مسح رموز QR والمنتجات', Icons.qr_code_scanner_rounded, primaryColor, () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const BarcodeScanScreen()));
                }),
                _buildToolCard(context, 'حالة الطقس', 'درجة الحرارة والأحوال', Icons.wb_sunny_rounded, primaryColor, () {
                  _showInfoDialog(context, 'الطقس اليوم', 'درجة الحرارة: 24°م - طقس مشمس ومستقر.');
                }),
                _buildToolCard(context, 'التوقيت العالمي', 'فروق التوقيت بين الدول', Icons.public_rounded, primaryColor, () {
                  _showInfoDialog(context, 'التوقيت العالمي', 'توقيت مكة المكرمة الآن متطابق مع التوقيت المحلي.');
                }),
                _buildToolCard(context, 'آلة حاسبة', 'حسابات دقيقة وسريعة', Icons.calculate_rounded, primaryColor, () {
                  _showInfoDialog(context, 'الآلة الحاسبة', 'تم تفعيل الحاسبة البسيطة في النظام.');
                }),
              ],
            ),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  Widget _buildToolCard(BuildContext context, String title, String subtitle, IconData icon, Color primaryColor, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppTheme.cardRadius),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(AppTheme.cardRadius),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: primaryColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: primaryColor, size: 24),
            ),
            const SizedBox(height: 10),
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
            const SizedBox(height: 2),
            Text(subtitle, style: TextStyle(color: Colors.grey.shade600, fontSize: 12), maxLines: 1, overflow: TextOverflow.ellipsis),
          ],
        ),
      ),
    );
  }

  void _showAddShoppingDialog(BuildContext context, AppProvider provider) {
    final titleController = TextEditingController();
    final qtyController = TextEditingController(text: '1');
    const selectedCategory = 'عام';

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('إضافة منتج للتسوق'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: 'اسم المنتج'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: qtyController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'الكمية'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () {
              if (titleController.text.isNotEmpty) {
                final qty = double.tryParse(qtyController.text) ?? 1.0;
                provider.addShoppingItem(ShoppingItem(
                  id: const Uuid().v4(),
                  title: titleController.text,
                  category: selectedCategory,
                  quantity: qty,
                ));
                Navigator.pop(context);
              }
            },
            child: const Text('إضافة'),
          ),
        ],
      ),
    );
  }

  void _showInfoDialog(BuildContext context, String title, String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('حسناً'),
          ),
        ],
      ),
    );
  }
}

class BarcodeScanScreen extends StatelessWidget {
  const BarcodeScanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ماسح الباركود')),
      body: MobileScanner(
        onDetect: (capture) {
          final List<Barcode> barcodes = capture.barcodes;
          for (final barcode in barcodes) {
            if (barcode.rawValue != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('تم العثور على رمز: ${barcode.rawValue}')),
              );
              Navigator.pop(context);
              break;
            }
          }
        },
      ),
    );
  }
}
