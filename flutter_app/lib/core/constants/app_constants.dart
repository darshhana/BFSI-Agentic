class AppConstants {
  // API Configuration
  // For Physical Device on same WiFi (use your computer's IP)
  static const String baseUrl = 'http://10.205.221.194:8000/api/v1';
  // For Android Emulator: 'http://10.0.2.2:8000/api/v1'
  // For Windows/Linux/Mac (if testing on web/desktop): 'http://localhost:8000/api/v1'
  static const Duration apiTimeout = Duration(seconds: 30);
  
  // Firebase Collections
  static const String customersCollection = 'customers';
  static const String applicationsCollection = 'applications';
  static const String chatMessagesCollection = 'chat_messages';
  static const String sessionsCollection = 'sessions';
  
  // Storage Paths
  static const String salarySlipsPath = 'salary_slips';
  static const String sanctionLettersPath = 'sanction_letters';
  
  // App Configuration
  static const String appName = 'Tata Capital Loans';
  static const String appVersion = '1.0.0';
  
  // Customer ID (for demo - in production, get from auth)
  static const String defaultCustomerId = 'CUST001';
  
  // Loan Configuration
  static const double minLoanAmount = 50000;
  static const double maxLoanAmount = 5000000;
  static const int minTenureMonths = 12;
  static const int maxTenureMonths = 60;
  
  // Validation
  static const int minCreditScore = 700;
  static const double maxEmiToSalaryRatio = 0.5; // 50%
  
  // File Upload
  static const int maxFileSizeMB = 10;
  static const List<String> allowedFileTypes = ['pdf', 'jpg', 'jpeg', 'png'];
}

