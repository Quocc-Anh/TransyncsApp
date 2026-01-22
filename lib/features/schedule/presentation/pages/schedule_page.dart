import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../widgets/today_session_item.dart';
import '../widgets/upcoming_session_item.dart';

class SchedulePage extends StatelessWidget {
  const SchedulePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
            "Schedule",
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Scheduled Sessions", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const Text("Manage your upcoming learning sessions", style: TextStyle(fontSize: 12, color: Colors.grey)),

            const SizedBox(height: 24),

            // Icon + Title: Today's Sessions
            const Row(
              children: [
                Icon(Icons.calendar_today, color: AppColors.primary, size: 20),
                SizedBox(width: 8),
                Text("Today's Sessions", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
              ],
            ),
            const SizedBox(height: 12),

            // Gọi Widget Today
            const TodaySessionItem(),

            const SizedBox(height: 24),

            // Icon + Title: Upcoming Sessions
            const Row(
              children: [
                Icon(Icons.event_note, color: Colors.black54, size: 20),
                SizedBox(width: 8),
                Text("Upcoming Sessions", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
              ],
            ),
            const SizedBox(height: 12),

            // Danh sách Upcoming
            const UpcomingSessionItem(
              title: "German Business Language",
              date: "Jan 16, 2026",
              time: "10:00 AM (60 min)",
              instructor: "Maria Schmidt",
              sourceLang: "German",
              targetLang: "English",
            ),
            const UpcomingSessionItem(
              title: "Spanish Grammar Basics",
              date: "Jan 17, 2026",
              time: "3:30 PM (50 min)",
              instructor: "Carlos Rodriguez",
              sourceLang: "Spanish",
              targetLang: "English",
            ),
          ],
        ),
      ),
    );
  }
}