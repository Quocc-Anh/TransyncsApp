import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';

class StatsSummarySection extends StatelessWidget{
  const StatsSummarySection({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Live sessions
        _buildCard(
          'Live Sessions',
          '2',
          AppColors.greenLight,
          AppColors.success,
          Icons.videocam,
        ),
        const SizedBox(width: 12),

        //Scheduled
        _buildCard(
          'Scheduled',
          '4',
          AppColors.blueLight,
          Colors.blue,
          Icons.calendar_today,
        ),
        const SizedBox(width: 12),

        //Completed
        _buildCard(
          'Completed',
          '2',
          AppColors.purpleLight,
          AppColors.primary,
          Icons.check_circle,
        ),
      ],
    );
  }

  Widget _buildCard(String title, String count, Color bgColor, Color iconColor, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(fontSize: 12, color: Colors.black54),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    count,
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: iconColor),
                  ),
                  Icon(icon, size: 20, color: iconColor),
                ],
              ),
            ],
          ),
      ),
    );
  }
}