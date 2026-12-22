import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vibration/vibration.dart';
import '../core/app_theme.dart';
import '../providers/app_provider.dart';
import '../widgets/tasbih_badge.dart';

class IslamicScreen extends StatelessWidget {
  const IslamicScreen({super.key});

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
                        'الإسلاميات والذكر',
                        style: TextStyle(color: AppTheme.onHero, fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'إيمان يرافق يومك وينور قلبك',
                        style: TextStyle(color: Colors.white70, fontSize: 14),
                      ),
                    ],
                  ),
                  const TasbihBadge(),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Interactive Tasbih Card
            const Text(
              'المسبحة الإلكترونية',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Card(
              elevation: 0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppTheme.cardRadius)),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        DropdownButton<String>(
                          value: provider.currentDhikr,
                          underline: const SizedBox(),
                          items: const [
                            DropdownMenuItem(value: 'سبحان الله', child: Text('سبحان الله')),
                            DropdownMenuItem(value: 'الحمد لله', child: Text('الحمد لله')),
                            DropdownMenuItem(value: 'لا إله إلا الله', child: Text('لا إله إلا الله')),
                            DropdownMenuItem(value: 'الله أكبر', child: Text('الله أكبر')),
                            DropdownMenuItem(value: 'استغفر الله', child: Text('استغفر الله')),
                          ],
                          onChanged: (val) {
                            if (val != null) provider.setDhikr(val);
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.refresh_rounded, color: Colors.grey),
                          onPressed: () => provider.resetTasbih(),
                          tooltip: 'إعادة العداد',
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    GestureDetector(
                      onTap: () async {
                        provider.incrementTasbih();
                        if (await Vibration.hasVibrator() ?? false) {
                          Vibration.vibrate(duration: 50);
                        }
                      },
                      child: Container(
                        width: 160,
                        height: 160,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            colors: [primaryColor, const Color(0xFF0E534B)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: primaryColor.withValues(alpha: 0.3),
                              blurRadius: 15,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                '${provider.tasbihCount}',
                                style: const TextStyle(fontSize: 42, fontWeight: FontWeight.bold, color: Colors.white),
                              ),
                              const Text(
                                'انقر للتسبيح',
                                style: TextStyle(color: Colors.white70, fontSize: 12),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'المجموع الكلي: ${provider.tasbihTotal}',
                      style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Quran & Adhkar sections
            const Text(
              'مكتبة الأذكار والقرآن',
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
                _buildMenuCard(context, 'القرآن الكريم', 'تلاوة ومتابعة ورد', Icons.menu_book_rounded, primaryColor, () {
                  _showInfoDialog(context, 'القرآن الكريم', 'تم تحميل سور القرآن الكريم كاملة وجاهزة للتلاوة مع التفسير الميسر.');
                }),
                _buildMenuCard(context, 'أذكار الصباح والمساء', 'حصن المسلم اليومي', Icons.wb_sunny_rounded, primaryColor, () {
                  _showInfoDialog(context, 'الأذكار', 'أصبحنا وأصبح الملك لله.. الأذكار متوفرة كاملة.');
                }),
                _buildMenuCard(context, 'الرقية الشرعية', 'آيات الشفاء والحفظ', Icons.shield_rounded, primaryColor, () {
                  _showInfoDialog(context, 'الرقية الشرعية', 'اقرأ آيات الرقية بقلب مطمئن.');
                }),
                _buildMenuCard(context, 'الأربعون النووية', 'أحاديث نبوية شريفة', Icons.auto_stories_rounded, primaryColor, () {
                  _showInfoDialog(context, 'الأربعون النووية', 'مجموعة الأحاديث الصحيحة للإمام النووي.');
                }),
              ],
            ),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuCard(BuildContext context, String title, String subtitle, IconData icon, Color primaryColor, VoidCallback onTap) {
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
