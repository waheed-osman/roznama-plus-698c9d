import 'package:flutter/material.dart';
import '../core/app_theme.dart';
import '../widgets/tasbih_badge.dart';

class HealthScreen extends StatelessWidget {
  const HealthScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
                        'الصحة والعافية',
                        style: TextStyle(color: AppTheme.onHero, fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'صحتك تبدأ بخطوة واعية نحو الأفضل',
                        style: TextStyle(color: Colors.white70, fontSize: 14),
                      ),
                    ],
                  ),
                  const TasbihBadge(),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'الحاسبات الطبية والعناية',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.3,
              children: [
                _buildHealthCard(context, 'حاسبة كتلة الجسم', 'اعرف مؤشر جسمك المثالي', Icons.monitor_weight_rounded, primaryColor, () {
                  _showBmiCalculator(context);
                }),
                _buildHealthCard(context, 'السعرات الحرارية', 'دليل السعرات للأغذية', Icons.local_fire_department_rounded, primaryColor, () {
                  _showInfoDialog(context, 'السعرات الحرارية', 'متطلبات الجسم اليومية: تقريباً 2000 سعرة حرارية للرجل البالغ.');
                }),
                _buildHealthCard(context, 'منبه الأدوية', 'تذكير بمواعيد العلاج', Icons.medication_rounded, primaryColor, () {
                  _showInfoDialog(context, 'منبه الأدوية', 'قم بضبط أوقات أدويتك لضمان الالتزام.');
                }),
                _buildHealthCard(context, 'حاسبة الحمل', 'متابعة مراحل الحمل بدقة', Icons.pregnant_woman_rounded, primaryColor, () {
                  _showInfoDialog(context, 'حاسبة الحمل', 'تابعي أسابيع الحمل ونمو الجنين أسبوعاً بأسبوع.');
                }),
              ],
            ),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  Widget _buildHealthCard(BuildContext context, String title, String subtitle, IconData icon, Color primaryColor, VoidCallback onTap) {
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

  void _showBmiCalculator(BuildContext context) {
    final weightController = TextEditingController();
    final heightController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('حاسبة كتلة الجسم (BMI)'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: weightController, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'الوزن (كجم)')),
            const SizedBox(height: 12),
            TextField(controller: heightController, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'الطول (سم)')),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('إلغاء')),
          ElevatedButton(
            onPressed: () {
              final w = double.tryParse(weightController.text);
              final h = double.tryParse(heightController.text);
              if (w != null && h != null && h > 0) {
                final heightM = h / 100;
                final bmi = w / (heightM * heightM);
                Navigator.pop(context);
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('نتيجة مؤشر كتلة الجسم'),
                    content: Text('مؤشرك الحالي هو: ${bmi.toStringAsFixed(1)}\n(${bmi < 18.5 ? 'نقص في الوزن' : bmi < 25 ? 'وزن طبيعي' : bmi < 30 ? 'زيادة وزن' : 'سمنة'})'),
                    actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('حسناً'))],
                  ),
                );
              }
            },
            child: const Text('احسب'),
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
        actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('حسناً'))],
      ),
    );
  }
}
