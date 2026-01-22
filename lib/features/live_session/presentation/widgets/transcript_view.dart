import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';

class TranscriptView extends StatelessWidget {
  const TranscriptView({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.bgLight,
      child: Column(
        children: [
          // 1. Tab Switcher (Transcript / Chat)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            color: Colors.white,
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: const Text("Live Transcript", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                ),
                const SizedBox(width: 12),
                const Text("Chat", style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold, fontSize: 13)),
              ],
            ),
          ),

          // 2. Danh sách tin nhắn
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _buildTranscriptItem(
                    "John K.",
                    "00:12",
                    "おはようございます！ それでは今日のピラティスの練習レッスンをスタートして始めます。",
                    "Good morning! We'll start today's practice Pilates lesson. First, we'll start with breathing exercises, okay?"
                ),
                _buildTranscriptItem(
                    "John K.",
                    "00:45",
                    "それでは、このポジションに移動します。今日は特に体幹を意識した練習をしていきます。",
                    "Now, let's move to this position. Today we will focus on exercises that engage the core."
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTranscriptItem(String name, String time, String original, String translated) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Tên + Thời gian
          Row(
            children: [
              Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
              const SizedBox(width: 8),
              Text("•  $time", style: const TextStyle(color: Colors.grey, fontSize: 12)),
            ],
          ),
          const SizedBox(height: 8),

          // Hộp nội dung
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Text Nhật
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(4)),
                  child: Text("Japanese", style: TextStyle(fontSize: 10, color: Colors.grey.shade600, fontWeight: FontWeight.bold)),
                ),
                const SizedBox(height: 8),
                Text(original, style: const TextStyle(fontSize: 14, height: 1.5)),

                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 12),
                  child: Divider(height: 1),
                ),

                // Text Anh
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(4)),
                  child: Text("English", style: TextStyle(fontSize: 10, color: Colors.grey.shade600, fontWeight: FontWeight.bold)),
                ),
                const SizedBox(height: 8),
                Text(translated, style: const TextStyle(fontSize: 14, height: 1.5, color: AppColors.textDark)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}