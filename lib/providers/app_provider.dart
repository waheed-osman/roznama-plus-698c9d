import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/shopping_item.dart';

class AppProvider extends ChangeNotifier {
  int _tasbihCount = 0;
  int _tasbihTotal = 0;
  String _currentDhikr = 'سبحان الله';
  
  List<ShoppingItem> _shoppingItems = [];
  
  // Worshipping log
  Map<String, bool> _dailyWorship = {
    'fajr': false,
    'dhuhr': false,
    'asr': false,
    'maghrib': false,
    'isha': false,
    'quran': false,
    'adhkar': false,
  };

  int get tasbihCount => _tasbihCount;
  int get tasbihTotal => _tasbihTotal;
  String get currentDhikr => _currentDhikr;
  List<ShoppingItem> get shoppingItems => _shoppingItems;
  Map<String, bool> get dailyWorship => _dailyWorship;

  AppProvider() {
    _loadData();
  }

  Future<void> _loadData() async {
    final prefs = await SharedPreferences.getInstance();
    _tasbihCount = prefs.getInt('tasbih_count') ?? 0;
    _tasbihTotal = prefs.getInt('tasbih_total') ?? 0;
    _currentDhikr = prefs.getString('current_dhikr') ?? 'سبحان الله';

    final shoppingStr = prefs.getString('shopping_list');
    if (shoppingStr != null) {
      final List decoded = jsonDecode(shoppingStr);
      _shoppingItems = decoded.map((e) => ShoppingItem.fromJson(e)).toList();
    } else {
      _shoppingItems = [
        ShoppingItem(id: '1', title: 'تمر عجوة', category: 'مؤونة', quantity: 2, unit: 'كيلو'),
        ShoppingItem(id: '2', title: 'حليب طازج', category: 'مشروبات', quantity: 3, unit: 'لتر'),
        ShoppingItem(id: '3', title: 'خبز أبيض', category: 'مخبوزات', quantity: 2, unit: 'كيس'),
      ];
    }

    final worshipStr = prefs.getString('daily_worship');
    if (worshipStr != null) {
      final Map<String, dynamic> decoded = jsonDecode(worshipStr);
      _dailyWorship = decoded.map((k, v) => MapEntry(k, v == true));
    }

    notifyListeners();
  }

  Future<void> _saveData() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setInt('tasbih_count', _tasbihCount);
    prefs.setInt('tasbih_total', _tasbihTotal);
    prefs.setString('current_dhikr', _currentDhikr);
    prefs.setString('shopping_list', jsonEncode(_shoppingItems.map((e) => e.toJson()).toList()));
    prefs.setString('daily_worship', jsonEncode(_dailyWorship));
  }

  void incrementTasbih() {
    _tasbihCount++;
    _tasbihTotal++;
    _saveData();
    notifyListeners();
  }

  void resetTasbih() {
    _tasbihCount = 0;
    _saveData();
    notifyListeners();
  }

  void setDhikr(String dhikr) {
    _currentDhikr = dhikr;
    _tasbihCount = 0;
    _saveData();
    notifyListeners();
  }

  void addShoppingItem(ShoppingItem item) {
    _shoppingItems.add(item);
    _saveData();
    notifyListeners();
  }

  void toggleShoppingItem(String id) {
    final index = _shoppingItems.indexWhere((element) => element.id == id);
    if (index != -1) {
      _shoppingItems[index].isCompleted = !_shoppingItems[index].isCompleted;
      _saveData();
      notifyListeners();
    }
  }

  void removeShoppingItem(String id) {
    _shoppingItems.removeWhere((element) => element.id == id);
    _saveData();
    notifyListeners();
  }

  void toggleWorship(String key) {
    _dailyWorship[key] = !(_dailyWorship[key] ?? false);
    _saveData();
    notifyListeners();
  }
}
