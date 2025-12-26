import 'package:flutter/material.dart';
import 'package:protection/screens/GuidancePage.dart';
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/home_civil.dart';
import 'screens/home_benevole.dart';
import 'screens/home_protection.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/splash',
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case '/splash':
            return MaterialPageRoute(builder: (_) => SplashScreen());
          case '/login':
            return MaterialPageRoute(builder: (_) => LoginScreen());
          case '/register':
            return MaterialPageRoute(builder: (_) => RegisterScreen());
          case '/civil':
            final token = settings.arguments as String;
            return MaterialPageRoute(builder: (_) => CivilHomeScreen(token: token));
          case '/benevole':
            return MaterialPageRoute(builder: (_) => HomeBenevole());
          case '/protection':
            return MaterialPageRoute(builder: (_) => HomeProtection());
          case '/guidance':
            return MaterialPageRoute(builder: (_) => GuidancePage());
          default:
            return null;
        }
      },
    );
  }
}
