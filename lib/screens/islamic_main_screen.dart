import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vibration/vibration.dart';
import '../core/app_theme.dart';
import '../providers/app_provider.dart';
import '../widgets/tasbih_badge.dart';

class IslamicMainScreen extends StatelessWidget {
  const IslamicMainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final primaryColor = Theme.of(context).colorScheme.primary;

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppTheme.pagePadding),
          children: [
            // العنوان والشعار والبروفايل والأزرار العلوية
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: AppTheme.heroGradient,
                borderRadius: BorderRadius.circular(AppTheme.cardRadius),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 2),
                            ),
                            child: const CircleAvatar(
                              radius: 22,
                              backgroundColor: Colors.white24,
                              child: Icon(Icons.person, color: Colors.white, size: 24),
                            ),
                          ),
                          const SizedBox(width: 12),
                          const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'الإسلاميات',
                                style: TextStyle(color: AppTheme.onHero, fontSize: 22, fontWeight: FontWeight.bold),
                              ),
                              Text(
                                'إيمان يرافق يومك',
                                style: TextStyle(color: Colors.white70, fontSize: 13),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.notifications_active_rounded, color: Colors.white),
                            onPressed: () {
                              _showInfoDialog(context, 'التنبيهات', 'لا توجد تنبيهات جديدة في الوقت الحالي.');
                            },
                            tooltip: 'التنبيهات',
                          ),
                          IconButton(
                            icon: const Icon(Icons.settings_rounded, color: Colors.white),
                            onPressed: () {
                              _showInfoDialog(context, 'الإعدادات', 'إعدادات التطبيق والمظهر.');
                            },
                            tooltip: 'الإعدادات',
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.wb_sunny_rounded, color: Colors.amberAccent),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'اغتنم وقتك بذكر الله والصلاة على النبي ﷺ',
                            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 13),
                          ),
                        ),
                        TasbihBadge(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // قسم "القرآن الكريم"
            _buildSectionHeader('القرآن الكريم', 'كل ما يتعلق بالقرآن الكريم', Icons.menu_book_rounded, primaryColor),
            const SizedBox(height: 12),
            GridView.count(
              crossAxisCount: 4,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 0.85,
              children: [
                _buildGridItem(context, 'البحث', Icons.search_rounded, primaryColor, () {
                  _showInfoDialog(context, 'البحث في القرآن', 'ميزة البحث المتقدم عن الآيات والكلمات.');
                }),
                _buildGridItem(context, 'تلاوة', Icons.mic_rounded, primaryColor, () {
                  _showInfoDialog(context, 'تلاوة القرآن', 'استماع لأبرز القراء والمصحف المرتل.');
                }),
                _buildGridItem(context, 'صفحات', Icons.book_rounded, primaryColor, () {
                  _showInfoDialog(context, 'صفحات المصحف', 'تصفح صفحات المصحف العثماني الشريف.');
                }),
                _buildGridItem(context, 'آيات', Icons.list_alt_rounded, primaryColor, () {
                  _showInfoDialog(context, 'قائمة الآيات', 'حفظ الآيات والمفضلة.');
                }),
                _buildGridItem(context, 'مشاعري', Icons.favorite_rounded, primaryColor, () {
                  _showInfoDialog(context, 'آيات لمشاعري', 'آيات تتناسب مع حالتك النفسية والوجدانية.');
                }),
                _buildGridItem(context, 'ترجمة', Icons.language_rounded, primaryColor, () {
                  _showInfoDialog(context, 'ترجمة المعاني', 'ترجمة معاني القرآن الكريم للغات العالمية.');
                }),
                _buildGridItem(context, 'العلوم', Icons.auto_stories_rounded, primaryColor, () {
                  _showInfoDialog(context, 'علوم القرآن', 'أسباب النزول، الناسخ والمنسوخ، وإعجاز القرآن.');
                }),
                _buildGridItem(context, 'التفسير', Icons.menu_book_rounded, primaryColor, () {
                  _showInfoDialog(context, 'التفسير الميسر', 'التفسير المعتمد لتفهم معاني الآيات العظيمة.');
                }),
              ],
            ),
            const SizedBox(height: 24),

            // قسم "العبادات والأذكار"
            _buildSectionHeader('العبادات والأذكار', 'رفيقك في عباداتك وأذكارك اليومية', Icons.flare_rounded, primaryColor),
            const SizedBox(height: 12),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.4,
              children: [
                _buildActionCard(context, 'مسجل العبادات', 'متابعة الصلوات والورد', Icons.checklist_rounded, primaryColor, () {
                  _showWorshipDialog(context, provider);
                }),
                _buildActionCard(context, 'أدعية وأذكار', 'حصن المسلم اليومي', Icons.back_hand_rounded, primaryColor, () {
                  _showInfoDialog(context, 'أدعية وأذكار', 'أذكار الصباح والمساء والأدعية النبوية.');
                }),
                _buildActionCard(context, 'المسبحة', 'تسبيح وذكر مستمر', Icons.radio_button_checked_rounded, primaryColor, () {
                  _showTasbihDialog(context, provider, primaryColor);
                }),
                _buildActionCard(context, 'المسبحة العائمة', 'عداد تسبيح إلكتروني سريع', Icons.pie_chart_rounded, primaryColor, () async {
                  provider.incrementTasbih();
                  if (await Vibration.hasVibrator() ?? false) {
                    Vibration.vibrate(duration: 40);
                  }
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('تم التسبيح بنجاح! المجموع: ${provider.tasbihCount}')),
                  );
                }),
              ],
            ),
            const SizedBox(height: 24),

            // قسم "الأدوات الإسلامية"
            _buildSectionHeader('الأدوات الإسلامية', 'أدوات إسلامية تساعدك في حياتك اليومية', Icons.explore_rounded, primaryColor),
            const SizedBox(height: 12),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.5,
              children: [
                _buildActionCard(context, 'بوصلة القبلة', 'تحديد اتجاه الكعبة بدقة', Icons.explore_rounded, primaryColor, () {
                  _showInfoDialog(context, 'بوصلة القبلة', 'اتجاه القبلة محسوب بناءً على موقعك الجغرافي.');
                }),
                _buildActionCard(context, 'أوقات الصلاة', 'مواقيت الأذان والتقويم', Icons.access_time_filled_rounded, primaryColor, () {
                  _showInfoDialog(context, 'أوقات الصلاة', 'مواقيت الصلوات الخمس حسب التوقيت المحلي.');
                }),
              ],
            ),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, String subtitle, IconData icon, Color primaryColor) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: primaryColor.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: primaryColor, size: 22),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text(subtitle, style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
          ],
        ),
      ],
    );
  }

  Widget _buildGridItem(String title, IconData icon, Color primaryColor, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.grey.shade200),
        ),
        padding: const EdgeInsets.all(8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: primaryColor, size: 28),
            const SizedBox(height: 6),
            Text(
              title,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionCard(BuildContext context, String title, String subtitle, IconData icon, Color primaryColor, VoidCallback onTap) {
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

  void _showWorshipDialog(BuildContext context, AppProvider provider) {
    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('مسجل العبادات اليومي'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CheckboxListTile(
                title: const Text('صلاة الفجر في وقتها'),
                value: provider.dailyWorship['fajr'] ?? false,
                onChanged: (_) {
                  provider.toggleWorship('fajr');
                  setState(() {});
                },
              ),
              CheckboxListTile(
                title: const Text('قراءة ورد القرآن'),
                value: provider.dailyWorship['quran'] ?? false,
                onChanged: (_) {
                  provider.toggleWorship('quran');
                  setState(() {});
                },
              ),
              CheckboxListTile(
                title: const Text('الأذكار اليومية'),
                value: provider.dailyWorship['adhkar'] ?? false,
                onChanged: (_) {
                  provider.toggleWorship('adhkar');
                  setState(() {});
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('إغلاق'),
            ),
          ],
        ),
      ),
    );
  }

  void _showTasbihDialog(BuildContext context, AppProvider provider, Color primaryColor) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('المسبحة الإلكترونية: ${provider.currentDhikr}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '${provider.tasbihCount}',
              style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: primaryColor),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () async {
                provider.incrementTasbih();
                if (await Vibration.hasVibrator() ?? false) {
                  Vibration.vibrate(duration: 45);
                }
              },
              icon: const Icon(Icons.add),
              label: const Text('سبحان الله'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              provider.resetTasbih();
              Navigator.pop(context);
            },
            child: const Text('إعادة العداد'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إغلاق'),
          ),
        ],
      ),
    );
  }
}

