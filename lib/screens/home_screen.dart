import 'package:flutter/material.dart';
import 'calendar_screen.dart';
import 'islamic_main_screen.dart';
import 'tools_screen.dart';
import 'health_screen.dart';
import '../core/app_theme.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 1; // الافتراضي هو "الإسلاميات" بناءً على طلب الشاشة الرئيسية الجديدة

  final List<Widget> _screens = const [
    CalendarScreen(),
    IslamicMainScreen(),
    ToolsScreen(),
    HealthScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: IndexedStack(
          index: _currentIndex,
          children: _screens,
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _currentIndex,
          type: BottomNavigationBarType.fixed,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.calendar_month_rounded),
              label: 'التقويم',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.mosque_rounded),
              label: 'إسلاميات',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.handyman_rounded),
              label: 'الأدوات',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.favorite_rounded),
              label: 'الصحة',
            ),
          ],
        ),
      ),
    );
  }
}

