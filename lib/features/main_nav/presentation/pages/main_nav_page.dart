import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';

import '../../../dashboard/presentation/pages/dashboard_page.dart';
import '../../../schedule/presentation/pages/schedule_page.dart'; // File bạn vừa tạo
import '../../../participants/presentation/pages/participants_page.dart'; // File bạn vừa tạo
import '../../../settings/presentation/pages/settings_page.dart'; // File bạn vừa tạo

class MainNavPage extends StatefulWidget {
  const MainNavPage({super.key});

  @override
  State<MainNavPage> createState() => _MainNavPageState();
}

class _MainNavPageState extends State<MainNavPage> {
  int _selectedIndex = 0;

  // Danh sách 4 màn hình tương ứng với 4 tab
  final List<Widget> _pages = [
    const DashboardPage(),     // Tab 0
    const SchedulePage(),      // Tab 1
    const ParticipantsPage(),  // Tab 2
    const SettingsPage(),      // Tab 3
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Hiển thị màn hình theo index hiện tại
      body: _pages[_selectedIndex],

      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          type: BottomNavigationBarType.fixed, // Quan trọng để hiện cả 4 icon
          backgroundColor: Colors.white,
          selectedItemColor: AppColors.primary, // Màu tím khi chọn
          unselectedItemColor: Colors.grey,     // Màu xám khi không chọn
          showUnselectedLabels: true,
          selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
          unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w500, fontSize: 12),
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home),
              label: 'Sessions',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.calendar_today_outlined),
              activeIcon: Icon(Icons.calendar_today),
              label: 'Schedule',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.people_outline),
              activeIcon: Icon(Icons.people),
              label: 'Participants',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings_outlined),
              activeIcon: Icon(Icons.settings),
              label: 'Settings',
            ),
          ],
        ),
      ),
    );
  }
}