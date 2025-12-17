import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/file_upload_controller.dart';
import '../../controllers/loan_controller.dart';
import '../../../core/utils/helpers.dart';

class FileUploadScreen extends StatelessWidget {
  const FileUploadScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final uploadController = Get.find<FileUploadController>();
    final loanController = Get.find<LoanController>();

    // Set application ID if available
    if (loanController.currentApplication.value?.applicationId != null) {
      uploadController.setApplicationId(
        loanController.currentApplication.value!.applicationId,
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Upload Salary Slip'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Instructions
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Upload Your Salary Slip',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Please upload your latest salary slip (PDF or Image).\nMaximum file size: 10MB',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // File picker button
            Obx(() {
              if (uploadController.selectedFile.value == null) {
                return ElevatedButton.icon(
                  onPressed: () => uploadController.pickFile(),
                  icon: const Icon(Icons.upload_file),
                  label: const Text('Choose File'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                );
              } else {
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.insert_drive_file, size: 32),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    uploadController.fileName.value,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    Helpers.formatFileSize(
                                      (uploadController.fileSize.value * 1024 * 1024).toInt(),
                                    ),
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey[600],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.close),
                              onPressed: () => uploadController.clearFile(),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              }
            }),

            const SizedBox(height: 24),

            // Error message
            Obx(() {
              if (uploadController.errorMessage.value.isNotEmpty) {
                return Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.red[50],
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.red[200]!),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.error_outline, color: Colors.red),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          uploadController.errorMessage.value,
                          style: const TextStyle(color: Colors.red),
                        ),
                      ),
                    ],
                  ),
                );
              }
              return const SizedBox.shrink();
            }),

            const SizedBox(height: 24),

            // Upload button
            Obx(() {
              final isUploading = uploadController.isUploading.value;
              final hasFile = uploadController.selectedFile.value != null;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (isUploading) ...[
                    LinearProgressIndicator(
                      value: uploadController.uploadProgress.value,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Uploading... ${(uploadController.uploadProgress.value * 100).toStringAsFixed(0)}%',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                    const SizedBox(height: 16),
                  ],
                  ElevatedButton(
                    onPressed: (hasFile && !isUploading)
                        ? () async {
                            final success = await uploadController.uploadFile();
                            if (success) {
                              Get.back();
                              Get.snackbar(
                                'Success',
                                'Salary slip uploaded successfully',
                                backgroundColor: Colors.green,
                                colorText: Colors.white,
                              );
                            }
                          }
                        : null,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: Text(isUploading ? 'Uploading...' : 'Submit for Verification'),
                  ),
                ],
              );
            }),
          ],
        ),
      ),
    );
  }
}

