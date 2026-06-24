import 'package:flutter/material.dart';
import '../models/coupon.dart';

class CouponProvider with ChangeNotifier {
  final List<Coupon> _coupons = [
    Coupon(title: '10% Discount', description: 'รับสิทธิ์แลกซื้อเบนโตะลด 10%', discount: 10),
    Coupon(title: '10% Discount', description: 'รับสิทธิ์แลกซื้อด้งหน้าปลาไหลลด 15%', discount: 15),
    Coupon(title: 'Free Delivery', description: 'สั่งอาหารครั้งแรก ผ่านแกร็บส่งฟรีทุกราคา', discount: 0),
    Coupon(title: 'Free Delivery', description: 'ส่งฟรี!! สั่งอาหารผ่านแกร็บตั้งแต่ราคา 100 บาท', discount: 0),
    Coupon(title: 'Free Delivery', description: 'ส่งฟรี!! สั่งอาหารผ่านแกร็บตั้งแต่ราคา 300 บาท', discount: 0),
    Coupon(title: 'Free Delivery', description: 'ส่งฟรี!! สั่งอาหารผ่านแกร็บตั้งแต่ราคา 500 บาท', discount: 0),
    Coupon(title: 'Free Delivery', description: 'ส่งฟรี!! สั่งอาหารผ่านแกร็บตั้งแต่ราคา 1000 บาท', discount: 0),
    // Add more coupons here
  ];

  List<Coupon> get coupons => _coupons;

  void collectCoupon(int index) {
    _coupons[index].isCollected = true;
    notifyListeners();
  }
}
