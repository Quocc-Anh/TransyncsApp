import 'package:flutter/material.dart';

class SessionControls extends StatelessWidget {
  const SessionControls({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      color: Colors.white, // Nền trắng
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildCircleButton(Icons.mic_off, Colors.black87),
          const SizedBox(width: 20),
          _buildCircleButton(Icons.videocam_off, Colors.black87),
          const SizedBox(width: 20),
          _buildCircleButton(Icons.volume_up, Colors.black87),
          const SizedBox(width: 20),

          // Nút End Session màu đỏ
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context); // Quay lại trang trước
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFEB5757), // Màu đỏ giống thiết kế
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
            ),
            child: const Text("End Session", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
          ),
        ],
      ),
    );
  }

  Widget _buildCircleButton(IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: const Color(0xFF2C3E50), // Màu nền nút tròn đậm giống ảnh
      ),
      child: Icon(icon, color: Colors.white, size: 20),
    );
  }
}