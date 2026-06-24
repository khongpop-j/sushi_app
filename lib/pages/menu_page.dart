import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/bill.dart';
import '../providers/cart_provider.dart'; // เพิ่มการนำเข้า CartProvider
import '../providers/bill_provider.dart'; // เพิ่มการนำเข้า BillProvider

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);
    final billProvider = Provider.of<BillProvider>(context);

    return Scaffold(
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
        title: const Text('SHINKANZEN ORDER',style: TextStyle(fontSize: 18, color: Colors.white)),
        backgroundColor: const Color.fromARGB(255, 38, 37, 37),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: cartProvider.items.length,
              itemBuilder: (context, index) {
                final item = cartProvider.items[index];
                return ListTile(
                  leading: Image.asset(item.imageUrl, width: 50),
                  title: Text(item.name),
                  subtitle: Text('${item.price} บาท'), // แสดงราคา
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min, // ลดขนาดของ Row ให้เล็กที่สุด
                    children: [
                      Text('x${item.quantity}'),
                      IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () {
                          // ลบรายการอาหารเมื่อกดไอคอน
                          cartProvider.removeItem(item);
                        },
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton(
             onPressed: () async {
                if (cartProvider.items.isNotEmpty) {
                  // แสดง Dialog เมื่อกดปุ่มชำระเงิน
                  showDialog(
                    context: context,
                    builder: (context) {
                      return AlertDialog(
                        title: const Text('ยืนยันการชำระเงิน'),
                        content: const Text('ท่านต้องการบันทึกบิลหรือไม่?'),
                        actions: [
                          TextButton(
                            onPressed: () async {
                              // นับจำนวนบิลที่มีอยู่ใน Firestore ก่อน เพื่อสร้างหมายเลขบิลใหม่
                              final billsSnapshot = await FirebaseFirestore.instance.collection('bills').get();
                              final billCount = billsSnapshot.docs.length; // จำนวนบิลทั้งหมด

                              // กำหนดหมายเลขบิลใหม่จากจำนวนบิล + 1
                              final billNumber = 'Bill-${billCount + 1}';

                              // คำนวณยอดรวมทั้งหมด
                              final totalAmount = cartProvider.totalPrice; // ใช้ฟังก์ชัน totalPrice

                              // สร้างบิลใหม่จาก CartProvider
                              final newBill = Bill(
                                billNumber: billNumber,
                                items: List.from(cartProvider.items),
                                totalAmount: totalAmount, // ส่งค่า totalAmount
                              );

                              // บันทึกบิลไปยัง BillProvider และ Firestore
                              await billProvider.addBill(newBill);

                              // เคลียร์ตะกร้าหลังจากชำระเงิน
                              cartProvider.clearCart();

                              Navigator.of(context).pop(); // ปิด Dialog
                              Navigator.of(context).pushNamed('/orderHistory'); // ไปยัง OrderHistoryPage
                            },
                            child: const Text('ตกลง'),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.of(context).pop(); // ปิด Dialog หากไม่ต้องการบันทึก
                            },
                            child: const Text('ยกเลิก'),
                          ),
                        ],
                      );
                    },
                  );
                } else {
                  // แสดงข้อความแจ้งเตือนหากไม่มีสินค้าในตะกร้า
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('กรุณาเพิ่มสินค้าในตะกร้าก่อนชำระเงิน')),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                foregroundColor: const Color.fromARGB(255, 255, 255, 255),
                backgroundColor: const Color.fromARGB(255, 171, 22, 22),
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15), // ขนาดของปุ่ม
                minimumSize: const Size(double.infinity, 50), // ทำให้ปุ่มเต็มความกว้าง
              ),

              child: const Text('ชำระเงิน'),
            ),
          ),
        ],
      ),
    );
  }
}
