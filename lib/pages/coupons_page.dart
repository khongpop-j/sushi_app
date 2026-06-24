import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/coupon_provider.dart'; // ต้องนำเข้าคูปองโปรไวเดอร์

class CouponsPage extends StatelessWidget {
  const CouponsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final couponProvider = Provider.of<CouponProvider>(context);

    return Scaffold(
      backgroundColor: Color.fromARGB(255, 171, 22, 22),
      appBar: AppBar(
        leading: Center(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Image.asset(
              'lib/images_NoBG/logo_noname.png', // เปลี่ยนเป็น path ของรูปภาพของคุณ
              fit: BoxFit.cover,
            ),
          ),
        ),
        title: const Text('SHINKANZEN COUPONS',style: TextStyle(fontSize: 18, color: Colors.white)),
        backgroundColor: const Color.fromARGB(255, 38, 37, 37),
      ),
      body: ListView.builder(
        
        itemCount: couponProvider.coupons.length,
        itemBuilder: (context, index) {
          final coupon = couponProvider.coupons[index];

          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(coupon.title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text(coupon.description),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Discount: ${coupon.discount}%', style: const TextStyle(color: Colors.green)),
                      ElevatedButton(
                        onPressed: coupon.isCollected
                            ? null
                            : () {
                                couponProvider.collectCoupon(index);
                              },
                        child: Text(coupon.isCollected ? 'Collected' : 'Collect'), 
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}