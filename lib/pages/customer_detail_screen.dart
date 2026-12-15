import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:rm_field_portal/pages/status_update_form.dart';
import 'package:rm_field_portal/providers/customer_provider.dart';
import '../color/appcolor.dart';
import '../models/customer_model.dart';
import '../widgets/info_card.dart';
import '../widgets/timeline_tile.dart';

// Placeholder until Screen 4 is built
class CustomerDetailScreen extends StatefulWidget {
  final String customerCif;

  const CustomerDetailScreen({super.key, required this.customerCif});

  @override
  State<CustomerDetailScreen> createState() => _CustomerDetailScreenState();

  static final ButtonStyle _navyOutlined = OutlinedButton.styleFrom(
    foregroundColor: AppColors.navy,
    side: const BorderSide(color: AppColors.navy),
    minimumSize: const Size.fromHeight(48),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
  );
}

class _CustomerDetailScreenState extends State<CustomerDetailScreen> {
  Map <String,dynamic>customer = {};
  // void _getCustomerDetails () {
  //   Map<String,dynamic> cust = context.read<CustomerProvider>().getCustomerDetailById(widget.customerCif) ?? {};
  //   setState(() {
  //     customer = cust;
  //   });
  // }
  // @override
  // void initState(){
  //   super.initState();
  //   _getCustomerDetails();
  // }
  // String _text(String key) => customer[key]?.toString() ?? '-';
  @override
  Widget build(BuildContext context) {
  customer = context
          .watch<CustomerProvider>()
          .getCustomerDetailById(widget.customerCif) ??
      {};
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: AppColors.navy,
          foregroundColor: Colors.white,
          title: const Text('Customer Profile'),
        ),
        body: Column(
          children: [
            _buildHeroCard(context),
            _buildTabBar(),
            Expanded(
              child: TabBarView(
                children: [
                  _buildOverviewTab(),
                  _buildActivityTab(),
                ],
              ),
            ),
          ],
        ),
        bottomNavigationBar: _buildBottomBar(),
      ),
    );
  }

  // ---- Profile hero card ----
  Widget _buildHeroCard(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Container(
            width: 64,
            height: 64,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.navy.withValues(alpha:0.1),
            ),
            child: Text(
              initialsOf(customer['name']),
              // initials function earlier only works on customer object but for all object we have created a initalsOf function which gives inital for all objects
              style: theme.textTheme.titleMedium
                  ?.copyWith(fontSize: 22, color: AppColors.navy),
            ),
          ),
          const SizedBox(height: 12),
          Text(customer['name'], style: theme.textTheme.headlineSmall),
          const SizedBox(height: 4),
          Text('CIF: ${customer['cif']}', style: theme.textTheme.bodySmall),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.call_outlined, size: 18),
                  label: const Text('Call'),
                  style: CustomerDetailScreen._navyOutlined,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.email_outlined, size: 18),
                  label: const Text('Email'),
                  style: CustomerDetailScreen._navyOutlined,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ---- Tab bar ----
  Widget _buildTabBar() {
    return const Material(
      color: AppColors.surface,
      child: TabBar(
        labelColor: AppColors.primary,
        unselectedLabelColor: AppColors.textSecondary,
        indicatorColor: AppColors.primary,
        tabs: [
          Tab(text: 'Overview'),
          Tab(text: 'Activity Log'),
        ],
      ),
    );
  }

  // ---- Tab 1: Overview ----
  Widget _buildOverviewTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        InfoCard(
          title: 'Contact & KYC Details',
          children: [
            KeyValueRow(label: 'Mobile', value: customer['mobile']),
            KeyValueRow(label: 'Email', value: customer['email']),
            KeyValueRow(label: 'PAN Status', value: customer['panStatus']),
          ],
        ),
        const SizedBox(height: 12),
        InfoCard(
          title: 'Product Portfolio',
          children: [
            KeyValueRow(label: 'Current Product', value: customer['currentProduct']),
            KeyValueRow(label: 'Eligible Limit', value: customer['eligibleLimit']),
          ],
        ),
      ],
    );
  }

  // ---- Tab 2: Activity log (static timeline) ----
  Widget _buildActivityTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Column(
            children: [
              TimelineTile(
                date: '12 Nov 2026',
                title: 'Branch visit: loan discussion',
                status: 'Completed',
                statusColor: AppColors.success,
              ),
              TimelineTile(
                date: '05 Nov 2026',
                title: 'Follow-up call: documents requested',
                status: 'Pending',
                statusColor: AppColors.pending,
              ),
              TimelineTile(
                date: '28 Oct 2026',
                title: 'Initial lead contact',
                status: 'Completed',
                statusColor: AppColors.success,
                isLast: true,
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ---- Sticky bottom action bar ----
  Widget _buildBottomBar() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: AppColors.divider)),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () {},
                style: CustomerDetailScreen._navyOutlined,
                child: const Text('Log Visit'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context).push(MaterialPageRoute(builder: (_) => StatusUpdateForm(cif: customer['cif'], currentStatus: customer['panStatus'])));
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  minimumSize: const Size.fromHeight(48),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text('Update Status'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}