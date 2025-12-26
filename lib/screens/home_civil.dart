import 'package:flutter/material.dart';
import 'package:protection/screens/EmergencyNumbersPage.dart';
import 'package:protection/screens/GuidancePage.dart';
import 'package:protection/screens/HomeInfoPage.dart';
import 'package:protection/screens/ProfilePage.dart';
import 'package:protection/screens/ReclamationPage.dart';

class CivilHomeScreen extends StatefulWidget {
  final String token;
  const CivilHomeScreen({super.key, required this.token});

  @override
  _CivilHomeScreenState createState() => _CivilHomeScreenState();
}

class _CivilHomeScreenState extends State<CivilHomeScreen> {
  int _index = 0;

  final List<Widget> pages = [
    HomeInfoPage(),
    EmergencyNumbersPage(),
    ReclamationPage(),
    GuidancePage(),
  ];

  final List<String> titles = [
    "الحماية المدنية التونسية",
    "أرقام الطوارئ",
    "إرسال بلاغ",
    "إرشادات الإنقاذ"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: Text(
          titles[_index],
          style: const TextStyle(
            color: Colors.red,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.person, color: Colors.red),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ProfilePage(token: widget.token), // ✅ مرري token هنا
                ),
              );
            },
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            height: 1,
            color: Colors.red,
          ),
        ),
      ),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        child: pages[_index],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        selectedItemColor: Colors.red.shade700,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: "الرئيسية",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.call_outlined),
            activeIcon: Icon(Icons.call),
            label: "الطوارئ",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.report_outlined),
            activeIcon: Icon(Icons.report),
            label: "بلاغ",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.menu_book_outlined),
            activeIcon: Icon(Icons.menu_book),
            label: "إرشادات",
          ),
        ],
      ),
    );
  }
}
