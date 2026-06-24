import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/cart_item.dart';
import '../providers/cart_provider.dart';

class ScreenWagyuHamburgBeefCurryRice extends StatefulWidget {
  const ScreenWagyuHamburgBeefCurryRice({super.key});

  @override
  _ScreenWagyuHamburgBeefCurryRiceState createState() => _ScreenWagyuHamburgBeefCurryRiceState();
}

class _ScreenWagyuHamburgBeefCurryRiceState extends State<ScreenWagyuHamburgBeefCurryRice> {
  int quantity = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
  title: Row(
    mainAxisAlignment: MainAxisAlignment.center, // จัดตำแหน่งให้อยู่กลาง
    children: [
      const SizedBox(width: 10), // เว้นระยะห่างระหว่างรูปภาพกับข้อความ
      const Text('SHINKANZEN SUSHI',style: TextStyle(fontSize: 18, color: Colors.white)),
      Image.asset(
        'lib/images_NoBG/logo_noname.png', // เปลี่ยนเป็น path ของรูปคุณ
        fit: BoxFit.cover,
        height: 40, // กำหนดขนาดของรูปภาพ
      ),
    ],
  ),
  backgroundColor: const Color.fromARGB(255, 38, 37, 37),
  centerTitle: true, // ให้ Title อยู่ตรงกลาง
),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.asset('lib/images_CurryRice/4.png'),
            const SizedBox(height: 16),
            const Text('Wagyu Hamburg Beef Curry Rice', style: TextStyle(fontSize: 24)),
            const SizedBox(height: 16),
            const Text('119 บาท/ชิ้น', style: TextStyle(fontSize: 18, color: Colors.red)),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: () {
                    setState(() {
                      if (quantity > 1) quantity--;
                    });
                  },
                  icon: const Icon(Icons.remove),
                ),
                Text(quantity.toString(), style: const TextStyle(fontSize: 18)),
                IconButton(
                  onPressed: () {
                    setState(() {
                      quantity++;
                    });
                  },
                  icon: const Icon(Icons.add),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                foregroundColor: const Color.fromARGB(255, 255, 255, 255),
                backgroundColor: const Color.fromARGB(255, 171, 22, 22),
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15), // ขนาดของปุ่ม
                textStyle: const TextStyle(fontSize: 20), // ขนาดข้อความ
              ),
              onPressed: () {
                final cartProvider = Provider.of<CartProvider>(context, listen: false);
                cartProvider.addItem(
                  CartItem(
                    name: 'Wagyu Hamburg Beef Curry Rice',
                    imageUrl: 'lib/images_CurryRice/4.png',
                    price: 119,
                    quantity: quantity,
                  ),
                );
                Navigator.pop(context); // ปิดหน้าปัจจุบัน
              },
              child: const Text('Add to Cart'),
            ),
            const SizedBox(height: 25),
          ],
        ),
      ),
    );
  }
}
