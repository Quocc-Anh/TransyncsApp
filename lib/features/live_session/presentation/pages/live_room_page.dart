import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../widgets/participants_list_sheet.dart';
import '../widgets/video_stream_view.dart';
import '../widgets/session_controls.dart';
import '../widgets/transcript_view.dart';

class LiveRoomPage extends StatelessWidget {
  const LiveRoomPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1, // Có bóng mờ nhẹ dưới AppBar
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        titleSpacing: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
                "French Conversation Practice",
                style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.bold)
            ),
            const SizedBox(height: 2),
            Row(
              children: [
                Text("John Instructor", style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
                const SizedBox(width: 8),
                // Live Badge
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: AppColors.success.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.circle, size: 6, color: AppColors.success),
                      SizedBox(width: 4),
                      Text("Live", style: TextStyle(color: AppColors.success, fontSize: 10, fontWeight: FontWeight.bold)),
                    ],
                  ),
                )
              ],
            )
          ],
        ),
        actions: [
          // Nút hiển thị số người tham gia
          GestureDetector(
            onTap: () {
              // Hiện Bottom Sheet danh sách
              showModalBottomSheet(
                context: context,
                isScrollControlled: true, // Để sheet có thể cao lên
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                ),
                builder: (context) => DraggableScrollableSheet(
                  initialChildSize: 0.6, // Mở lên chiếm 60% màn hình
                  minChildSize: 0.4,
                  maxChildSize: 0.9,
                  expand: false,
                  builder: (context, scrollController) {
                    return const ParticipantsListSheet();
                  },
                ),
              );
            },
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 10),
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(8),
                color: Colors.transparent, // Thêm dòng này để dễ bấm
              ),
              child: const Row(
                children: [
                  Icon(Icons.people_outline, size: 16, color: Colors.black87),
                  SizedBox(width: 4),
                  Text("12", style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ),
          const SizedBox(width: 8),
          // Nút Share
          IconButton(
            icon: const Icon(Icons.share_outlined, color: Colors.black),
            onPressed: () {},
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: const Column(
        children: [
          // 1. Video ở trên cùng
          VideoStreamView(),

          // 2. Các nút điều khiển ngay dưới video
          SessionControls(),

          // 3. Phần Transcript chiếm hết không gian còn lại (Expanded)
          Expanded(
            child: TranscriptView(),
          ),
        ],
      ),
    );
  }
}