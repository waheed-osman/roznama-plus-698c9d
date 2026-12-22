import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart' as intl;
import 'package:hijri/hijri_calendar.dart';
import '../core/app_theme.dart';
import '../providers/app_provider.dart';
import '../widgets/tasbih_badge.dart';

class CalendarScreen extends StatelessWidget {
  const CalendarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final formatter = intl.DateFormat('EEEE، d MMMM yyyy', 'ar');
    final formattedDate = formatter.format(now);
    
    HijriCalendar.setLocal('ar');
    final hijri = HijriCalendar.now();

    final provider = context.watch<AppProvider>();
    final primaryColor = Theme.of(context).colorScheme.primary;

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppTheme.pagePadding),
          children: [
            // Hero Header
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
                      const Text(
                        'الروزنامة والعبادات',
                        style: TextStyle(color: AppTheme.onHero, fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      const TasbihBadge(),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    formattedDate,
                    style: const TextStyle(color: Colors.white70, fontSize: 15),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${hijri.hDay} ${hijri.longMonthName} ${hijri.hYear} هـ',
                    style: const TextStyle(color: Colors.amberAccent, fontSize: 18, fontWeight: FontWeight.bold),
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
                        Icon(Icons.access_time_filled_rounded, color: Colors.amberAccent),
                        SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'باقي لآذان العصر تقريباً 03:45 ساعة',
                            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Prayer Times Table
            const Text(
              'مواقيت الصلاة اليوم',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Card(
              elevation: 0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppTheme.cardRadius)),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _buildPrayerRow('الفجر', '04:42 ص', true, primaryColor),
                    const Divider(),
                    _buildPrayerRow('الشروق', '06:12 ص', false, primaryColor),
                    const Divider(),
                    _buildPrayerRow('الظهر', '11:58 ص', false, primaryColor),
                    const Divider(),
                    _buildPrayerRow('العصر', '03:14 م', false, primaryColor),
                    const Divider(),
                    _buildPrayerRow('المغرب', '05:46 م', false, primaryColor),
                    const Divider(),
                    _buildPrayerRow('العشاء', '07:05 م', false, primaryColor),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Daily Worship Tracker
            const Text(
              'مسجل العبادات اليومي',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Card(
              elevation: 0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppTheme.cardRadius)),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _buildWorshipCheck(context, 'صلاة الفجر في وقتها', 'fajr', provider, primaryColor),
                    _buildWorshipCheck(context, 'صلاة الظهر في وقتها', 'dhuhr', provider, primaryColor),
                    _buildWorshipCheck(context, 'صلاة العصر في وقتها', 'asr', provider, primaryColor),
                    _buildWorshipCheck(context, 'صلاة المغرب في وقتها', 'maghrib', provider, primaryColor),
                    _buildWorshipCheck(context, 'صلاة العشاء في وقتها', 'isha', provider, primaryColor),
                    _buildWorshipCheck(context, 'قراءة ورد القرآن الكريم', 'quran', provider, primaryColor),
                    _buildWorshipCheck(context, 'الأذكار اليومية (صباح ومساء)', 'adhkar', provider, primaryColor),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  Widget _buildPrayerRow(String name, String time, bool isCurrent, Color primaryColor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isCurrent ? primaryColor : Colors.grey.shade400,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                name,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: isCurrent ? FontWeight.bold : FontWeight.normal,
                  color: isCurrent ? primaryColor : null,
                ),
              ),
            ],
          ),
          Text(
            time,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: isCurrent ? primaryColor : Colors.grey.shade700,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWorshipCheck(BuildContext context, String title, String key, AppProvider provider, Color primaryColor) {
    final isChecked = provider.dailyWorship[key] ?? false;
    return CheckboxListTile(
      title: Text(title, style: const TextStyle(fontSize: 15)),
      value: isChecked,
      activeColor: primaryColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      onChanged: (val) {
        provider.toggleWorship(key);
      },
    );
  }
}
