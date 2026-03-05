import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_card.dart';
import 'emergency_item.dart';

Future<void> openDialer(String number) async {
  final uri = Uri(scheme: 'tel', path: number);
  if (await canLaunchUrl(uri)) {
    await launchUrl(uri);
  }
}

class EmergencyScreen extends StatelessWidget {
  const EmergencyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const items = <EmergencyItem>[
      EmergencyItem(title: "জাতীয় জরুরি সেবা", number: "999", icon: Icons.local_police_outlined),
      EmergencyItem(title: "অ্যাম্বুলেন্স", number: "199", icon: Icons.local_car_wash_sharp),
      EmergencyItem(title: "ফায়ার সার্ভিস", number: "16163", icon: Icons.fire_truck_outlined),
      EmergencyItem(title: "নারী ও শিশু হেল্পলাইন", number: "109", icon: Icons.woman_outlined),
      EmergencyItem(title: "সরকারি কল সেন্টার", number: "333", icon: Icons.support_agent_outlined),
      EmergencyItem(title: "স্বাস্থ্য বাতায়ন", number: "16263", icon: Icons.local_hospital_outlined),
      EmergencyItem(title: "পুলিশ", number: "999", icon: Icons.local_police),
      EmergencyItem(title: "শিশু সহায়তা", number: "1098", icon: Icons.child_care),
      EmergencyItem(title: "করোনা হেল্পলাইন", number: "16263", icon: Icons.health_and_safety),
      EmergencyItem(title: "বিদ্যুৎ অভিযোগ", number: "16216", icon: Icons.electric_bolt),
      EmergencyItem(title: "দুর্নীতি দমন কমিশন", number: "106", icon: Icons.gavel),
      EmergencyItem(title: "আইনি সহায়তা", number: "16430", icon: Icons.balance),
      EmergencyItem(title: "ব্র্যাক হেল্পলাইন", number: "16445", icon: Icons.volunteer_activism),
      EmergencyItem(title: "দুর্যোগ হটলাইন", number: "1090", icon: Icons.warning),
    ];

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(title: const Text("জরুরি সেবা")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF1F2),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFFFE4E6)),
            ),
            child: const Row(
              children: [
                Icon(Icons.warning_amber_rounded, color: Colors.red),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    "জরুরি প্রয়োজন হলে নিচের নম্বরে ট্যাপ করে কল করুন।",
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          ...items.map((e) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: AppCard(
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundColor: AppColors.primary.withOpacity(0.12),
                    child: Icon(e.icon, color: AppColors.primaryDark),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(e.title, style: const TextStyle(fontWeight: FontWeight.w800)),
                        const SizedBox(height: 4),
                        Text(e.number, style: const TextStyle(color: AppColors.muted)),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 40,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      ),
                      onPressed: () => openDialer(e.number),
                      icon: const Icon(Icons.call_rounded, size: 18),
                      label: const Text("Call"),
                    ),
                  ),
                ],
              ),
            ),
          )),
        ],
      ),
    );
  }
}