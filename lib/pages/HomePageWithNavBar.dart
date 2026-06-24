import '../widgets/bottom_nav_bar.dart';
import 'package:flutter/material.dart';
import 'home_page.dart';
import 'menu_page.dart';
import 'order_history_page.dart';
import 'coupons_page.dart';
import 'profile_page.dart';

class HomePageWithNavBar extends StatefulWidget {
  @override
  _HomePageWithNavBarState createState() => _HomePageWithNavBarState();
}

class _HomePageWithNavBarState extends State<HomePageWithNavBar> {
  int _currentIndex = 0;

  // Sample food items and their details (You can fetch this data from your service or Firestore)


  // Pages corresponding to the bottom navigation items
  final List<Widget> _pages = [
    HomePage(), // Home
    MenuPage(), // Food menu
    OrderHistoryPage(), // Order history placeholder
    CouponsPage(), // Coupons placeholder
    ProfilePage(), // Profile placeholder
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex], // Show the selected page
      bottomNavigationBar: BottomNavBar(
        selectedIndex: _currentIndex,
        onItemTapped: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
      // Add a search bar
    );
  }
}
