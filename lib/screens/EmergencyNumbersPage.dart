import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class EmergencyNumbersPage extends StatelessWidget {
  const EmergencyNumbersPage({super.key});

  Future<void> _callNumber(BuildContext context, String number) async {
    final Uri uri = Uri(scheme: 'tel', path: number);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("إجراء مكالمة"),
        content: Text("هل تريد الاتصال بالرقم $number ؟"),
        actions: [
          TextButton(
            child: const Text("إلغاء"),
            onPressed: () => Navigator.pop(context),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red.shade700,
            ),
            child: const Text("اتصال"),
            onPressed: () async {
              Navigator.pop(context);
              try {
                bool launched = await launchUrl(
                  uri,
                  mode: LaunchMode.externalApplication,
                );

                if (!launched) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("لا يمكن فتح تطبيق الاتصال"),
                    ),
                  );
                }
              } catch (e) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text("حدث خطأ: $e"),
                  ),
                );
              }
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              _emergencyCard(
                context,
                icon: Icons.fire_truck,
                color: Colors.red,
                title: "الحماية المدنية",
                number: "198",
              ),
              _emergencyCard(
                context,
                icon: Icons.local_police,
                color: Colors.blue,
                title: "الشرطة",
                number: "197",
              ),
              _emergencyCard(
                context,
                icon: Icons.shield,
                color: Colors.indigo,
                title: "الحرس الوطني",
                number: "193",
              ),
              _emergencyCard(
                context,
                icon: Icons.local_hospital,
                color: Colors.green,
                title: "الإسعاف",
                number: "190",
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.red.shade50,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.red.shade200),
                ),
                child: const Text(
                  "⚠️ هذه الأرقام مخصصة للحالات الطارئة فقط.\n"
                      "يرجى عدم الاتصال إلا عند الضرورة.",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.red,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _emergencyCard(
      BuildContext context, {
        required IconData icon,
        required Color color,
        required String title,
        required String number,
      }) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.1),
          child: Icon(icon, color: color, size: 28),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        subtitle: Text(
          number,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        trailing: const Icon(Icons.call, color: Colors.green),
        onTap: () => _callNumber(context, number),
      ),
    );
  }
}
