import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../widgets/participant_stats_row.dart';
import '../widgets/student_card.dart';

class ParticipantsPage extends StatelessWidget {
  const ParticipantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
            "Participants",
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Thống kê
            const Text("Manage and view your students", style: TextStyle(color: Colors.grey, fontSize: 13)),
            const SizedBox(height: 16),
            const ParticipantStatsRow(),

            const SizedBox(height: 24),

            // 2. Thanh tìm kiếm
            TextField(
              decoration: InputDecoration(
                hintText: "Search participants by name...",
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                filled: true,
                fillColor: AppColors.bgLight,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
              ),
            ),

            const SizedBox(height: 24),

            // 3. Danh sách học viên (Dữ liệu giả giống Image 5)
            const StudentCard(
              name: "Sarah Johnson",
              initials: "SJ",
              email: "sarah.j@email.com",
              status: "active",
              level: "Advanced",
              language: "French",
              sessions: 24,
              hours: "18h",
              avatarColor: Colors.blue,
            ),

            const StudentCard(
              name: "Michael Chen",
              initials: "MC",
              email: "michael.c@email.com",
              status: "active",
              level: "Intermediate",
              language: "German",
              sessions: 18,
              hours: "13.5h",
              avatarColor: Colors.purple,
            ),

            const StudentCard(
              name: "Emma Rodriguez",
              initials: "ER",
              email: "emma.r@email.com",
              status: "active",
              level: "Beginner",
              language: "Spanish",
              sessions: 12,
              hours: "9h",
              avatarColor: Colors.orange,
            ),

            const StudentCard(
              name: "James Wilson",
              initials: "JW",
              email: "james.w@email.com",
              status: "inactive",
              level: "Intermediate",
              language: "French",
              sessions: 8,
              hours: "6h",
              avatarColor: Colors.teal,
            ),
          ],
        ),
      ),
    );
  }
}