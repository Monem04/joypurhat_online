import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/app_card.dart';
import 'notice_item.dart';

class NoticeDetailsScreen extends StatelessWidget {
  final NoticeItem notice;
  const NoticeDetailsScreen({super.key, required this.notice});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(title: const Text("Notice Details")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(notice.title, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
              const SizedBox(height: 8),
              Text(notice.date, style: const TextStyle(color: AppColors.muted)),
              const SizedBox(height: 14),
              Text(notice.body, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.text, height: 1.5)),
            ],
          ),
        ),
      ),
    );
  }
}