import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  _ProfilePageState createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Center(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Image.asset(
              'lib/images_NoBG/logo_noname.png', // เปลี่ยนเป็น path ของรูปคุณ
              fit: BoxFit.cover,
            ),
          ),
        ),
        title: const Text('PROFILE',style: TextStyle(fontSize: 18, color: Colors.white)),
        backgroundColor: const Color.fromARGB(255, 38, 37, 37),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            // รูปภาพโปรไฟล์เป็นสี่เหลี่ยมกรอบโค้ง
            Container(
              width: 300, // ความกว้างของรูป
              height: 300, // ความสูงของรูป
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15), // มุมโค้ง
                image: DecorationImage(
                  image: AssetImage('lib/images_NoBG/teajay.png'), // ใช้ AssetImage สำหรับรูปในโปรเจกต์
                  fit: BoxFit.cover, // ปรับขนาดให้พอดีกับกรอบ
                ),
              ),
            ),
            const SizedBox(height: 20), // เว้นระยะห่าง
            // ชื่อผู้จัดทำ
            const Text(
              'ผู้จัดทำ',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'ก้องภพ สัตบุษ',
              style: TextStyle(
                fontSize: 24,
                
              ),
            ),
            const Text(
              'ณัฐภัทร เคลือบทอง',
              style: TextStyle(
                fontSize: 24,
                
              ),
            ),
            const SizedBox(height: 10), // เว้นระยะห่าง
            // รายละเอียดเพิ่มเติม
            const Text(
              'งานนี้จัดทำขึ้นเพื่อรับคะแนนจากโปรเจค',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
            const Text(
              '(ขอคะแนนเต็มเลยนะครับอดนอนเพื่องานนี้เลย)',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
