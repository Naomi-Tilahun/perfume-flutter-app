import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/purchase_model.dart';

class StorageService {
  static const String key = 'purchase_history';

  static Future<void> savePurchase(PurchaseModel purchase) async {
    final prefs = await SharedPreferences.getInstance();

    List<String> purchases = prefs.getStringList(key) ?? [];

    purchases.add(jsonEncode(purchase.toJson()));

    await prefs.setStringList(key, purchases);
  }

  static Future<List<PurchaseModel>> getPurchases() async {
    final prefs = await SharedPreferences.getInstance();

    List<String> purchases = prefs.getStringList(key) ?? [];

    return purchases.map((item) {
      return PurchaseModel.fromJson(jsonDecode(item));
    }).toList();
  }
}