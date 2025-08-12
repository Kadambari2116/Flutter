import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:sauter/autoroute/app_router.dart';
import '../widgets/sidebar.dart';
import '../widgets/top_bar.dart';

import 'package:auto_route/annotations.dart';

@RoutePage()
class SettingsListScreen extends StatelessWidget {
  const SettingsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final items = [
      (
        "Admin Settings",
        "Manage administrative options",
        Icons.admin_panel_settings_outlined,
      ),
      (
        "Change Theme",
        "Switch between light and dark themes",
        Icons.palette_outlined,
      ),
      ("About", "App version and details", Icons.info_outline),
      ("Authentication", "Configure login methods", Icons.security_outlined),
      ("Backup & Restore", "Save and recover data", Icons.backup_outlined),
      (
        "Company Settings",
        "Edit company-related configurations",
        Icons.business_outlined,
      ),
      ("Roles", "Manage role-based permissions", Icons.assignment_ind_outlined),
      ("Users", "Add or manage users", Icons.people_outline),
      (
        "Device Management",
        "Configure hardware integration",
        Icons.devices_outlined,
      ),
    ];

    final blueColor = const Color(0xFF002D5D);
    final activeColor = isDark ? Colors.white : blueColor;
    final descriptionColor = isDark ? Colors.white70 : Colors.black54;

    return Scaffold(
      body: Row(
        children: [
          AppSidebar(selectedIndex: 3, onTap: (_) {}),
          Expanded(
            child: Container(
              margin: EdgeInsets.only(left: 20),
              child: Column(
                children: [
                  const TopBar(text: 'Settings', subText: 'Settings List'),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: GridView.builder(
                        itemCount: items.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 4,
                              crossAxisSpacing: 20,
                              mainAxisSpacing: 20,
                              childAspectRatio: 2.5,
                            ),
                        itemBuilder: (context, index) {
                          final item = items[index];
                          return InkWell(
                            onTap: () {
                              if (item.$1 == "Change Theme") {
                                context.pushRoute(const ChangeThemeRoute());
                              }
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                color: Theme.of(
                                  context,
                                ).scaffoldBackgroundColor,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: activeColor),
                              ),
                              padding: const EdgeInsets.all(16),
                              child: Row(
                                children: [
                                  Icon(item.$3, size: 40, color: activeColor),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          item.$1,
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w500,
                                            color: Theme.of(
                                              context,
                                            ).textTheme.bodyLarge?.color,
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          item.$2,
                                          style: TextStyle(
                                            color: descriptionColor,
                                            fontSize: 13,
                                          ),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
