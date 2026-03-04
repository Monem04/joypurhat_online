import 'package:flutter/material.dart';
import 'package:joypur_online/features/services/service_details_screen.dart';
import '../../core/widgets/app_top_bar.dart';
import '../../core/widgets/service_card.dart';
import '../../routes/app_routes.dart';
import 'data/service_data.dart';

class ServicesGridScreen extends StatelessWidget {
  const ServicesGridScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final services = ServiceData.allServices;

    return SafeArea(
      child: Column(
        children: [
          AppTopBar(
            title: "Joypurhat",
            onMenu: () => Scaffold.maybeOf(context)?.openDrawer(),
            onBell: () {},
          ),
          const SizedBox(height: 12),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GridView.builder(
                itemCount: services.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 0.92,
                ),
                itemBuilder: (context, i) {
                  final s = services[i];
                  return ServiceCard(
                    icon: s.icon,
                    title: s.titleBn,
                    onTap: () {
                      if (s.titleBn.contains("হেল্পলাইন")) {
                        Navigator.pushNamed(context, AppRoutes.emergency);
                        return;
                      }
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => ServiceDetailsScreen(service: s)),
                      );
                    },
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}