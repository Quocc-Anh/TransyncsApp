import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';

class StudentCard extends StatelessWidget {
  final String name;
  final String email;
  final String initials;
  final String status; // 'active' or 'inactive'
  final String level; // 'Advanced', 'Intermediate', 'Beginner'
  final String language;
  final int sessions;
  final String hours;
  final Color avatarColor;

  const StudentCard({
    super.key,
    required this.name,
    required this.email,
    required this.initials,
    required this.status,
    required this.level,
    required this.language,
    required this.sessions,
    required this.hours,
    required this.avatarColor,
  });

  @override
  Widget build(BuildContext context) {
    bool isActive = status == 'active';

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          // 1. Header: Avatar + Tên + Status
          Row(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: avatarColor.withOpacity(0.2),
                child: Text(initials, style: TextStyle(color: avatarColor, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            name,
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 8),
                        // Badge Status
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: isActive ? AppColors.success.withOpacity(0.1) : Colors.grey.shade200,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                              status,
                              style: TextStyle(
                                  fontSize: 10,
                                  color: isActive ? AppColors.success : Colors.grey,
                                  fontWeight: FontWeight.bold
                              )
                          ),
                        )
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(email, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                  ],
                ),
              ),
              // Menu Icon (3 chấm)
              const Icon(Icons.more_vert, color: Colors.grey),
            ],
          ),

          const Divider(height: 24, thickness: 0.5),

          // 2. Thông tin chi tiết (Dùng Wrap để tự xuống dòng nếu màn hình nhỏ)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildInfoItem("Level", level, isBadge: true),
              _buildInfoItem("Language", language),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildInfoItem("Sessions", "$sessions"),
              _buildInfoItem("Hours", hours),
            ],
          ),

          const SizedBox(height: 16),

          // 3. Nút Message
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.chat_bubble_outline, size: 16),
              label: const Text("Message"),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.black87,
                side: BorderSide(color: Colors.grey.shade300),
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildInfoItem(String label, String value, {bool isBadge = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 11, color: Colors.grey)),
        const SizedBox(height: 4),
        isBadge
            ? Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Text(value, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
        )
            : Text(value, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textDark)),
      ],
    );
  }
}