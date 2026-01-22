import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../widgets/stats_summary_section.dart';
import '../widgets/session_filter_bar.dart';
import '../widgets/active_session_card.dart';
import 'create_session_page.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgLight,

      // --- PHẦN HEADER (APP BAR) ---
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0, // Bỏ bóng mờ
        toolbarHeight: 80, // Tăng chiều cao một chút cho thoáng

        // Tiêu đề: Welcome back...
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
                "Learning Sessions",
                style: TextStyle(
                    color: AppColors.textDark,
                    fontWeight: FontWeight.bold,
                    fontSize: 22
                )
            ),
            SizedBox(height: 4),
            Text(
                "Welcome back, Instructor",
                style: TextStyle(color: Colors.grey, fontSize: 14)
            ),
          ],
        ),

        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const CreateSessionPage()),
                  );
                },
                icon: const Icon(Icons.add, size: 18, color: Colors.white),
                label: const Text(
                    "New Session",
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  elevation: 0,
                ),
              ),
            ),
          )
        ],
      ),

      body: const SingleChildScrollView(
        padding: EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            StatsSummarySection(),

            SizedBox(height: 32),

            SessionFilterBar(),

            SizedBox(height: 32),

            Text(
                "Live Now",
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark
                )
            ),
            SizedBox(height: 16),

            ActiveSessionCard(
              title: "French Conversation Practice",
              instructor: "John Instructor",
              sourceLang: "French",
              targetLang: "English",
              participants: 12,
              durationMinutes: 45,
            ),

          ],
        ),
      ),
    );
  }
}