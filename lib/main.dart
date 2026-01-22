import 'package:flutter/material.dart';
import 'package:transync_app/features/auth/presentation/pages/login_page.dart';
// import 'package:transync_app/features/main_nav/presentation/pages/main_nav_page.dart';
// import 'features/dashboard/presentation/pages/dashboard_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Tắt chữ Debug ở góc
      title: 'Transyncs',
      // Gọi DashboardPage làm màn hình chính
      home: const LoginPage(),
    );
  }
}