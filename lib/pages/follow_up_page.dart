import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:rm_field_portal/pages/followup_detail.dart';
import 'package:rm_field_portal/pages/new_followUp_page.dart';
import 'package:rm_field_portal/providers/followUp_provider.dart';
import '../color/appcolor.dart';
// import '../data/customers_data.dart';
// import '../data/followup_data.dart';
import '../models/follow_up.dart';
import '../providers/session_provider.dart';
import '../utils/app_route.dart';
import '../widgets/followup_card.dart';
// import 'customer_detail_screen.dart';

class FollowUpListScreen extends StatefulWidget {
  const FollowUpListScreen({super.key});

  @override
  State<FollowUpListScreen> createState() => _FollowUpListScreenState();
}

class _FollowUpListScreenState extends State<FollowUpListScreen> {
  int page = 0;
  String _query = '';
  List<Map<String,dynamic>>followUpData = [];

  void togglePage(){
    setState(() {
      page = (page+1)%2;
    });
  }

  // '03:15 PM' -> minutes since midnight, for sorting
  int _minutes(String t) {
    final m =
        RegExp(r'(\d+):(\d+)\s*(AM|PM)', caseSensitive: false).firstMatch(t);
    if (m == null) return 0;
    var h = int.parse(m.group(1)!) % 12;
    if (m.group(3)!.toUpperCase() == 'PM') h += 12;
    return h * 60 + int.parse(m.group(2)!);
  }

  // Only the logged-in RM's follow-ups, filtered by search, sorted by date then time
  List<Map<String,dynamic>> _visible(String employeeId) {
    final q = _query.toLowerCase();
    final list = followUpData.where((f) {
      return
          (f['name'].toLowerCase().contains(q) ||
              f['customerCif'].contains(q));
    }).toList();

    list.sort((a, b) {
      final d = a['dueDate'].compareTo(b['dueDate']);
      return d != 0 ? d : _minutes(a['dueTime']).compareTo(_minutes(b['dueTime']));
    });
    return list;
  }

  void _openCustomer(Map<String,dynamic> f) {
    // final match = dummyCustomers.where((c) => c.cif == f['customerCif']);
    // if (match.isEmpty) return;
    Navigator.push(
      context,
      AppRoute.sharedAxis(FollowupDetail(id: f['id'].toString())),
    );
  }

  @override
  Widget build(BuildContext context) {
    final employee = context.watch<SessionProvider>().employee;
    final data = context.watch<FollowupProvider>().followUpData;
    followUpData = data.where((e) => e['active'] == (page == 0 ? 1 : 0)).toList();
    final items =
        employee == null ? <FollowUp>[] : _visible(employee.id);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.navy,
        foregroundColor: Colors.white,
        title: const Text('Follow-ups'),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: (){
          Navigator.of(context).push(MaterialPageRoute(builder: (_) => NewFollowupPage()));
        },
        backgroundColor: AppColors.navy,
        foregroundColor: Colors.white,
        extendedPadding: const EdgeInsets.symmetric(horizontal: 20),
        icon: const Icon(Icons.add),
        label: const Text('New Follow-up'),
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            color: AppColors.surface,
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: SegmentedButton<int>(
              showSelectedIcon: false,
              segments: const [
                ButtonSegment(value: 0, label: Text('Active')),
                ButtonSegment(value: 1, label: Text('Inactive')),
              ],
              selected: {page},
              onSelectionChanged: (s) => setState(() => page = s.first),
              style: SegmentedButton.styleFrom(
                selectedBackgroundColor: AppColors.navy,
                selectedForegroundColor: Colors.white,
              ),
            ),
          ),          
          // Search only
          Container(
            width: double.infinity,
            color: AppColors.surface,
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              height: 44,
              child: TextField(
                onChanged: (value) => setState(() => _query = value.trim()),
                decoration: InputDecoration(
                  hintText: 'Search by customer name or CIF...',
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
          ),
          Expanded(
            child: items.isEmpty
                ? Center(
                    child: Text(
                      'No follow-ups found',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: followUpData.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final f = followUpData[index];
                      return GestureDetector(
                        onTap: () => _openCustomer(f),
                        child: FollowUpCard(
                          customerName: f['name'],
                          taskType: f['taskType'],
                          dueTime: f['dueTime'],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}