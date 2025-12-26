import 'package:flutter/material.dart';

class GuidancePage extends StatelessWidget {
  const GuidancePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.grey.shade100,
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [

            _guideCard(
              title: "🔥 حريق",
              icon: Icons.local_fire_department,
              steps: [
                "إبعاد الأشخاص عن مكان الحريق",
                "قطع مصدر الغاز أو الكهرباء إن أمكن",
                "استخدام مطفأة الحريق إذا كان الحريق صغيرًا",
                "الاتصال بالحماية المدنية فورًا",
              ],
            ),

            _guideCard(
              title: "🚑 حادث مرور",
              icon: Icons.car_crash,
              steps: [
                "تأمين المكان وإبعاد المصابين عن الخطر",
                "عدم تحريك المصاب إذا كان يعاني من آلام في الرقبة",
                "إيقاف النزيف بالضغط المباشر",
                "الاتصال بالإسعاف فورًا",
              ],
            ),

            _guideCard(
              title: "⚡ صعقة كهربائية",
              icon: Icons.flash_on,
              steps: [
                "قطع التيار الكهربائي فورًا",
                "عدم لمس المصاب مباشرة",
                "استخدام جسم عازل لإبعاده",
                "طلب الإسعاف بشكل عاجل",
              ],
            ),

            _guideCard(
              title: "🌊 غرق",
              icon: Icons.water,
              steps: [
                "إخراج المصاب من الماء بحذر",
                "التأكد من التنفس",
                "البدء بالإنعاش القلبي الرئوي إذا لزم",
                "الاتصال بالإسعاف فورًا",
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _guideCard({
    required String title,
    required IconData icon,
    required List<String> steps,
  }) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: Colors.red),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.red,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ...steps.map(
                  (step) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("• "),
                    Expanded(child: Text(step)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
