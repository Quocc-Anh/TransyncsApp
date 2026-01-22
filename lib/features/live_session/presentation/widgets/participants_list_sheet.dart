import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';

class ParticipantsListSheet extends StatelessWidget {
  const ParticipantsListSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 24),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min, // Ôm sát nội dung
        children: [
          // 1. Header (Thanh nắm kéo + Tiêu đề)
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Participants (12)",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                IconButton(
                  icon: const Icon(Icons.close, color: Colors.grey),
                  onPressed: () => Navigator.pop(context),
                )
              ],
            ),
          ),
          const Divider(),

          // 2. Danh sách cuộn
          Flexible(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                // Host (Giảng viên)
                _buildParticipantItem("JK", "John K. (Host)", "Instructor", Colors.blue, isHost: true),

                // Học viên
                _buildParticipantItem("P1", "Participant 1", "Student", Colors.grey),
                _buildParticipantItem("P2", "Participant 2", "Student", Colors.grey),
                _buildParticipantItem("P3", "Participant 3", "Student", Colors.grey),
                _buildParticipantItem("P4", "Participant 4", "Student", Colors.grey),
                _buildParticipantItem("P5", "Participant 5", "Student", Colors.grey),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Widget con hiển thị từng dòng người dùng
  Widget _buildParticipantItem(String initials, String name, String role, Color color, {bool isHost = false}) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      leading: CircleAvatar(
        backgroundColor: color.withOpacity(0.1),
        child: Text(
          initials,
          style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 14),
        ),
      ),
      title: Text(
        name,
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
      ),
      subtitle: Text(
        role,
        style: const TextStyle(fontSize: 12, color: Colors.grey),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Nếu là Host thì hiện Icon Mic đang mở, còn lại tắt
          Icon(
              isHost ? Icons.mic : Icons.mic_off,
              size: 20,
              color: isHost ? AppColors.success : Colors.grey
          ),
          const SizedBox(width: 16),
          Icon(
              isHost ? Icons.videocam : Icons.videocam_off,
              size: 20,
              color: isHost ? AppColors.success : Colors.grey
          ),
        ],
      ),
    );
  }
}