import 'dart:io';
import 'package:get/get.dart';
import 'package:file_picker/file_picker.dart';
import '../../data/services/api_service.dart';
import '../../data/services/firebase_service.dart';
import '../../core/constants/app_constants.dart';

class FileUploadController extends GetxController {
  final ApiService _apiService = Get.find();
  final FirebaseService _firebaseService = Get.find();

  // Observable state
  final Rx<File?> selectedFile = Rx<File?>(null);
  final RxString fileName = ''.obs;
  final RxDouble fileSize = 0.0.obs;
  final RxBool isUploading = false.obs;
  final RxDouble uploadProgress = 0.0.obs;
  final RxString errorMessage = ''.obs;
  final RxString uploadUrl = ''.obs;

  String? applicationId;
  String customerId = AppConstants.defaultCustomerId;

  void setApplicationId(String id) {
    applicationId = id;
  }

  Future<void> pickFile() async {
    try {
      errorMessage.value = '';
      
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: AppConstants.allowedFileTypes,
        allowMultiple: false,
      );

      if (result != null && result.files.single.path != null) {
        final file = File(result.files.single.path!);
        final size = await file.length();

        // Validate file size
        if (size > AppConstants.maxFileSizeMB * 1024 * 1024) {
          errorMessage.value =
              'File size exceeds ${AppConstants.maxFileSizeMB}MB limit';
          return;
        }

        selectedFile.value = file;
        fileName.value = result.files.single.name;
        fileSize.value = size / (1024 * 1024); // Size in MB
      }
    } catch (e) {
      errorMessage.value = 'Failed to pick file: ${e.toString()}';
    }
  }

  Future<bool> uploadFile() async {
    if (selectedFile.value == null || applicationId == null) {
      errorMessage.value = 'Please select a file first';
      return false;
    }

    try {
      isUploading.value = true;
      errorMessage.value = '';
      uploadProgress.value = 0.0;

      // Upload to backend API
      final response = await _apiService.uploadSalarySlip(
        customerId: customerId,
        applicationId: applicationId!,
        filePath: selectedFile.value!.path,
      );

      if (response['upload'] != null) {
        uploadUrl.value = response['upload']['file_url'] ?? '';
        
        // Also upload to Firebase Storage as backup
        final firebaseUrl = await _firebaseService.uploadFile(
          filePath: selectedFile.value!.path,
          fileName: fileName.value,
          folder: AppConstants.salarySlipsPath,
        );

        uploadProgress.value = 1.0;
        return true;
      } else {
        errorMessage.value = 'Upload failed: Invalid response';
        return false;
      }
    } catch (e) {
      errorMessage.value = 'Upload failed: ${e.toString()}';
      return false;
    } finally {
      isUploading.value = false;
    }
  }

  void clearFile() {
    selectedFile.value = null;
    fileName.value = '';
    fileSize.value = 0.0;
    uploadUrl.value = '';
    errorMessage.value = '';
  }

  void clearError() {
    errorMessage.value = '';
  }
}

