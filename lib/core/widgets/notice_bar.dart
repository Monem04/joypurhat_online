import 'package:flutter/material.dart';
import 'package:marquee/marquee.dart';
import '../theme/app_colors.dart';

class NoticeBar extends StatelessWidget {
  final String tagText;
  final String text;
  final VoidCallback onTap;

  const NoticeBar({
    super.key,
    required this.tagText,
    required this.text,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [BoxShadow(color: Color(0x11000000), blurRadius: 12, offset: Offset(0, 6))],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                tagText,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: SizedBox(
                height: 24, // Set a height that fits your font size
                child: Marquee(
                  text: text,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.muted),
                  blankSpace: 50.0,    // Gap before the text repeats
                  velocity: 30.0,      // Speed of scrolling
                  pauseAfterRound: const Duration(seconds: 2), // Wait before starting again
                  startPadding: 10.0,
                  accelerationDuration: const Duration(seconds: 1),
                  accelerationCurve: Curves.linear,
                ),
              ),
            ),
            const Icon(Icons.chevron_right_rounded, color: AppColors.muted),
          ],
        ),
      ),
    );
  }
}