import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class EmergencyNumbersPage extends StatelessWidget {
  const EmergencyNumbersPage({super.key});

  Future<void> _callNumber(BuildContext context, String number) async {
    final Uri uri = Uri.parse("tel:$number");

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: const Text("إجراء مكالمة"),
        content: Text("هل تريد الاتصال بالرقم $number ؟"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("إلغاء"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red.shade700,
            ),
            onPressed: () async {
              Navigator.pop(context);
              if (!await launchUrl(uri, mode: LaunchMode.platformDefault)) {
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("لا يمكن فتح تطبيق الهاتف")),
                  );
                }
              }
            },
            child: const Text(
              "اتصال",
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final cardWidth = (screenWidth - 20 * 2 - 16) / 2; // padding + spacing
    final cardHeight = 220.0; // Fixed card height
    final aspectRatio = cardWidth / cardHeight;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.grey.shade50,
        body: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            // Warning banner
            Container(
              padding: const EdgeInsets.all(16),
              margin: const EdgeInsets.only(bottom: 24),
              decoration: BoxDecoration(
                color: Colors.red.shade50,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.red.shade100),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.warning_amber_rounded,
                    color: Colors.red.shade700,
                    size: 28,
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text(
                      "هذه الأرقام مخصصة للحالات الطارئة فقط.",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.red,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Emergency cards grid
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: aspectRatio,
              children: [
                _emergencyCard(
                  context,
                  title: "الحماية المدنية",
                  number: "198",
                  icon: Icons.fire_truck,
                  color: Colors.red.shade700,
                  gradientColors: [Colors.red.shade400, Colors.red.shade700],
                ),
                _emergencyCard(
                  context,
                  title: "الشرطة",
                  number: "197",
                  icon: Icons.local_police,
                  color: Colors.blue.shade800,
                  gradientColors: [Colors.blue.shade400, Colors.blue.shade800],
                ),
                _emergencyCard(
                  context,
                  title: "الحرس الوطني",
                  number: "193",
                  icon: Icons.shield,
                  color: Colors.indigo.shade800,
                  gradientColors: [Colors.indigo.shade400, Colors.indigo.shade800],
                ),
                _emergencyCard(
                  context,
                  title: "الإسعاف",
                  number: "190",
                  icon: Icons.local_hospital,
                  color: Colors.green.shade700,
                  gradientColors: [Colors.green.shade400, Colors.green.shade700],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _emergencyCard(
      BuildContext context, {
        required String title,
        required String number,
        required IconData icon,
        required Color color,
        required List<Color> gradientColors,
      }) {
    return InkWell(
      borderRadius: BorderRadius.circular(24),
      onTap: () => _callNumber(context, number),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: LinearGradient(
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
            colors: gradientColors,
          ),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.25),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Stack(
          children: [
            Positioned(
              left: -20,
              top: -20,
              child: Icon(
                icon,
                size: 90,
                color: Colors.white.withOpacity(0.08),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(icon, color: Colors.white, size: 28),
                  ),
                  Text(
                    number,
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.call, size: 14, color: color),
                        const SizedBox(width: 6),
                        Text(
                          "اتصال",
                          style: TextStyle(
                            color: color,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
