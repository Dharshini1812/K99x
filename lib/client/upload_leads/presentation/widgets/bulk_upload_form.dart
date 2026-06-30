import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:k99x/client/upload_leads/presentation/logic/others/bulk_import_logic.dart';

class BulkImportPage extends ConsumerStatefulWidget {
  const BulkImportPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _BulkImportPageState();
}

class _BulkImportPageState extends ConsumerState<BulkImportPage> {
  @override
  Widget build(BuildContext context) {
    final logic = ref.watch(bulkImportProvider);
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _infoBox(),
          const SizedBox(height: 16),
          _uploadBox(),
          if (logic.selectedFile != null)
            _selectedFileCard(logic.selectedFile!),
          const SizedBox(height: 20),
          _templateCard(),
          const SizedBox(height: 16),
          _requiredFieldsCard(),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            height: 46,
            child: ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.visibility),
              label: const Text('Preview Data'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xff0B4C86),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoBox() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xffDCEBFF),
        borderRadius: BorderRadius.circular(8),
      ),
      child: const Text(
        'ℹ  Supported: .xlsx, .xls  |  Max size: 20MB  |  Max records: 2000',
        style: TextStyle(
          fontSize: 13,
          color: Color(0xff174EA6),
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _uploadBox() {
    final logic = ref.read(bulkImportProvider);
    return Container(
      width: double.infinity,
      height: 260,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xffC8D6EA),
          width: 2,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.cloud_upload_outlined,
            size: 42,
            color: Color(0xff0B4C86),
          ),
          const SizedBox(height: 12),
          const Text(
            'Drag & Drop your file here',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'or click to browse',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: () => logic.pickExcelFile(context),
            icon: const Icon(Icons.folder),
            label: const Text('Select File'),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xff0B4C86),
              foregroundColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _templateCard() {
    return _card(
      title: 'Template',
      icon: Icons.download,
      child: SizedBox(
        width: double.infinity,
        height: 44,
        child: OutlinedButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.file_download_outlined),
          label: const Text('Download Excel Template'),
          style: OutlinedButton.styleFrom(
            foregroundColor: const Color(0xff0B72F0),
            side: const BorderSide(color: Color(0xff0B72F0)),
          ),
        ),
      ),
    );
  }

  Widget _requiredFieldsCard() {
    final fields = [
      'loan_no',
      'customer_name',
      'contact_no',
      'registration_no',
      'make',
      'year',
      'state & city & pincode',
      'vehicle_type ("2W", "4W", "CV", "FE", "CE")',
      'model, variant (optional)',
      'priority, inspection_type, instructions (optional)',
    ];

    return _card(
      title: 'Required Fields',
      icon: Icons.checklist,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: fields
            .map(
              (field) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(
                  children: [
                    const Icon(
                      Icons.check,
                      color: Colors.green,
                      size: 18,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        field,
                        style: const TextStyle(fontSize: 14),
                      ),
                    ),
                  ],
                ),
              ),
            )
            .toList(),
      ),
    );
  }

  Widget _card({
    required String title,
    required IconData icon,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xffE4E7EC)),
        borderRadius: BorderRadius.circular(10),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
            offset: Offset(0, 1),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 22),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const Divider(height: 28),
          child,
        ],
      ),
    );
  }

  Widget _selectedFileCard(PlatformFile selectedFile) {
    return Container(
      margin: const EdgeInsets.only(top: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.green.shade50,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.green),
      ),
      child: Row(
        children: [
          const Icon(Icons.table_chart, color: Colors.green),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              selectedFile.name,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Text("${(selectedFile.size / 1024).toStringAsFixed(1)} KB"),
        ],
      ),
    );
  }
}
