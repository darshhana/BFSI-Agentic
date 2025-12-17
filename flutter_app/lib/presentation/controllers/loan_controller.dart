import 'package:get/get.dart';
import '../../data/services/api_service.dart';
import '../../data/services/firebase_service.dart';
import '../../data/models/loan_application.dart';
import '../../core/constants/app_constants.dart';

class LoanController extends GetxController {
  final ApiService _apiService = Get.find();
  final FirebaseService _firebaseService = Get.find();

  // Observable state
  final Rx<LoanApplication?> currentApplication = Rx<LoanApplication?>(null);
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;
  final RxList<WorkflowStep> workflowSteps = <WorkflowStep>[].obs;

  // Loan details from chat
  final RxDouble loanAmount = 0.0.obs;
  final RxInt tenureMonths = 0.obs;
  final RxDouble interestRate = 0.0.obs;
  final RxDouble emi = 0.0.obs;

  @override
  void onInit() {
    super.onInit();
    // Listen to application updates from Firebase
    if (currentApplication.value?.applicationId != null) {
      _listenToApplication();
    }
  }

  void updateLoanDetails({
    required double amount,
    required int tenure,
    required double interest,
    required double emiValue,
  }) {
    loanAmount.value = amount;
    tenureMonths.value = tenure;
    interestRate.value = interest;
    emi.value = emiValue;
  }

  Future<void> fetchApplicationStatus(String applicationId) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final application = await _apiService.getApplicationStatus(applicationId);
      currentApplication.value = application;

      if (application.workflowSteps != null) {
        workflowSteps.assignAll(application.workflowSteps!);
      }

      // Listen to real-time updates
      _listenToApplication();
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  void _listenToApplication() {
    if (currentApplication.value?.applicationId == null) return;

    _firebaseService
        .getLoanApplication(currentApplication.value!.applicationId)
        .listen((application) {
      if (application != null) {
        currentApplication.value = application;
        
        if (application.workflowSteps != null) {
          workflowSteps.assignAll(application.workflowSteps!);
        }

        // Update loan details if available
        if (application.requestedAmount > 0) {
          loanAmount.value = application.requestedAmount;
        }
        if (application.tenureMonths > 0) {
          tenureMonths.value = application.tenureMonths;
        }
        if (application.interestRate > 0) {
          interestRate.value = application.interestRate;
        }
        if (application.emi > 0) {
          emi.value = application.emi;
        }
      }
    });
  }

  Future<String?> getSanctionLetterUrl() async {
    try {
      if (currentApplication.value?.applicationId == null) {
        throw 'No application found';
      }

      final url = await _apiService.getSanctionLetterUrl(
        currentApplication.value!.applicationId,
      );
      return url;
    } catch (e) {
      errorMessage.value = e.toString();
      return null;
    }
  }

  bool get isApproved => currentApplication.value?.isApproved ?? false;
  bool get isRejected => currentApplication.value?.isRejected ?? false;
  bool get isPending => currentApplication.value?.isPending ?? false;

  void clearError() {
    errorMessage.value = '';
  }
}

