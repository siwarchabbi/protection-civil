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
      backgroundColor: Colors.grey.shade50,
      extendBody: true, // Allows content to go behind FAB or bottom bar if needed
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(70),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(30),
              bottomRight: Radius.circular(30),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            centerTitle: true,
            title: Text(
              titles[_index],
              style: const TextStyle(
                color: Color(0xFFD32F2F),
                fontWeight: FontWeight.bold,
                fontSize: 22,
              ),
            ),
            actions: [
              Container(
                margin: const EdgeInsets.only(left: 16),
                decoration: BoxDecoration(
                  color: Colors.red.shade50,
                  shape: BoxShape.circle,
                ),
                child: IconButton(
                  icon: const Icon(Icons.person, color: Color(0xFFD32F2F)),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ProfilePage(token: widget.token),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 400),
        switchInCurve: Curves.easeOut,
        switchOutCurve: Curves.easeIn,
        transitionBuilder: (Widget child, Animation<double> animation) {
          return FadeTransition(opacity: animation, child: child);
        },
        child: KeyedSubtree(
          key: ValueKey<int>(_index),
          child: pages[_index],
        ),
      ),
      bottomNavigationBar: Container(
        margin: const EdgeInsets.only(left: 20, right: 20, bottom: 20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(30),
          child: BottomNavigationBar(
            currentIndex: _index,
            onTap: (i) => setState(() => _index = i),
            selectedItemColor: const Color(0xFFD32F2F),
            unselectedItemColor: Colors.grey.shade400,
            showUnselectedLabels: true,
            selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
            type: BottomNavigationBarType.fixed,
            backgroundColor: Colors.white,
            elevation: 0,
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
        ),
      ),
    );
  }
}
