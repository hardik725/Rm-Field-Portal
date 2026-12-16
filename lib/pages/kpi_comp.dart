import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
// import 'package:rm_field_portal/models/customer_model.dart';
import 'package:rm_field_portal/pages/follow_up_page.dart';
import 'package:rm_field_portal/pages/new_customer.dart';
import 'package:rm_field_portal/providers/followUp_provider.dart';
// import 'package:rm_field_portal/services/database_service.dart';
import 'package:rm_field_portal/utils/app_route.dart';
import '../color/appcolor.dart';
// import '../data/followup_data.dart';
import '../models/employee_model.dart';
import '../providers/session_provider.dart';
import '../widgets/kpi_card.dart';
import '../widgets/quick_action_tile.dart';
import '../widgets/followup_card.dart';
// import '../pages/customer_list_screen.dart';

class KpiComp extends StatefulWidget {
  /// Called when "View All" is tapped, so Dashboard can switch to the Customers tab.
  final VoidCallback onViewAll;

  const KpiComp({super.key, required this.onViewAll});

  @override
  State<KpiComp> createState() => _KpiCompState();
}

class _KpiCompState extends State<KpiComp> {
  List < Map <String,dynamic>> followUpData = [];
  bool isLoading = true;
  void _loadFollowUps () {
    final fd = context.read<FollowupProvider>().followUpData;
    setState(() {
      followUpData = fd;
      isLoading = false;
    });
  }

  @override
  void initState(){
    super.initState();
    _loadFollowUps();
  }
  @override
  Widget build(BuildContext context) {
    final employee = context.watch<SessionProvider>().employee!;
    final theme = Theme.of(context);

    return SingleChildScrollView(
      child: Column(
        children: [
          _buildHeaderWithKpis(theme: theme, employee: employee),
          const SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal:16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Quick Actions', style: theme.textTheme.titleMedium),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: QuickActionTile(
                        onTap: (){
                          Navigator.of(context).push(
                            AppRoute.sharedAxis(const NewCustomer())
                          );
                        },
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

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Today's Follow-ups",
                        style: theme.textTheme.titleMedium),
                    TextButton(
                      onPressed: (){
                        Navigator.of(context).push(
                          AppRoute.sharedAxis(const FollowUpListScreen())
                        );
                      },
                      child: const Text('View All'),
                    ),
                  ],
                ),
                SizedBox(
                  height: 400,
                  child: isLoading ?
                  const Center(child: CircularProgressIndicator())
                  :
                  followUpData.isEmpty
                      ? const Center(child: Text('No follow-ups today'))
                      : ListView.separated(
                          itemCount: followUpData.length,
                          separatorBuilder: (_, _) =>
                              const SizedBox(height: 12),
                          itemBuilder: (context, index) {
                            final cust = followUpData[index];
                            return FollowUpCard(
                              customerName: cust['name'].toString(),
                              taskType: cust['taskType'].toString(),
                              dueTime: cust['dueTime'].toString(),
                            );
                          },
                        ),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _formatNumber(dynamic value) {
    final number = double.tryParse(value.toString()) ?? 0;
    if (number >= 100000) return '${(number / 100000).toStringAsFixed(1)}L';
    if (number >= 1000) return '${(number / 1000).toStringAsFixed(1)}K';
    return number.toStringAsFixed(0);
  }

  Widget _buildHeaderWithKpis({
    required ThemeData theme,
    required Employee employee,
  }) {
    final hour = DateTime.now().hour;
    final greeting = hour < 12
        ? 'Good Morning'
        : hour < 17
            ? 'Good Afternoon'
            : 'Good Evening';

    return Stack(
      children: [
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
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          greeting,
                          style: theme.textTheme.bodySmall
                              ?.copyWith(color: AppColors.headerSubtext),
                        ),
                        Text(
                          employee.name,
                          style: theme.textTheme.titleMedium
                              ?.copyWith(color: Colors.white),
                        ),
                      ],
                    ),
                  ),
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
        Padding(
          padding: const EdgeInsets.only(top: 100, left: 16, right: 16),
          child: Row(
            children: [
              Expanded(
                child: KpiCard(
                  value: employee.activeLeads.toString(),
                  label: 'Assigned Leads',
                  valueColor: AppColors.navy,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: KpiCard(
                  value: _formatNumber(employee.monthlyTarget),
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