import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class RegisterScreen extends StatefulWidget {
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _auth = AuthService();

  String name = '';
  String email = '';
  String phone = '';
  String password = '';
  String role = 'CIVIL';
  bool _loading = false;

  void _showDialog(String title, String message, {bool success = false}) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            child: Text(success ? "الذهاب لتسجيل الدخول" : "حسناً"),
            onPressed: () {
              Navigator.pop(context);
              if (success) Navigator.pushReplacementNamed(context, '/login');
            },
          ),
        ],
      ),
    );
  }

  Future<void> _register() async {
    if (name.isEmpty || email.isEmpty || phone.isEmpty || password.isEmpty) {
      _showDialog("خطأ", "الرجاء تعبئة جميع الحقول");
      return;
    }

    setState(() => _loading = true);

    final success = await _auth.register(
      name: name,
      email: email,
      password: password,
      phone: phone,
      role: role,
    );

    setState(() => _loading = false);

    if (success) {
      _showDialog("نجاح", "تم إنشاء الحساب بنجاح!", success: true);
    } else {
      _showDialog("خطأ", "فشل التسجيل. قد يكون البريد الإلكتروني موجود بالفعل.");
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Directionality(
      textDirection: TextDirection.rtl, // 🔹 Arabic layout
      child: Scaffold(
        body: SingleChildScrollView(
          child: Column(
            children: [
              // 🔹 Curved red header
              Container(
                height: size.height * 0.3,
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.red.shade800, Colors.red.shade400],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(60),
                    bottomRight: Radius.circular(60),
                  ),
                  boxShadow: const [
                    BoxShadow(color: Colors.black26, blurRadius: 8, offset: Offset(0, 4)),
                  ],
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.local_fire_department, size: 80, color: Colors.white),
                      SizedBox(height: 10),
                      Text(
                        "الحماية المدنية",
                        style: TextStyle(
                          fontSize: 28,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // 🔹 Card form
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Card(
                  elevation: 6,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      children: [
                        TextField(
                          decoration: InputDecoration(
                            prefixIcon: Icon(Icons.person, color: Colors.red.shade700),
                            labelText: "الاسم",
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                          ),
                          onChanged: (v) => name = v,
                        ),
                        const SizedBox(height: 15),
                        TextField(
                          decoration: InputDecoration(
                            prefixIcon: Icon(Icons.email, color: Colors.red.shade700),
                            labelText: "البريد الإلكتروني",
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                          ),
                          onChanged: (v) => email = v,
                        ),
                        const SizedBox(height: 15),
                        TextField(
                          decoration: InputDecoration(
                            prefixIcon: Icon(Icons.phone, color: Colors.red.shade700),
                            labelText: "رقم الهاتف",
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                          ),
                          onChanged: (v) => phone = v,
                        ),
                        const SizedBox(height: 15),
                        TextField(
                          obscureText: true,
                          decoration: InputDecoration(
                            prefixIcon: Icon(Icons.lock, color: Colors.red.shade700),
                            labelText: "كلمة المرور",
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                          ),
                          onChanged: (v) => password = v,
                        ),
                        const SizedBox(height: 15),
                        DropdownButtonFormField(
                          value: role,
                          items: const [
                            DropdownMenuItem(value: 'CIVIL', child: Text("مدني")),
                            DropdownMenuItem(value: 'BENEVOLE', child: Text("متطوع")),
                          ],
                          onChanged: (v) => role = v.toString(),
                          decoration: InputDecoration(
                            prefixIcon: Icon(Icons.group, color: Colors.red.shade700),
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                          ),
                        ),
                        const SizedBox(height: 25),
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red.shade700,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                            ),
                            onPressed: _loading ? null : _register,
                            child: _loading
                                ? const CircularProgressIndicator(color: Colors.white)
                                : const Text(
                              "تسجيل",
                              style: TextStyle(fontSize: 18, color: Colors.white),
                            ),
                          ),
                        ),
                        const SizedBox(height: 15),
                        TextButton(
                          onPressed: () => Navigator.pushReplacementNamed(context, '/login'),
                          child: Text(
                            "لديك حساب بالفعل؟ تسجيل الدخول",
                            style: TextStyle(color: Colors.red.shade700),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
