import 'package:flutter/material.dart';

class HomeInfoPage extends StatelessWidget {
  HomeInfoPage({super.key});

  // 🔹 Images for the carousel
  final List<String> carouselImages = [
    "assets/image2.jpeg",
    "assets/image3.jpeg",
    "assets/image6.jpeg",
    "assets/image11.jpeg",
  ];


  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            /// 🔹 Horizontal scrollable carousel
            SizedBox(
              height: 180,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                reverse: true, // scroll right to left
                itemCount: carouselImages.length,
                itemBuilder: (context, index) {
                  return Container(
                    margin: const EdgeInsets.only(left: 12),
                    width: 300,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      image: DecorationImage(
                        image: AssetImage(carouselImages[index]),
                        fit: BoxFit.cover,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 4,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),

            /// 🔹 Info cards
            _infoCard(
              icon: Icons.local_fire_department,
              iconColor: Colors.red,
              title: "المهام الرئيسية",
              subtitle: "الإنقاذ، الإغاثة، وحماية الأرواح",
              children: const [
                SectionTitle("تتمثل مهام الحماية المدنية في:"),
                BulletText("إنقاذ الأشخاص والممتلكات في حالات الخطر"),
                BulletText("مكافحة الحرائق بجميع أنواعها"),
                BulletText("التدخل السريع أثناء الكوارث الطبيعية"),
                BulletText("تأمين الحوادث المرورية والصناعية"),
                BulletText("المساهمة في الوقاية من الأخطار"),
                SizedBox(height: 10),
                InfoBox(
                  text: "تعمل وحدات الحماية المدنية على مدار 24 ساعة "
                      "وطيلة أيام الأسبوع في كامل تراب الجمهورية.",
                ),
              ],
            ),

            _infoCard(
              icon: Icons.warning_amber_rounded,
              iconColor: Colors.orange,
              title: "إرشادات السلامة",
              subtitle: "الوقاية خير من العلاج",
              children: const [
                SectionTitle("لضمان سلامتكم يرجى الالتزام بما يلي:"),
                BulletText("التحلي بالهدوء وعدم الهلع أثناء الحوادث"),
                BulletText("قطع التيار الكهربائي والغاز عند نشوب حريق"),
                BulletText("عدم استعمال المصاعد أثناء الحرائق"),
                BulletText("الابتعاد عن أماكن الخطر"),
                BulletText("اتباع تعليمات أعوان الحماية المدنية"),
                BulletText("الاتصال الفوري بالرقم 198"),
              ],
            ),

            _infoCard(
              icon: Icons.info_outline,
              iconColor: Colors.blue,
              title: "من نحن",
              subtitle: "تعريف بالحماية المدنية التونسية",
              children: const [
                SectionTitle("نبذة تعريفية"),
                Text(
                  "الحماية المدنية التونسية هي مؤسسة عمومية "
                      "تابعة لوزارة الداخلية، "
                      "تُعنى بإدارة حالات الطوارئ "
                      "وضمان سلامة الأشخاص والممتلكات "
                      "والتدخل السريع في مختلف الحوادث.",
                  style: TextStyle(fontSize: 15, height: 1.6),
                ),
                SizedBox(height: 10),
                BulletText("أعوان مؤهلون وذوو كفاءة عالية"),
                BulletText("معدات حديثة ومتطورة"),
                BulletText("تدخل سريع ومنظم"),
                SizedBox(height: 12),
                InfoBox(
                  text: "📞 الرقم الوطني للحماية المدنية: 198",
                  isImportant: true,
                ),
              ],
            ),

            _infoCard(
              icon: Icons.account_tree_outlined,
              iconColor: Colors.teal,
              title: "التنظيم الإداري",
              subtitle: "الهيكلة والتنسيق",
              children: const [
                SectionTitle("تتكون الحماية المدنية من:"),
                BulletText("الإدارة العامة"),
                BulletText("الإدارات والوحدات الجهوية"),
                BulletText("مراكز النجدة المحلية"),
                BulletText("فرق متخصصة (حرائق، إنقاذ، غوص، إسعاف)"),
                SizedBox(height: 10),
                Text(
                  "تعمل جميع هذه الوحدات في إطار تنسيق "
                      "مستمر مع السلطات المحلية والأمنية.",
                ),
              ],
            ),

            _infoCard(
              icon: Icons.call,
              iconColor: Colors.green,
              title: "الاتصال والطوارئ",
              subtitle: "أرقام النجدة",
              children: const [
                BulletText("🚒 الحماية المدنية: 198"),
                BulletText("🚑 الإسعاف: 190"),
                BulletText("🚓 الشرطة: 197"),
                SizedBox(height: 10),
                InfoBox(
                  text: "هذه الأرقام مخصصة للحالات الطارئة "
                      "ومتاحة على مدار الساعة.",
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// 🔹 Reusable professional card
  Widget _infoCard({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
    required List<Widget> children,
  }) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ExpansionTile(
        leading: Icon(icon, color: iconColor, size: 28),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(subtitle),
        childrenPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        children: children,
      ),
    );
  }
}

/// 🔹 Section title
class SectionTitle extends StatelessWidget {
  final String text;
  const SectionTitle(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
      ),
    );
  }
}

/// 🔹 Bullet text
class BulletText extends StatelessWidget {
  final String text;
  const BulletText(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          const Icon(Icons.check_circle, size: 18, color: Colors.green),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 15),
            ),
          ),
        ],
      ),
    );
  }
}

/// 🔹 Info box
class InfoBox extends StatelessWidget {
  final String text;
  final bool isImportant;

  const InfoBox({
    required this.text,
    this.isImportant = false,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isImportant ? Colors.red.shade50 : Colors.grey.shade200,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isImportant ? Colors.red : Colors.grey.shade400,
        ),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontWeight: isImportant ? FontWeight.bold : FontWeight.normal,
          color: isImportant ? Colors.red.shade700 : Colors.black87,
        ),
      ),
    );
  }
}
