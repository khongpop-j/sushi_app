import '../models/cart_item.dart'; 


class Bill {
  final String billNumber;
  final List<CartItem> items;
  final double totalAmount; // เพิ่มฟิลด์สำหรับยอดรวมทั้งสิ้น

  Bill({
    required this.billNumber,
    required this.items,
    required this.totalAmount, // ฟิลด์ที่จำเป็นต้องมีใน constructor
  });

  // แปลงจาก Map เป็น Bill
  factory Bill.fromMap(Map<String, dynamic> map) {
    List<CartItem> items = (map['items'] as List<dynamic>)
        .map((item) => CartItem.fromMap(item as Map<String, dynamic>))
        .toList();

    return Bill(
      billNumber: map['billNumber'],
      items: items,
      totalAmount: map['totalAmount'], // อ่านค่า totalAmount จาก Map
    );
  }

  // แปลงจาก Bill เป็น Map
  Map<String, dynamic> toMap() {
    return {
      'billNumber': billNumber,
      'items': items.map((item) => item.toMap()).toList(),
      'totalAmount': totalAmount, // เก็บค่า totalAmount ลงใน Map
    };
  }
}
