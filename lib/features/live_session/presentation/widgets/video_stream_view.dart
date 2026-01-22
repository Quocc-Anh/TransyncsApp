import 'package:flutter/material.dart';

class VideoStreamView extends StatelessWidget {
  const VideoStreamView({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 250, // Chiều cao cố định cho khung video
      color: const Color(0xFF0F172A), // Màu đen xanh đậm (giống thiết kế)
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Icon Camera và chữ Video Stream ở giữa
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.videocam_off_outlined, size: 48, color: Colors.white.withOpacity(0.5)),
              const SizedBox(height: 12),
              Text(
                  "Video Stream",
                  style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 14)
              ),
            ],
          ),

          // Tên người đang nói (Góc dưới trái)
          Positioned(
            left: 16,
            bottom: 16,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.6),
                borderRadius: BorderRadius.circular(4),
              ),
              child: const Text(
                  "John Instructor (Host)",
                  style: TextStyle(color: Colors.white, fontSize: 12)
              ),
            ),
          )
        ],
      ),
    );
  }
}