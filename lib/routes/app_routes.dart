import 'package:flutter/material.dart';

import '../core/widgets/app_bottom_bar.dart';
import '../features/auth/home_screen.dart';
import '../features/auth/splash_screen.dart';
import '../features/auth/login_screen.dart';
import '../features/emergency/models/emergency_screen.dart';
import '../features/services/services_grid_screen.dart';
import '../features/notices/notice_list_screen.dart';

class AppRoutes {
  static const splash = '/';
  static const login = '/login';
  static const home = '/home';
  static const services = '/services';
  static const notices = '/notices';
  static const emergency = '/emergency';

  static final Map<String, WidgetBuilder> routes = {
    splash: (_) => const SplashScreen(),
    login: (_) => const LoginScreen(),
    home: (_) => const AppRoot(),
    services: (_) => const ServicesGridScreen(),
    notices: (_) => const NoticeListScreen(),
    emergency: (_) => const EmergencyScreen(),
  };
}

/// Root with bottom navigation
class AppRoot extends StatefulWidget {
  const AppRoot({super.key});

  @override
  State<AppRoot> createState() => _AppRootState();
}

class _AppRootState extends State<AppRoot> {
  int index = 0;

  final pages = const [
    HomeScreen(),
    NoticeListScreen(),
    ServicesGridScreen(),
    _ContactPlaceholder(),
    _ProfilePlaceholder(),
  ];

  void onTap(int i) => setState(() => index = i);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[index],
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        onPressed: () => onTap(2),
        shape: const CircleBorder(),
        child: const Icon(Icons.grid_view_rounded),
      ),
      bottomNavigationBar: AppBottomBar(
        currentIndex: index,
        onTap: onTap,
      ),
    );
  }
}

class _ContactPlaceholder extends StatelessWidget {
  const _ContactPlaceholder();

  @override
  Widget build(BuildContext context) {
    return const SafeArea(
      child: Center(child: Text("Contact screen coming soon")),
    );
  }
}

class _ProfilePlaceholder extends StatelessWidget {
  const _ProfilePlaceholder();

  @override
  Widget build(BuildContext context) {
    return const SafeArea(
      child: Center(child: Text("Profile screen coming soon")),
    );
  }
}