import 'package:flutter/material.dart';
import 'package:k99x/core/widgets/common_appbar.dart';

enum LeadStatus {
  all,
  newLead,
  pendingVendor,
  assignedToValuator,
  inspectionInProgress,
  qcReview,
  completed,
}

class AllLeadsScreen extends StatefulWidget {
  const AllLeadsScreen({super.key});

  @override
  State<AllLeadsScreen> createState() => _AllLeadsScreenState();
}

class _AllLeadsScreenState extends State<AllLeadsScreen> {
  bool showFilters = false;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 7,
      child: Scaffold(
        backgroundColor: const Color(0xffF4F6F8),
        appBar: const CommonAppBar(title: 'All My Leads'),
        body: Column(
          children: [
            const LeadsStatusTabBar(),
            LeadFilterCard(
              showFilters: showFilters,
              onFilterToggle: () {
                setState(() {
                  showFilters = !showFilters;
                });
              },
            ),
            const Expanded(
              child: TabBarView(
                children: [
                  LeadListView(status: LeadStatus.all),
                  LeadListView(status: LeadStatus.newLead),
                  LeadListView(status: LeadStatus.pendingVendor),
                  LeadListView(status: LeadStatus.assignedToValuator),
                  LeadListView(status: LeadStatus.inspectionInProgress),
                  LeadListView(status: LeadStatus.qcReview),
                  LeadListView(status: LeadStatus.completed),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class LeadsStatusTabBar extends StatelessWidget {
  const LeadsStatusTabBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      color: const Color(0xff0B4C86),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: TabBar(
        isScrollable: true,
        tabAlignment: TabAlignment.start,
        dividerColor: Colors.transparent,
        indicator: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
        ),
        indicatorSize: TabBarIndicatorSize.tab,
        labelColor: const Color(0xff0B3A66),
        unselectedLabelColor: Colors.white,
        labelStyle: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w600,
        ),
        tabs: const [
          Tab(text: 'All (148)'),
          Tab(text: 'New'),
          Tab(text: 'At Vendor'),
          Tab(text: 'Assigned'),
          Tab(text: 'Inspection'),
          Tab(text: 'QC Review'),
          Tab(text: 'Completed'),
        ],
      ),
    );
  }
}

class LeadFilterCard extends StatelessWidget {
  final bool showFilters;
  final VoidCallback onFilterToggle;

  const LeadFilterCard({
    super.key,
    required this.showFilters,
    required this.onFilterToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Search'),
          const SizedBox(height: 6),
          Row(
            children: [
              Expanded(
                child: TextField(
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.search),
                    hintText: 'Loan No, Reg No, Customer Name...',
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              InkWell(
                onTap: onFilterToggle,
                child: Container(
                  height: 40,
                  width: 40,
                  decoration: BoxDecoration(
                    color: const Color(0xff0B4C86),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    showFilters ? Icons.filter_alt : Icons.filter_alt_off,
                    size: 16,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          AnimatedCrossFade(
            firstChild: const SizedBox.shrink(),
            secondChild: Column(
              children: [
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: _filterField(
                        'From Date',
                        Icons.calendar_today,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _filterField(
                        'To Date',
                        Icons.calendar_today,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: _filterField(
                        'All Categories',
                        Icons.keyboard_arrow_down,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _filterField(
                        'All States',
                        Icons.keyboard_arrow_down,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                _filterField(
                  'City',
                  Icons.keyboard_arrow_down,
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.filter_alt, size: 18),
                        label: const Text('Filter'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xff0B4C86),
                          foregroundColor: Colors.white,
                          minimumSize: const Size(double.infinity, 44),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    OutlinedButton(
                      onPressed: () {},
                      child: const Icon(Icons.close),
                    ),
                  ],
                ),
              ],
            ),
            crossFadeState: showFilters
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 250),
          ),
        ],
      ),
    );
  }

  Widget _filterField(String hint, IconData icon) {
    return TextField(
      readOnly: true,
      decoration: InputDecoration(
        hintText: hint,
        suffixIcon: Icon(icon, size: 18),
        contentPadding: const EdgeInsets.symmetric(horizontal: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }
}

class LeadListView extends StatelessWidget {
  final LeadStatus status;

  const LeadListView({
    super.key,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(14),
      itemCount: 10,
      itemBuilder: (context, index) {
        return const LeadCard();
      },
    );
  }
}

class LeadCard extends StatelessWidget {
  const LeadCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xffE5E7EB)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Dharshini',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              _statusChip('Assigned'),
            ],
          ),
          const SizedBox(height: 8),
          const Row(
            children: [
              Icon(Icons.phone, size: 15, color: Colors.grey),
              SizedBox(width: 6),
              Text('8765678987'),
            ],
          ),
          const SizedBox(height: 6),
          const Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.location_on, size: 15, color: Colors.grey),
              SizedBox(width: 6),
              Expanded(
                child: Text(
                  'Dakshana Chithra Nagar, Ramesh Krishna Street',
                  style: TextStyle(color: Colors.black54),
                ),
              ),
            ],
          ),
          const Divider(height: 24),
          Row(
            children: [
              _infoChip('Loan: 98765678987'),
              const SizedBox(width: 8),
              _infoChip('TN34AP4587'),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              _infoChip('Four Wheeler'),
              const SizedBox(width: 8),
              _priorityChip('Medium'),
              const Spacer(),
              const Text(
                '26 Jun 2026',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _statusChip(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: const Color(0xffDDF7FF),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Color(0xff007C99),
          fontSize: 11,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  Widget _infoChip(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: const Color(0xffF3F4F6),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Text(
        text,
        style: const TextStyle(fontSize: 12),
      ),
    );
  }

  Widget _priorityChip(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: const Color(0xffFFB703),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 12,
          color: Colors.white,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
