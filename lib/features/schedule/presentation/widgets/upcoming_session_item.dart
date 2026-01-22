import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';

class UpcomingSessionItem extends StatelessWidget {
  final String title;
  final String date;
  final String time;
  final String instructor;
  // 1. Thêm 2 biến mới cho ngôn ngữ
  final String sourceLang;
  final String targetLang;

  const UpcomingSessionItem({
    super.key,
    required this.title,
    required this.date,
    required this.time,
    required this.instructor,
    // 2. Nhớ update Constructor
    required this.sourceLang,
    required this.targetLang,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header (Title + Buttons) - Giữ nguyên code đã fix lỗi Overflow
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 8),
              Row(
                children: [
                  OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(0, 32),
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      side: BorderSide(color: Colors.grey.shade300),
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: const Text("Details", style: TextStyle(color: Colors.black, fontSize: 12)),
                  ),
                  const SizedBox(width: 8),
                  OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(0, 32),
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      side: BorderSide(color: Colors.red.shade100),
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: const Text("Cancel", style: TextStyle(color: Colors.red, fontSize: 12)),
                  ),
                ],
              )
            ],
          ),

          const SizedBox(height: 12),

          // Date & Time - Giữ nguyên
          Row(
            children: [
              _buildInfo(Icons.calendar_today, date),
              const SizedBox(width: 24),
              _buildInfo(Icons.access_time, time),
            ],
          ),

          const SizedBox(height: 12), // Tăng khoảng cách chút cho thoáng

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Bên trái: Giảng viên
              Row(
                children: [
                  const Icon(Icons.videocam_outlined, size: 16, color: Colors.grey),
                  const SizedBox(width: 6),
                  Text(instructor, style: const TextStyle(fontSize: 13, color: Colors.black87)),
                ],
              ),


              Text(
                "$sourceLang → $targetLang",
                style: const TextStyle(fontSize: 13, color: Colors.black54, fontStyle: FontStyle.italic),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInfo(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 14, color: Colors.grey),
        const SizedBox(width: 6),
        Text(text, style: const TextStyle(fontSize: 13, color: Colors.black87)),
      ],
    );
  }
}