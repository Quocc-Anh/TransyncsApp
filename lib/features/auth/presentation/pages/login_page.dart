import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../widgets/role_selection_card.dart'; // Import file widget vừa tạo
import '../../../main_nav/presentation/pages/main_nav_page.dart'; // Import trang chủ

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // Biến trạng thái: Mặc định chọn Student
  String _selectedRole = 'Student';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Header Logo & Welcome
              const Text(
                "Transyncs",
                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                "Welcome to Transyncs",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                "AI-powered translation for your next learning session.",
                style: TextStyle(fontSize: 14, color: Colors.grey, height: 1.5),
              ),

              const SizedBox(height: 40),

              // 2. Khu vực chọn Role
              const Text(
                "Choose Your Role",
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.grey),
              ),
              const SizedBox(height: 16),

              // Thẻ Student
              RoleSelectionCard(
                title: "Student",
                description: "Access and join learning sessions",
                icon: Icons.school_outlined,
                isSelected: _selectedRole == 'Student',
                onTap: () {
                  setState(() {
                    _selectedRole = 'Student';
                  });
                },
              ),

              // Thẻ Instructor
              RoleSelectionCard(
                title: "Instructor",
                description: "Create and manage courses",
                icon: Icons.account_circle_outlined,
                isSelected: _selectedRole == 'Instructor',
                onTap: () {
                  setState(() {
                    _selectedRole = 'Instructor';
                  });
                },
              ),

              const SizedBox(height: 40),

              // 3. Nút Sign In (Full Width)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    // Logic: Chuyển sang màn hình chính (Main Nav)
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => const MainNavPage()),
                    );
                  },
                  icon: const Icon(Icons.g_mobiledata, size: 28, color: Colors.white),
                  label: const Text(
                    "Sign in with Google",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    elevation: 0,
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // 4. Footer Policy
              const Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    "By signing in, you agree to our Terms of Service and Privacy Policy",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}