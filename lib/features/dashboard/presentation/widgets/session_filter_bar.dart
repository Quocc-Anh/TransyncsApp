import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';

class SessionFilterBar extends StatelessWidget {
  const SessionFilterBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // ô ìm kiếm
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            // Viền mỏng màu xám
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: const TextField(
            decoration: InputDecoration(
              hintText: "Search sessions or instructors...",
              hintStyle: TextStyle(color: Colors.grey, fontSize: 14),
              prefixIcon: Icon(Icons.search, color: Colors.grey),
              border: InputBorder.none, // Bỏ gạch chân mặc định
              contentPadding: EdgeInsets.symmetric(vertical: 14),
            ),
          ),
        ),

        const SizedBox(height: 12),

        // nút lọc
        Row(
          children: [
            // Nút Lọc Ngôn ngữ
            Expanded(
              child: _buildFilterChip("All Languages"),
            ),

            const SizedBox(width: 12),

            // Nút Lọc Trạng thái
            Expanded(
              child: _buildFilterChip("Status"),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildFilterChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
              label,
              style: const TextStyle(fontSize: 14, color: AppColors.textDark)
          ),
          const Icon(Icons.keyboard_arrow_down, size: 20, color: Colors.grey),
        ],
      ),
    );
  }
}

