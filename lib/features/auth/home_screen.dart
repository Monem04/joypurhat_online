import 'package:flutter/material.dart';
import '../../core/widgets/app_top_bar.dart';
import '../../core/widgets/notice_bar.dart';
import '../../core/widgets/service_card.dart';
import '../../core/theme/app_colors.dart';
import '../../routes/app_routes.dart';
import '../services/data/service_data.dart';
import '../services/models/service_item.dart';
import '../services/service_details_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final topServices = ServiceData.homeServices;
    final double screenHeight = MediaQuery.sizeOf(context).height;
    final double screenWidth = MediaQuery.sizeOf(context).width;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 16),
        child: Column(
          children: [
            AppTopBar(
              title: "জয়পুরহাট",
              onMenu: () => Scaffold.maybeOf(context)?.openDrawer(),
              onBell: () {},
            ),
            const SizedBox(height: 8),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: _Banner(
                titleBn: "হাতের মুঠোয়\nএখন পুরো Joypurhat!",
                subtitleBn: "Joypurhat - ডিজিটাল সেবা এখন আপনার মোবাইলে",
                screenHeight: screenHeight,
                screenWidth: screenWidth,
              ),
            ),

            const SizedBox(height: 8),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: NoticeBar(
                tagText: "ঘোষণা",
                text: "Joypurhat অ্যাপ ব্যবহার করে সহজে সব জেলা সেবা গ্রহণ করুন",
                onTap: () => Navigator.pushNamed(context, AppRoutes.notices),
              ),
            ),

            const SizedBox(height: 8),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: topServices.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 0.70,
                ),
                itemBuilder: (context, i) {
                  final s = topServices[i];
                  return ServiceCard(
                    icon: s.icon,
                    title: s.titleBn,
                    onTap: () => _openService(context, s),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _openService(BuildContext context, ServiceItem s) {
    if (s.titleBn.contains("জরুরি")) {
      Navigator.pushNamed(context, AppRoutes.emergency);
      return;
    }
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => ServiceDetailsScreen(service: s)),
    );
  }
}

class _Banner extends StatelessWidget {
  final String titleBn;
  final String subtitleBn;
  final double screenHeight;
  final double screenWidth;


  const _Banner({
    required this.titleBn,
    required this.subtitleBn,
    required this.screenHeight,
    required this.screenWidth,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: screenHeight * 0.28,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          colors: [Color(0xFFCFFAFE), Color(0xFFA5F3FC)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  titleBn,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: AppColors.text,
                    height: 1.15,
                  ),
                ),
                const SizedBox(height: 10),
                Text(subtitleBn, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.muted)),
                const Spacer(),
                SizedBox(
                  height: 40,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
                    ),
                    onPressed: () {},
                    child: const Text("আরো বিস্তারিত"),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Container(
            width: 110,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.55),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: Colors.white.withOpacity(0.6)),
            ),
            child: const Center(
              child: Icon(Icons.phone_iphone_rounded, size: 56, color: AppColors.primaryDark),
            ),
          ),
        ],
      ),
    );
  }
}