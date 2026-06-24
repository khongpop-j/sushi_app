import 'package:flutter/material.dart';
import '../models/cart_item.dart';

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => _items;

  void addItem(CartItem item) {
    // ค้นหารายการที่มีชื่อเดียวกัน
    int index = _items.indexWhere((existingItem) => existingItem.name == item.name);
    if (index >= 0) {
      // ถ้ามีรายการอยู่แล้ว อัปเดตจำนวน
      _items[index].quantity += item.quantity;
    } else {
      // ถ้าไม่มี ให้เพิ่มรายการใหม่
      _items.add(item);
    }
    notifyListeners(); // แจ้งให้ UI อัปเดต
  }

  void clearCart() {
    _items.clear(); // ลบทุกรายการในตะกร้า
    notifyListeners(); // แจ้งให้ UI อัปเดต
  }

  void removeItem(CartItem item) {
    _items.removeWhere((existingItem) => existingItem.name == item.name); // ลบรายการตามชื่อ
    notifyListeners(); // แจ้งให้ UI อัปเดต
  }

  double get totalPrice {
    return _items.fold(0, (total, current) => total + (current.price * current.quantity)); // คำนวณราคารวม
  }
}
