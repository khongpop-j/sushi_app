  import 'package:flutter/material.dart';
  import '../pages/promo_page.dart';

  class HomePage extends StatefulWidget {
    const HomePage({super.key});

    @override
    State<HomePage> createState() => _HomePageState();
  }

  class _HomePageState extends State<HomePage> {
    final TextEditingController _controller = TextEditingController();
    String _searchQuery = '';

    final List<String> _foodItems = [
      'Foie Gras Sushi', // แก้ชื่อเป็น "Foie Gras Sushi" ให้ถูกต้อง
      'Korean Grilled Pock Sushi', // หากนี่คือรายการที่ซ้ำกัน ให้ตรวจสอบการใช้ใน _foodDetails
      'Salmon Ikura Sushi',
      'Grilled Unagi Sushi',
      'Fresh Scallop Sushi',
      'Grilled Scallop Sushi',
      'Hokkaido Crab Sushi',
      'Wagyu Beef Sushi',
      'Akaebi Shrimp Sushi',
      'Crab Stick Sashimi',
      'Mixed Sashimi',
      'Salmon Don',
      'Salmon Aburi Don',
      'Grilled Unagi With Rice',
      'Wagyu Beef Rice Bowl',
      'Tonkatsu Pork Curry On Rice',
      'Shabu Pork Curry Rice',
      'Fried Shrimp Curry Rice',
      'Wagyu Hamburg Curry Rice',
      'Pork Tonkatsu Bento Set',
      'Grilled Salmon Bento Set',
      'Karaage Chicken Bento Set',
      'Grilled Saba Bento Set',
      'Beef Bento Set',
    ];

    final Map<String, Map<String, String>> _foodDetails = {
      'Foie Gras Sushi': {
        // แก้ชื่อเป็น "Foie Gras Sushi" ให้ถูกต้อง
        'image': 'lib/images_Sushi/3.png',
        'price': '35 บาท'
      },
      'Korean Grilled Pock Sushi': {
        'image': 'lib/images_Sushi/2.png',
        'price': '15 บาท'
      },
      'Salmon Ikura Sushi': {
        'image': 'lib/images_Sushi/4.png',
        'price': '50 บาท'
      },
      'Grilled Unagi Sushi': {
        'image': 'lib/images_Sushi/5.png',
        'price': '59 บาท'
      },
      'Fresh Scallop Sushi': {
        'image': 'lib/images_Sushi/6.png',
        'price': '43 บาท'
      },
      'Grilled Scallop Sushi': {
        'image': 'lib/images_Sushi/7.png',
        'price': '35 บาท'
      },
      'Hokkaido Crab Sushi': {
        'image': 'lib/images_Sushi/8.png',
        'price': '39 บาท'
      },
      'Wagyu Beef Sushi': {'image': 'lib/images_Sushi/9.png', 'price': '44 บาท'},
      'Akaebi Shrimp Sushi': {
        'image': 'lib/images_Sushi/10.png',
        'price': '30 บาท'
      },
      'Crab Stick Sashimi': {
        'image': 'lib/images_Sashimi/2.png',
        'price': '60 บาท'
      },
      'Mixed Sashimi': {'image': 'lib/images_Sashimi/7.png', 'price': '199 บาท'},
      'Salmon Don': {'image': 'lib/images_Donburi/1.png', 'price': '225 บาท'},
      'Salmon Aburi Don': {
        'image': 'lib/images_Donburi/2.png',
        'price': '195 บาท'
      },
      'Grilled Unagi With Rice': {
        'image': 'lib/images_Donburi/4.png',
        'price': '289 บาท'
      },
      'Wagyu Beef Rice Bowl': {
        'image': 'lib/images_Donburi/7.png',
        'price': '190 บาท'
      },
      'Tonkatsu Pork Curry On Rice': {
        'image': 'lib/images_CurryRice/1.png',
        'price': '129 บาท'
      },
      'Shabu Pork Curry Rice': {
        'image': 'lib/images_CurryRice/2.png',
        'price': '125 บาท'
      },
      'Fried Shrimp Curry Rice': {
        'image': 'lib/images_CurryRice/3.png',
        'price': '119 บาท'
      },
      'Wagyu Hamburg Curry Rice': {
        'image': 'lib/images_CurryRice/4.png',
        'price': '119 บาท'
      },
      'Pork Tonkatsu Bento Set': {
        'image': 'lib/images_Bento/1.png',
        'price': '119 บาท'
      },
      'Grilled Salmon Bento Set': {
        'image': 'lib/images_Bento/2.png',
        'price': '179 บาท'
      },
      'Karaage Chicken Bento Set': {
        'image': 'lib/images_Bento/3.png',
        'price': '109 บาท'
      },
      'Grilled Saba Bento Set': {
        'image': 'lib/images_Bento/4.png',
        'price': '149 บาท'
      },
      'Beef Bento Set': {'image': 'lib/images_Bento/5.png', 'price': '129 บาท'},
    };

    @override
    Widget build(BuildContext context) {
      return Scaffold(
        backgroundColor: Color.fromARGB(255, 171, 22, 22),
        appBar: AppBar(
          leading: Center(
            child: Padding(
              padding: const EdgeInsets.all(
                  8.0), // เพิ่ม padding หากต้องการให้รูปไม่ชิดขอบเกินไป
              child: Image.asset(
                'lib/images_NoBG/logo_noname.png', // เปลี่ยนเป็น path ของรูปคุณ
                fit: BoxFit.cover,
              ),
            ),
          ),
          title: const Text('SHINKANZEN SUSHI',style: TextStyle(fontSize: 18, color: Colors.white)),
          backgroundColor: const Color.fromARGB(255, 38, 37, 37),
        ),
        body: SingleChildScrollView(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Container(
                padding: const EdgeInsets.all(20.0),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(
                      color: Color.fromARGB(255, 236, 231, 231), width: 2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // กรอบสำหรับข้อความโปรโมชั่นและรูปภาพ
                    Container(
                      padding: const EdgeInsets.all(16.0),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(color: Colors.red, width: 2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // ส่วนที่แสดงข้อมูลการโปรโมท
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: const [
                                    Text(
                                      'Vegetarian Festival',
                                      style: TextStyle(
                                        fontSize: 24,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.red,
                                      ),
                                    ),
                                    SizedBox(height: 10),
                                    Text(
                                      'Coming soon to our festival: Vegetarian',
                                      style: TextStyle(fontSize: 15),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 10),
                              Align(
                                alignment: Alignment.centerRight,
                                child: ElevatedButton(
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              PromoPage()), // Make sure to import PromoPage
                                    );
                                  },
                                  style: ButtonStyle(
                                    backgroundColor:
                                        MaterialStateProperty.resolveWith<Color>(
                                      (Set<MaterialState> states) {
                                        return states
                                                .contains(MaterialState.hovered)
                                            ? const Color.fromARGB(
                                                255, 255, 20, 20) // Hover color
                                            : const Color.fromARGB(255, 171, 22,
                                                22); // Default color
                                      },
                                    ),
                                    shape: MaterialStateProperty.all<
                                        RoundedRectangleBorder>(
                                      RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                    ),
                                    padding: MaterialStateProperty.all<
                                        EdgeInsetsGeometry>(
                                      const EdgeInsets.symmetric(
                                          horizontal: 20, vertical: 15),
                                    ),
                                    textStyle:
                                        MaterialStateProperty.all<TextStyle>(
                                      const TextStyle(fontSize: 20),
                                    ),
                                  ),
                                  child: const Text('VIEW MORE',style: TextStyle(fontSize: 18, color: Colors.white)),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 20),

                          // เพิ่มหลายรูปภาพในแนวนอน
                          SingleChildScrollView(
                            scrollDirection:
                                Axis.horizontal, // กำหนดให้เลื่อนได้ในแนวนอน
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  margin: const EdgeInsets.only(right: 10),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(12),
                                    child: Image.asset(
                                      'lib/images_NoBG/j1.png',
                                      width: 140,
                                      height: 140,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                Container(
                                  margin: const EdgeInsets.only(right: 10),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(12),
                                    child: Image.asset(
                                      'lib/images_NoBG/j8.png',
                                      width: 140,
                                      height: 140,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                Container(
                                  margin: const EdgeInsets.only(right: 10),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(12),
                                    child: Image.asset(
                                      'lib/images_NoBG/j9.png',
                                      width: 140,
                                      height: 140,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                Container(
                                  margin: const EdgeInsets.only(right: 10),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(12),
                                    child: Image.asset(
                                      'lib/images_NoBG/j2.png',
                                      width: 140,
                                      height: 140,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                Container(
                                  margin: const EdgeInsets.only(right: 10),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(12),
                                    child: Image.asset(
                                      'lib/images_NoBG/j3.png',
                                      width: 140,
                                      height: 140,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                Container(
                                  margin: const EdgeInsets.only(right: 10),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(12),
                                    child: Image.asset(
                                      'lib/images_NoBG/j4.png',
                                      width: 140,
                                      height: 140,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                Container(
                                  margin: const EdgeInsets.only(right: 10),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(12),
                                    child: Image.asset(
                                      'lib/images_NoBG/j5.png',
                                      width: 140,
                                      height: 140,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                Container(
                                  margin: const EdgeInsets.only(right: 10),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(12),
                                    child: Image.asset(
                                      'lib/images_NoBG/j6.png',
                                      width: 140,
                                      height: 140,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                Container(
                                  margin: const EdgeInsets.only(right: 10),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(12),
                                    child: Image.asset(
                                      'lib/images_NoBG/j7.png',
                                      width: 140,
                                      height: 140,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // โค้ดอื่น ๆ
                    TextField(
                      controller: _controller,
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                        labelText: 'Search Food',
                      ),
                      onChanged: (value) {
                        setState(() {
                          _searchQuery = value;
                        });
                      },
                    ),
                    const SizedBox(height: 20),

                    // แสดงรายการอาหารที่ขึ้นต้นด้วยอักษรที่พิมพ์
                    Wrap(
                      spacing: 20.0,
                      runSpacing: 20.0,
                      children: _foodItems
                          .where((item) => item
                              .toLowerCase()
                              .startsWith(_searchQuery.toLowerCase()))
                          .map((filteredItem) {
                        String imagePath =
                            _foodDetails[filteredItem]?['image'] ?? '';
                        String price = _foodDetails[filteredItem]?['price'] ?? '';

                        return GestureDetector(
                          onTap: () {
                            if (filteredItem == 'Foie Gras Sushi') {
                              // ตรวจสอบว่าเป็น "Foie Gras Sushi"
                              Navigator.pushNamed(
                                  context, '/screen_FoieGrasSushi');
                            }
                            if (filteredItem == 'Korean Grilled Pock Sushi') {
                              Navigator.pushNamed(
                                  context, '/screen_KoreanGrilledPockSushi');
                            }
                            if (filteredItem == 'Salmon Ikura Sushi') {
                              Navigator.pushNamed(
                                  context, '/screen_SalmonIkuraSushi');
                            }
                            if (filteredItem == 'Grilled Unagi Sushi') {
                              Navigator.pushNamed(
                                  context, '/screen_GrilledUnagiSushi');
                            }
                            if (filteredItem == 'Fresh Scallop Sushi') {
                              Navigator.pushNamed(
                                  context, '/screen_FreshScallopSushi');
                            }
                            if (filteredItem == 'Grilled Scallop Sushi') {
                              Navigator.pushNamed(
                                  context, '/screen_GrilledScallopSushi');
                            }
                            if (filteredItem == 'Hokkaido Crab Sushi') {
                              Navigator.pushNamed(
                                  context, '/screen_HokkaidoCrabSushi');
                            }
                            if (filteredItem == 'Wagyu Beef Sushi') {
                              Navigator.pushNamed(
                                  context, '/screen_WagyuBeefSushi');
                            }
                            if (filteredItem == 'Akaebi Shrimp Sushi') {
                              Navigator.pushNamed(
                                  context, '/screen_AkaebiShrimpSushi');
                            }
                            if (filteredItem == 'Crab Stick Sashimi') {
                              Navigator.pushNamed(
                                  context, '/screen_CrabStickSashimi');
                            }
                            if (filteredItem == 'Mixed Sashimi') {
                              Navigator.pushNamed(
                                  context, '/screen_MixedSashimi');
                            }
                            if (filteredItem == 'Salmon Don') {
                              Navigator.pushNamed(context, '/screen_SalmonDon');
                            }
                            if (filteredItem == 'Salmon Aburi Don') {
                              Navigator.pushNamed(
                                  context, '/screen_SalmonAburiDon');
                            }
                            if (filteredItem == 'Grilled Unagi With Rice') {
                              Navigator.pushNamed(
                                  context, '/screen_GrilledUnagiWithRice');
                            }
                            if (filteredItem == 'Wagyu Beef Rice Bowl') {
                              Navigator.pushNamed(
                                  context, '/screen_WagyuBeefRiceBowl');
                            }
                            if (filteredItem == 'Tonkatsu Pork Curry On Rice') {
                              Navigator.pushNamed(
                                  context, '/screen_TonkatsuPorkCurryOnRice');
                            }
                            if (filteredItem == 'Shabu Pork Curry Rice') {
                              Navigator.pushNamed(
                                  context, '/screen_ShabuPorkCurryRice');
                            }
                            if (filteredItem == 'Fried Shrimp Curry Rice') {
                              Navigator.pushNamed(
                                  context, '/screen_FriedShrimpCurryRice');
                            }
                            if (filteredItem == 'Wagyu Hamburg Curry Rice') {
                              Navigator.pushNamed(
                                  context, '/screen_WagyuHamburgBeefCurryRice');
                            }
                            if (filteredItem == 'Tonkatsu Bento Set') {
                              Navigator.pushNamed(
                                  context, '/screen_TonkatsuBentoSet');
                            }
                            if (filteredItem == 'Pork Tonkatsu Bento Set') {
                              Navigator.pushNamed(
                                  context, '/screen_PorkTonkatsuBentoSet');
                            }
                            if (filteredItem == 'Grilled Salmon Bento Set') {
                              Navigator.pushNamed(
                                  context, '/screen_GrilledSalmonBentoSet');
                            }
                            if (filteredItem == 'Karaage Chicken Bento Set') {
                              Navigator.pushNamed(
                                  context, '/screen_KaraageChickenBentoSet');
                            }
                            if (filteredItem == 'Grilled Saba Bento Set') {
                              Navigator.pushNamed(
                                  context, '/screen_GrilledSabaBentoSet');
                            }
                            if (filteredItem == 'Beef Bento Set') {
                              Navigator.pushNamed(
                                  context, '/screen_BeefBentoSet');
                            }
                          },
                          child: Container(
                            width: 150,
                            height: 220,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(color: Colors.red, width: 2),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            padding: const EdgeInsets.all(10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  filteredItem,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(fontSize: 16),
                                ),
                                const SizedBox(height: 10),
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: Image.asset(
                                    imagePath,
                                    width: 100,
                                    height: 100,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  price,
                                  style: const TextStyle(
                                      fontSize: 16, color: Colors.red),
                                ),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    }
  }
