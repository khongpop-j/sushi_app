class Coupon {
  final String title;      // ชื่อคูปอง
  final String description; // คำอธิบาย
  final double discount;    // ส่วนลด
  bool isCollected;         // สถานะว่าเก็บคูปองแล้วหรือยัง

  Coupon({
    required this.title,
    required this.description,
    required this.discount,
    this.isCollected = false, // ค่าเริ่มต้นคือยังไม่เก็บ
  });
}
