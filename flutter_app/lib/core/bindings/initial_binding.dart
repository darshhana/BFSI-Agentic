import 'package:get/get.dart';
import '../../data/services/api_service.dart';
import '../../data/services/mock_api_service.dart';
import '../../data/services/firebase_service.dart';
import '../../presentation/controllers/chat_controller.dart';
import '../../presentation/controllers/loan_controller.dart';
import '../../presentation/controllers/file_upload_controller.dart';
import '../../core/constants/app_constants.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    // Services
    // Use MockApiService if baseUrl is not configured, otherwise use ApiService
    final useMock = AppConstants.baseUrl.contains('your-gcp-api') || 
                    AppConstants.baseUrl.contains('localhost') ||
                    AppConstants.baseUrl.isEmpty;
    
    if (useMock) {
      // Register MockApiService and make it available as ApiService
      final mockService = MockApiService();
      Get.put<MockApiService>(mockService, permanent: true);
      Get.put<ApiService>(mockService, permanent: true);
    } else {
    Get.lazyPut(() => ApiService(), fenix: true);
    }
    Get.lazyPut(() => FirebaseService(), fenix: true);
    
    // Controllers
    Get.lazyPut(() => ChatController(), fenix: true);
    Get.lazyPut(() => LoanController(), fenix: true);
    Get.lazyPut(() => FileUploadController(), fenix: true);
  }
}

