import 'package:flutter/material.dart';

class GuidancePage extends StatelessWidget {
  const GuidancePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.grey.shade100,
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _guideCard(
                title: "🔥 حريق",
                imagePath: "assets/fire.jpg",
                steps: [
                  "إبعاد الأشخاص عن مكان الحريق",
                  "قطع مصدر الغاز أو الكهرباء إن أمكن",
                  "استخدام مطفأة الحريق إذا كان الحريق صغيرًا",
                  "الاتصال بالحماية المدنية فورًا",
                ],
              ),
              _guideCard(
                title: "🚑 حادث مرور",
                imagePath: "assets/voit.jpg",
                steps: [
                  "تأمين المكان وإبعاد المصابين عن الخطر",
                  "عدم تحريك المصاب إذا كان يعاني من آلام في الرقبة",
                  "إيقاف النزيف بالضغط المباشر",
                  "الاتصال بالإسعاف فورًا",
                ],
              ),
              _guideCard(
                title: "⚡ صعقة كهربائية",
                imagePath: "assets/elect.jpg",
                steps: [
                  "قطع التيار الكهربائي فورًا",
                  "عدم لمس المصاب مباشرة",
                  "استخدام جسم عازل لإبعاده",
                  "طلب الإسعاف بشكل عاجل",
                ],
              ),
              _guideCard(
                title: "🌊 غرق",
                imagePath: "assets/ghar9.jpg",
                steps: [
                  "إخراج المصاب من الماء بحذر",
                  "التأكد من التنفس",
                  "البدء بالإنعاش القلبي الرئوي إذا لزم",
                  "الاتصال بالإسعاف فورًا",
                ],
              ),
              const SizedBox(height: 16), // Extra space at the bottom
            ],
          ),
        ),
      ),
    );
  }

  /// Reusable card widget
  Widget _guideCard({
    required String title,
    required String imagePath,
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
            // Image
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                imagePath,
                height: 180,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 180,
                    width: double.infinity,
                    color: Colors.grey.shade200,
                    child: const Icon(
                      Icons.broken_image,
                      size: 50,
                      color: Colors.grey,
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.red,
              ),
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
