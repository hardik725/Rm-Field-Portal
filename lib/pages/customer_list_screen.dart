import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
// import 'package:rm_field_portal/models/employee_model.dart';
import 'package:rm_field_portal/providers/customer_provider.dart';
// import 'package:rm_field_portal/providers/session_provider.dart';
// import 'package:rm_field_portal/services/database_service.dart';
import 'package:rm_field_portal/utils/app_route.dart';
import '../color/appcolor.dart';
import '../models/customer_model.dart';
// import '../data/customers_data.dart';
import '../widgets/customer_card.dart';
import '../pages/customer_detail_screen.dart';

enum CustomerFilter { all, hot, pendingKyc, verified, closed}

class CustomerListScreen extends StatefulWidget {
  const CustomerListScreen({super.key,});

  @override
  State<CustomerListScreen> createState() => _CustomerListScreenState();
}

class _CustomerListScreenState extends State<CustomerListScreen> {
  CustomerFilter _filter = CustomerFilter.all;
  String _query = '';
  // List<Map<String,dynamic>> customerdata = [];
  // bool isLoading = true;
  // void _loadCustomerData () {
  //   // Employee employee = context.read<SessionProvider>().employee!;
  //   List<Map<String,dynamic>> data = context.read<CustomerProvider>().customerData;
  //   setState(() {
  //     customerdata = data;
  //     isLoading = false;
  //   });
  // }

  static const _labels = {
    CustomerFilter.all: 'All',
    CustomerFilter.hot: 'Hot Leads',
    CustomerFilter.pendingKyc: 'Pending KYC',
    CustomerFilter.verified: 'Verified',
    CustomerFilter.closed: 'Closed',
  };

  bool _matchesFilter(Map<String,dynamic> c, CustomerFilter f) {
    switch (f) {
      case CustomerFilter.all:
        return true;
      case CustomerFilter.hot:
        return  parseStatus(c['status']) == CustomerStatus.hot;
      case CustomerFilter.pendingKyc:
        return parseStatus(c['status']) == CustomerStatus.pendingKyc;
      case CustomerFilter.verified:
        return parseStatus(c['status']) == CustomerStatus.verified;      
      case CustomerFilter.closed:
        return parseStatus(c['status']) == CustomerStatus.closed;
    }
  }

  int _count(List<Map<String,dynamic>> mine, CustomerFilter f) =>
      mine.where((c) => _matchesFilter(c, f)).length;

  List<Map<String,dynamic>> _visibleCustomers(List<Map<String,dynamic>> mine) {
    final q = _query.toLowerCase();
    return mine.where((c) {
      final matchesSearch =
          c['name'].toLowerCase().contains(q) || c['cif'].contains(q);
      return _matchesFilter(c, _filter) && matchesSearch;
    }).toList();
  }

  // @override 
  // void initState(){
  //   super.initState();
  //   _loadCustomerData();
  // }
  @override
  Widget build(BuildContext context) {
    final allCustomers = context.watch<CustomerProvider>().customerData;
    final customers = _visibleCustomers(allCustomers);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.navy,
        foregroundColor: Colors.white,
        title: const Text('Customer Directory'),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.filter_list)),
        ],
      ),
      body: 
      Column(
        children: [
          _buildSearchAndFilters(allCustomers),
          Expanded(
            child: customers.isEmpty
                ? Center(
                    child: Text(
                      'No customers found',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: customers.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final customer = customers[index];
                      return CustomerCard(
                        customer: customer,
                        onTap: () {
                          Navigator.push(
                            context,
                            AppRoute.sharedAxis(
                              CustomerDetailScreen(customerCif: customer['cif'].toString())
                            )
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchAndFilters(List<Map<String,dynamic>> mine) {
    return Container(
      width: double.infinity,
      color: AppColors.surface,
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Search field (44dp)
          SizedBox(
            height: 44,
            child: TextField(
              onChanged: (value) => setState(() => _query = value.trim()),
              decoration: InputDecoration(
                hintText: 'Search by name or CIF...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: AppColors.background,
                contentPadding: EdgeInsets.zero,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Filter chips
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: CustomerFilter.values.map((f) {
                final selected = _filter == f;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text('${_labels[f]} (${_count(mine,f)})'),
                    selected: selected,
                    showCheckmark: false,
                    selectedColor: AppColors.primary,
                    backgroundColor: AppColors.surface,
                    side: BorderSide(
                      color: selected ? AppColors.primary : AppColors.divider,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    labelStyle: TextStyle(
                      color: selected ? Colors.white : AppColors.textSecondary,
                    ),
                    onSelected: (_) => setState(() => _filter = f),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}