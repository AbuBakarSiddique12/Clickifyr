import 'package:clickifyr/appscreens/WelcomeScreen.dart';
import 'package:clickifyr/appscreens/HomeScreen.dart';
import 'package:clickifyr/appscreens/authentication/LoginScreen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

// ✅ Global RouteObserver (for status bar handling in screens)
final RouteObserver<PageRoute> routeObserver = RouteObserver<PageRoute>();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(); // ✅ Initialize Firebase
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Clickifyr',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      navigatorObservers: [routeObserver], // ✅ status bar updates ke liye

      // ✅ FirebaseAuth + StreamBuilder
      home: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          // 🔄 Firebase still connecting
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }

          // 👨‍💻 User logged in → HomeScreen
          if (snapshot.hasData) {
            return const HomeScreen();
          }

          // 🚪 No user logged in → Show WelcomeScreen first
          return const WelcomeScreen();
        },
      ),
    );
  }
}
