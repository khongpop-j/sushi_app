import 'package:firebase_auth/firebase_auth.dart';

class UserAuthentication {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<bool> signInWithEmailAndPassword(String email, String password) async {
    try {
      final UserCredential userCredential =
          await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return userCredential.user != null;
    } on FirebaseAuthException catch (e) {
      // จัดการข้อผิดพลาดตามประเภท
      switch (e.code) {
        case 'user-not-found':
          print('ไม่มีผู้ใช้ที่มีอีเมลนี้');
          break;
        case 'wrong-password':
          print('รหัสผ่านไม่ถูกต้อง');
          break;
        // เพิ่มกรณีอื่น ๆ ตามต้องการ
        default:
          print('เกิดข้อผิดพลาด: ${e.message}');
      }
      return false;
    }
  }
}
