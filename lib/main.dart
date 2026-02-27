import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_assignment/view/login_page.dart';
import 'package:flutter_assignment/view/main_navigation.dart';
import 'package:flutter_assignment/view/splashscreen_page.dart';
import 'package:flutter_assignment/view/attendance_page.dart';
import 'package:flutter_assignment/view/task_page.dart';
import 'package:flutter_assignment/view/leave_page.dart';

void main() async {
 
  WidgetsFlutterBinding.ensureInitialized();
  
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  await Firebase.initializeApp(
  options: const FirebaseOptions(
    apiKey: "AIzaSyCMCd1xEuAeykOQx9aC1BVXOSZwW2C40A8",
    appId: "1:605220666353:android:a03f5e0ea49a613198a250",
    messagingSenderId: "605220666353",
    projectId: "flutterassignment-3e388",
    storageBucket: "flutterassignment-3e388.firebasestorage.app",
  ),
);
  
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const SplashScreen(),
      routes: {
        '/login': (context) => const LoginPage(),
        '/home': (context) => MainNavigation(),
        '/attendance': (context) =>  AttendanceScreen(),
        '/tasks': (context) =>  TaskScreen(),
        '/leave': (context) =>  LeavePage(),
      },
    );
  }
}