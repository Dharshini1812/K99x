import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:k99x/core/widgets/common_appbar.dart';
import 'package:k99x/client/upload_leads/presentation/widgets/bulk_upload_form.dart';
import 'package:k99x/client/upload_leads/presentation/widgets/single_lead_form.dart';

class UploadLeads extends ConsumerStatefulWidget {
  const UploadLeads({super.key});

  @override
  ConsumerState<UploadLeads> createState() => _UploadLeadsState();
}

class _UploadLeadsState extends ConsumerState<UploadLeads> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: const CommonAppBar(title: 'Upload Leads'),
        body: Column(
          children: [
            Container(
              margin: const EdgeInsets.all(16),
              height: 48,
              decoration: BoxDecoration(
                color: const Color(0xffDCE4FB),
                borderRadius: BorderRadius.circular(28),
              ),
              child: TabBar(
                dividerColor: Colors.transparent,
                indicatorSize: TabBarIndicatorSize.tab,
                indicator: BoxDecoration(
                  color: const Color(0xff0B4C86),
                  borderRadius: BorderRadius.circular(24),
                ),
                labelColor: Colors.white,
                unselectedLabelColor: const Color(0xff0B4C86),
                indicatorColor: const Color(0xff0B4C86),
                indicatorWeight: 3,
                labelStyle: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
                tabs: const [
                  Tab(text: 'Bulk Import'),
                  Tab(text: 'Single Lead'),
                ],
              ),
            ),
            const Expanded(
              child: TabBarView(
                children: [BulkImportPage(), SingleLeadForm()],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
