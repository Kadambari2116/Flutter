import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:sauter/autoroute/app_router.dart';

class AppSidebar extends StatelessWidget {
  final int selectedIndex;
  final void Function(int index) onTap;

  const AppSidebar({
    super.key,
    required this.selectedIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final icons = [
      Icons.home,
      Icons.apps,
      Icons.storage,
      Icons.settings,
      Icons.logout,
    ];

    final isDarkTheme = Theme.of(context).brightness == Brightness.dark;
    final sidebarColor = isDarkTheme
        ? Theme.of(context).scaffoldBackgroundColor
        : Theme.of(context).colorScheme.secondaryContainer;

    return Container(
      width: 80,
      color: sidebarColor,
      child: Column(
        children: [
          const SizedBox(height: 20),
          Image.asset('assets/images/logo.png', height: 60),
          const SizedBox(height: 60),
          ...List.generate(
            icons.length,
            (index) => IconButton(
              icon: Icon(
                icons[index],
                color: selectedIndex == index
                    ? (isDarkTheme ? Colors.red[900]! : Colors.blueGrey)
                    : Colors.grey,
              ),
              style: IconButton.styleFrom(padding: const EdgeInsets.all(16)),
              onPressed: () {
                if (index == 0) {
                  context.pushRoute(const DashboardRoute());
                } else if (index == 3) {
                  context.pushRoute(const SettingsListRoute());
                } else if (index == 4) {
                  context.pushRoute(const LoginRoute());
                } else {
                  onTap(index);
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
