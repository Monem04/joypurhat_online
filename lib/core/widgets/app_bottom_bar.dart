import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class AppBottomBar extends StatelessWidget {
  final int currentIndex;
  final void Function(int) onTap;

  const AppBottomBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      height: 72,
      color: Colors.white,
      surfaceTintColor: Colors.white,
      notchMargin: 10,
      padding: EdgeInsets.zero,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _item(Icons.home_rounded, "হোম", 0),
          _item(Icons.campaign_outlined, "নোটিশ", 1),
          const SizedBox(width: 46),
          _item(Icons.headset_mic_outlined, "যোগাযোগ", 3),
          _item(Icons.person_outline_rounded, "প্রোফাইল", 4),
        ],
      ),
    );
  }

  Widget _item(IconData icon, String label, int i) {
    final active = currentIndex == i;
    return InkWell(
      onTap: () => onTap(i),
      child: SizedBox(
        // width: 72,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: active ? AppColors.primary : const Color(0xFF94A3B8)),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: active ? AppColors.primary : const Color(0xFF94A3B8),
              ),
            ),
          ],
        ),
      ),
    );
  }
}