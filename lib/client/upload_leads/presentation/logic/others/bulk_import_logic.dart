import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final bulkImportProvider = ChangeNotifierProvider((ref) => BulkImportLogic());

class BulkImportLogic extends ChangeNotifier {
  PlatformFile? selectedFile;

  Future<void> pickExcelFile(BuildContext context) async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['xlsx', 'xls'],
      allowMultiple: false,
    );

    if (result == null) return;

    final file = result.files.first;

    if (file.size > 20 * 1024 * 1024) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Maximum file size is 20 MB"),
        ),
      );
      return;
    }

    selectedFile = file;
    notifyListeners();
  }

  void clearFile() {
    selectedFile = null;
    notifyListeners();
  }
}
