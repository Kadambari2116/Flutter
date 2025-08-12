import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:sauter/autoroute/app_router.dart';
import '../widgets/sidebar.dart';
import '../widgets/quick_access_card.dart';
import '../widgets/top_bar.dart';

import '../icons/et_icons 2.dart';
import 'package:auto_route/annotations.dart';

@RoutePage()
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selected = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          AppSidebar(
            selectedIndex: _selected,
            onTap: (index) {
              setState(() => _selected = index);

              // Navigation Logic
              if (index == 3) {
                context.pushRoute(const SettingsListRoute());
              }
            },
          ),
          Expanded(
            child: Column(
              children: [
                const TopBar(
                  text: 'Welcome to Sauter Measure one',
                  subText: 'Dashboard-Home',
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          height: 320,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Theme.of(context).cardColor,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: const [
                                    Row(
                                      children: [
                                        Text(
                                          "Welcome to ",
                                          style: TextStyle(fontSize: 18),
                                        ),
                                        Text(
                                          "Sauter Measure One",
                                          style: TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 10),
                                    Text(
                                      "The software is needed for evaluation and display, especially for the standardization of the software at SAUTER.The First step here is the basic software and the Force TVX APP. It is used to operate the test bench from a pc/tablet and to document the measurements made with it",
                                    ),
                                  ],
                                ),
                              ),
                              Image.asset('assets/images/factory.png'),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),

                        const Text(
                          "Quick Access",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 20,
                          runSpacing: 20,
                          children: [
                            QuickAccessCard(
                              title: 'Change Theme',
                              subtitle: 'Last used 13s ago',
                              icon: Icons.palette,
                              onTap: () {
                                context.pushRoute(const ChangeThemeRoute());
                              },
                            ),
                            QuickAccessCard(
                              title: 'Reports',
                              subtitle: '2 hours ago',
                              icon: Icons.insert_chart,
                              onTap: () {},
                            ),
                            QuickAccessCard(
                              title: 'Authentication',
                              subtitle: '5 mins ago',
                              icon: Icons.security,
                              onTap: () {},
                            ),
                            QuickAccessCard(
                              title: 'Company Settings',
                              subtitle: 'Yesterday',
                              icon: Icons.business,
                              onTap: () {},
                            ),
                            QuickAccessCard(
                              title: 'User',
                              subtitle: '3 days ago',
                              icon: Icons.person,
                              onTap: () {},
                            ),
                            QuickAccessCard(
                              title: 'About',
                              subtitle: 'Last opened',
                              icon: Icons.info_outline,
                              onTap: () {},
                            ),
                          ],
                        ),
                        const SizedBox(height: 30),

                        const Text(
                          "Recommended task",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Stack(
                          alignment: Alignment.center,
                          children: [
                            SizedBox(
                              height: 16,

                              child: LinearProgressIndicator(
                                value: 0.33,
                                backgroundColor: Colors.grey[300],
                                borderRadius: BorderRadius.circular(14),

                                valueColor: const AlwaysStoppedAnimation<Color>(
                                  Colors.green,
                                ),
                              ),
                            ),
                            Text(
                              "${(33.3).toStringAsFixed(1)}%",
                              style: const TextStyle(
                                fontSize: 12,
                                color: Colors.green,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),

                        const SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            _buildSlot(
                              KETIcons.addDevice,
                              "Add Sauter Device",
                              "Not yet started",
                            ),
                            _buildSlot(
                              KETIcons.deviceSuccess,
                              "Add User",
                              "Completed",
                            ),
                            _buildSlot(
                              KETIcons.companySettings,
                              "Add Company",
                              "Not yet started",
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSlot(IconData icon, String title, String status) {
    Color statusColor;

    if (status == "Completed") {
      statusColor = Colors.green;
    } else {
      statusColor = Colors.red;
    }

    return Container(
      width: 360,
      height: 160,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.black54, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: statusColor, size: 28),
          SizedBox(height: 2),
          Text(
            title,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontSize: 12,
              fontWeight: FontWeight.w400,
            ),
          ),

          const SizedBox(height: 2),
          Text(
            status,
            style: TextStyle(
              color: statusColor,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
