import 'package:material_ui/material_ui.dart';
import 'package:rm_field_portal/widgets/kpi_card.dart';
import 'package:rm_field_portal/widgets/quick_action_tile.dart';
import 'package:rm_field_portal/widgets/followup_card.dart';
import '../pages/customer_list_screen.dart';
// Change this path/class name to match your customer list page

import "../color/appcolor.dart";

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header + overlapping KPI strip
            _buildHeaderWithKpis(theme),
            const SizedBox(height: 24),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Quick actions
                  Text('Quick Actions', style: theme.textTheme.titleMedium),
                  const SizedBox(height: 12),
                  const Row(
                    children: [
                      Expanded(
                        child: QuickActionTile(
                          icon: Icons.person_add_alt_1_outlined,
                          label: 'New Lead',
                        ),
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: QuickActionTile(
                          icon: Icons.edit_note_outlined,
                          label: 'Visit Log',
                        ),
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: QuickActionTile(
                          icon: Icons.calculate_outlined,
                          label: 'EMI Calc',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Follow-ups header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Today's Follow-ups",
                          style: theme.textTheme.titleMedium),
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const CustomerListScreen(),
                            ),
                          );
                        },
                        child: const Text('View All'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  const FollowUpCard(
                    customerName: 'Amit Verma',
                    taskType: 'Call',
                    dueTime: '10:30 AM',
                  ),
                  const SizedBox(height: 12),
                  const FollowUpCard(
                    customerName: 'Priya Nair',
                    taskType: 'Visit',
                    dueTime: '12:00 PM',
                  ),
                  const SizedBox(height: 12),
                  const FollowUpCard(
                    customerName: 'Rohan Desai',
                    taskType: 'KYC',
                    dueTime: '03:15 PM',
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
        backgroundColor: AppColors.surface,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.textSecondary,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.people_outline), label: 'Customers'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }

  Widget _buildHeaderWithKpis(ThemeData theme) {
    return Stack(
      children: [
        // Navy header (120dp)
        Container(
          height: 120,
          width: double.infinity,
          color: AppColors.navy,
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Avatar
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.primary,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                    child: const Icon(Icons.person, color: Colors.white),
                  ),
                  const SizedBox(width: 12),

                  // Greeting
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Good Morning,',
                          style: theme.textTheme.bodySmall
                              ?.copyWith(color: AppColors.headerSubtext),
                        ),
                        Text(
                          'Rahul Sharma',
                          style: theme.textTheme.titleMedium
                              ?.copyWith(color: Colors.white),
                        ),
                      ],
                    ),
                  ),

                  // Bell with unread dot
                  Stack(
                    children: [
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.notifications_none,
                            color: Colors.white),
                      ),
                      Positioned(
                        right: 12,
                        top: 12,
                        child: Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(
                            color: AppColors.error,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),

        // KPI row starts at 100dp, so it overlaps the header by 20dp
        Padding(
          padding: const EdgeInsets.only(top: 100, left: 16, right: 16),
          child: const Row(
            children: [
              Expanded(
                child: KpiCard(
                  value: '14',
                  label: 'Assigned Leads',
                  valueColor: AppColors.navy,
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: KpiCard(
                  value: '₹18.5L',
                  label: 'Monthly Target',
                  valueColor: AppColors.success,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}