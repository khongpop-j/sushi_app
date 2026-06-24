import 'package:flutter/material.dart';
import '../screen/screen_AgeTofuSalad.dart';
import '../screen/screen_Edamame.dart';
import '../screen/screen_WakameSalad.dart';
import '../screen/screen_WakameInari.dart';
import '../screen/screen_WakameSushi.dart';
import '../screen/screen_InariSushi.dart';
import '../screen/screen_InariTempura.dart';
import '../screen/screen_YakiUdon.dart';
import '../screen/screen_InariRoll.dart';

class PromoPage extends StatelessWidget {
  const PromoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(width: 10),
            const Text('SHINKANZEN SUSHI',style: TextStyle(fontSize: 18, color: Colors.white)),
            Image.asset(
              'lib/images_NoBG/logo_noname.png',
              fit: BoxFit.cover,
              height: 40,
            ),
          ],
        ),
        backgroundColor: const Color.fromARGB(255, 38, 37, 37),
        centerTitle: true,
      ),
      body: Container(
        color: const Color.fromARGB(255, 171, 22, 22),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ScreenAgeTofuSalad()),
                );
              },
              child: promoCard(
                context,
                'Age Tofu Salad',
                'lib/images_NoBG/j1.png',
                Color.fromARGB(255, 231, 179, 24),
                'Limited time offer! Try now!',
              ),
            ),
            const SizedBox(height: 16),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ScreenEdamame()),
                );
              },
              child: promoCard(
                context,
                'Edamame',
                'lib/images_NoBG/j2.png',
                Color.fromARGB(255, 231, 179, 24),
                'Get 20% off on your first order!',
              ),
            ),
            const SizedBox(height: 16),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ScreenWakameSalad()),
                );
              },
              child: promoCard(
                context,
                'Wakame Salad',
                'lib/images_NoBG/j3.png',
                Color.fromARGB(255, 231, 179, 24),
                'Get 20% off on your first order!',
              ),
            ),
            const SizedBox(height: 16),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ScreenWakameInari()),
                );
              },
              child: promoCard(
                context,
                'Wakame Inari',
                'lib/images_NoBG/j4.png',
                Color.fromARGB(255, 231, 179, 24),
                'Get 20% off on your first order!',
              ),
            ),
            const SizedBox(height: 16),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ScreenWakameSushi()),
                );
              },
              child: promoCard(
                context,
                'Wakame Sushi',
                'lib/images_NoBG/j5.png',
                Color.fromARGB(255, 231, 179, 24),
                'Get 20% off on your first order!',
              ),
            ),
            const SizedBox(height: 16),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ScreenInariSushi()),
                );
              },
              child: promoCard(
                context,
                'Inari Sushi',
                'lib/images_NoBG/j6.png',
                Color.fromARGB(255, 231, 179, 24),
                'Don\'t miss out on this delicious deal!',
              ),
            ),
            const SizedBox(height: 16),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ScreenInariTempura()),
                );
              },
              child: promoCard(
                context,
                'Inari Tempura',
                'lib/images_NoBG/j7.png',
                Color.fromARGB(255, 231, 179, 24),
                'Don\'t miss out on this delicious deal!',
              ),
            ),
            const SizedBox(height: 16),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ScreenYakiUdon()),
                );
              },
              child: promoCard(
                context,
                'Yaki Udon',
                'lib/images_NoBG/j8.png',
                Color.fromARGB(255, 231, 179, 24),
                'Don\'t miss out on this delicious deal!',
              ),
            ),
            const SizedBox(height: 16),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ScreenInariRoll()),
                );
              },
              child: promoCard(
                context,
                'Inari Roll',
                'lib/images_NoBG/j9.png',
                Color.fromARGB(255, 231, 179, 24),
                'Don\'t miss out on this delicious deal!',
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget promoCard(BuildContext context, String title, String imageUrl, Color backgroundColor, String hintText) {
    return Card(
      color: backgroundColor,
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(left: 40),  // Shift the text slightly to the right
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      hintText,
                      style: const TextStyle(fontSize: 16, color: Colors.black),
                    ),
                  ],
                ),
              ),
            ),
            Image.asset(
              imageUrl,
              fit: BoxFit.cover,
              width: 160,
              height: 160,
            ),
          ],
        ),
      ),
    );
  }
}
