import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';

class ParticipantStatsRow extends StatelessWidget {
  const ParticipantStatsRow({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _buildStatCard("Total Students", "5", Icons.people_outline, Colors.blue),
          const SizedBox(width: 12),
          _buildStatCard("Active Students", "4", Icons.how_to_reg_outlined, AppColors.success),
          const SizedBox(width: 12),
          _buildStatCard("Total Hours", "70.5h", Icons.access_time, AppColors.primary),
        ],
      ),
    );
  }

  Widget _buildStatCard(String label, String value, IconData icon, Color color) {
    return Container(
      width: 150,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              Icon(icon, color: color, size: 20),
            ],
          ),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        ],
      ),
    );
  }
}