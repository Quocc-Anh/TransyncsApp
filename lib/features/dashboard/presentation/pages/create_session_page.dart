import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';

class CreateSessionPage extends StatelessWidget {
  const CreateSessionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text("Back to Sessions",
            style: TextStyle(color: Colors.black, fontSize: 14)),
        titleSpacing: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            const Text("Create New Session",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text("Set up a new learning session with live translation",
                style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 32),

            // 1. Session Title
            _buildLabel("Session Title *"),
            const SizedBox(height: 8),
            TextField(
              decoration: _inputDecoration("Enter your session title"),
            ),
            const SizedBox(height: 24),

            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildLabel("Instructor Language *"),
                      const SizedBox(height: 8),
                      _buildDropdown("Select language"),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildLabel("Translate To *"),
                      const SizedBox(height: 8),
                      _buildDropdown("Select language"),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // 3. Maximum Participants
            _buildLabel("Maximum Participants"),
            const SizedBox(height: 8),
            TextField(
              keyboardType: TextInputType.number,
              decoration: _inputDecoration("50"),
            ),
            const SizedBox(height: 24),

            _buildLabel("Duration"),
            const SizedBox(height: 8),
            _buildDropdown("Select duration"),
            const SizedBox(height: 24),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildLabel("Schedule Date & Time"),
                // Toggle "Start Now"
                Row(
                  children: [
                    const Text("Start Now", style: TextStyle(fontSize: 14)),
                    const SizedBox(width: 8),
                    Switch(
                      value: false,
                      onChanged: (val) {},
                      activeColor: AppColors.primary,
                    ),
                  ],
                )
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    readOnly: true,
                    decoration: _inputDecoration("Pick a date", icon: Icons.calendar_today),
                    onTap: () {},
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: TextField(
                    readOnly: true,
                    decoration: _inputDecoration("--:-- --", icon: Icons.access_time),
                    onTap: () {}, // Mở TimePicker sau này
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // 6. Session Notes
            _buildLabel("Session Notes / Agenda (Optional)"),
            const SizedBox(height: 8),
            TextField(
              maxLines: 4,
              decoration: _inputDecoration("Enter session overview and details..."),
            ),
          ],
        ),
      ),

      // Bottom Buttons
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: Colors.grey.shade200)),
        ),
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () => Navigator.pop(context),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  side: const BorderSide(color: Colors.grey),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                child: const Text("Cancel", style: TextStyle(color: Colors.black)),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                child: const Text("Create Session", style: TextStyle(color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper Widget: Label
  Widget _buildLabel(String text) {
    return Text(text,
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14));
  }

  // Helper Widget: Input Decoration Style
  InputDecoration _inputDecoration(String hint, {IconData? icon}) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
      prefixIcon: icon != null ? Icon(icon, size: 20, color: Colors.black54) : null,
      filled: true,
      fillColor: AppColors.bgLight,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide.none,
      ),
    );
  }

  // Helper Widget: Dropdown giả
  Widget _buildDropdown(String hint) {
    return DropdownButtonFormField<String>(
      isExpanded: true,
      decoration: _inputDecoration(hint),
      icon: const Icon(Icons.keyboard_arrow_down),
      items: const [], // Chưa có data thì để rỗng
      onChanged: (val) {},
    );
  }
}