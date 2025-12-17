import 'dart:convert';
import 'package:get/get.dart';
import 'api_service.dart';
import '../models/chat_message.dart';
import '../models/loan_application.dart';
import '../../core/constants/app_constants.dart';

/// Mock API Service for local testing without backend
/// This simulates the backend API responses for development
/// Implements the same interface as ApiService
class MockApiService extends GetxService implements ApiService {
  // Mock data
  final Map<String, dynamic> _mockCustomer = {
    'customer_id': 'CUST001',
    'name': 'Rajesh Kumar',
    'credit_score': 780,
    'pre_approved_limit': 600000,
    'kyc_status': 'verified',
  };

  final Map<String, String> _sessions = {};
  final Map<String, List<ChatMessage>> _chatHistory = {};
  final Map<String, LoanApplication> _applications = {};

  // Simulate API delay
  Future<void> _delay() async {
    await Future.delayed(const Duration(milliseconds: 500));
  }

  // Send chat message
  Future<Map<String, dynamic>> sendChatMessage({
    required String customerId,
    required String message,
    String? sessionId,
  }) async {
    await _delay();

    // Create session if not exists
    if (sessionId == null || sessionId.isEmpty) {
      sessionId = 'SESSION_${DateTime.now().millisecondsSinceEpoch}';
      _sessions[customerId] = sessionId;
      _chatHistory[sessionId] = [];
    }

    // Save user message
    final userMsg = ChatMessage(
      id: 'MSG_${DateTime.now().millisecondsSinceEpoch}',
      sessionId: sessionId,
      sender: 'customer',
      message: message,
      timestamp: DateTime.now(),
    );
    _chatHistory[sessionId] ??= [];
    _chatHistory[sessionId]!.add(userMsg);

    // Generate AI response based on message content
    String response = '';
    String currentAgent = 'master_agent';
    String state = 'initial';

    final lowerMessage = message.toLowerCase();

    if (lowerMessage.contains('loan') || lowerMessage.contains('need') || lowerMessage.contains('want')) {
      response = "Great! I'd be happy to help you with a personal loan. What loan amount are you looking for?";
      currentAgent = 'sales_agent';
      state = 'sales_negotiation';
    } else if (lowerMessage.contains('5') || lowerMessage.contains('500000') || lowerMessage.contains('5 lakh')) {
      response = "Perfect! I can offer you ₹5,00,000 at 12.5% interest rate for 36 months. Your EMI would be ₹16,750 per month. Does this work for you?";
      currentAgent = 'sales_agent';
      state = 'sales_negotiation';
    } else if (lowerMessage.contains('yes') || lowerMessage.contains('proceed') || lowerMessage.contains('ok')) {
      // Create application
      final appId = 'APP_${DateTime.now().millisecondsSinceEpoch}';
      final application = LoanApplication(
        applicationId: appId,
        customerId: customerId,
        sessionId: sessionId,
        requestedAmount: 500000,
        approvedAmount: 500000,
        tenureMonths: 36,
        interestRate: 12.5,
        emi: 16750,
        status: 'approved',
        approvalType: 'instant',
        createdAt: DateTime.now(),
        approvedAt: DateTime.now(),
        sanctionLetterUrl: 'https://example.com/sanction_letters/$appId.pdf',
      );
      _applications[appId] = application;

      response = "Excellent! I've verified your details and checked your eligibility. Great news - your loan of ₹5,00,000 has been approved instantly! Your credit score is 780 and you have a pre-approved limit of ₹6,00,000. I'm generating your sanction letter now...";
      currentAgent = 'underwriting_agent';
      state = 'approved';
    } else if (lowerMessage.contains('name')) {
      response = "Thank you! How can I assist you with a personal loan today?";
      currentAgent = 'sales_agent';
      state = 'collecting_info';
    } else {
      response = "I understand. Let me help you with that. Could you please provide more details about your loan requirement?";
      currentAgent = 'master_agent';
      state = 'collecting_info';
    }

    // Save agent response
    final agentMsg = ChatMessage(
      id: 'MSG_${DateTime.now().millisecondsSinceEpoch + 1}',
      sessionId: sessionId,
      sender: 'agent',
      message: response,
      agentType: currentAgent,
      timestamp: DateTime.now(),
    );
    _chatHistory[sessionId]!.add(agentMsg);

    return {
      'success': true,
      'session_id': sessionId,
      'response': response,
      'agent_status': {
        'current_agent': currentAgent,
        'state': state,
        'workflow_step': state,
      },
      'metadata': {
        'timestamp': DateTime.now().toIso8601String(),
        'response_time_ms': 500,
      },
    };
  }

  // Get chat status
  Future<Map<String, dynamic>> getChatStatus(String sessionId) async {
    await _delay();

    final application = _applications.values.firstWhere(
      (app) => app.sessionId == sessionId,
      orElse: () => LoanApplication(
        applicationId: '',
        customerId: '',
        requestedAmount: 0,
        tenureMonths: 0,
        interestRate: 0,
        emi: 0,
        status: 'pending',
        createdAt: DateTime.now(),
      ),
    );

    return {
      'success': true,
      'session_id': sessionId,
      'current_state': application.status == 'approved' ? 'approved' : 'in_progress',
      'active_agent': application.status == 'approved' ? 'underwriting_agent' : 'sales_agent',
      'progress': application.status == 'approved' ? 100 : 50,
      'workflow_steps': [
        {
          'step': 'sales_negotiation',
          'status': 'completed',
          'timestamp': DateTime.now().toIso8601String(),
        },
        {
          'step': 'verification',
          'status': application.status == 'approved' ? 'completed' : 'in_progress',
          'timestamp': DateTime.now().toIso8601String(),
        },
      ],
    };
  }

  // Get conversation history
  Future<List<ChatMessage>> getChatHistory({
    required String sessionId,
    int limit = 50,
    int offset = 0,
  }) async {
    await _delay();
    return _chatHistory[sessionId] ?? [];
  }

  // Get application status
  Future<LoanApplication> getApplicationStatus(String applicationId) async {
    await _delay();

    if (_applications.containsKey(applicationId)) {
      return _applications[applicationId]!;
    }

    // Return mock application
    return LoanApplication(
      applicationId: applicationId,
      customerId: AppConstants.defaultCustomerId,
      requestedAmount: 500000,
      approvedAmount: 500000,
      tenureMonths: 36,
      interestRate: 12.5,
      emi: 16750,
      status: 'approved',
      approvalType: 'instant',
      createdAt: DateTime.now(),
      approvedAt: DateTime.now(),
      sanctionLetterUrl: 'https://example.com/sanction_letters/$applicationId.pdf',
    );
  }

  // Upload salary slip
  Future<Map<String, dynamic>> uploadSalarySlip({
    required String customerId,
    required String applicationId,
    required String filePath,
  }) async {
    await _delay();

    return {
      'success': true,
      'upload': {
        'upload_id': 'UPLOAD_${DateTime.now().millisecondsSinceEpoch}',
        'file_url': 'https://example.com/salary_slips/$customerId.pdf',
        'file_name': 'salary_slip.pdf',
        'file_size_bytes': 245760,
        'file_type': 'application/pdf',
        'extracted_data': {
          'salary': 40000,
          'extraction_status': 'success',
          'extracted_at': DateTime.now().toIso8601String(),
        },
        'verification_status': 'verified',
        'uploaded_at': DateTime.now().toIso8601String(),
      },
    };
  }

  // Get sanction letter URL
  Future<String> getSanctionLetterUrl(String applicationId) async {
    await _delay();
    return 'https://example.com/sanction_letters/$applicationId.pdf';
  }

  // Get all applications for customer
  List<LoanApplication> getApplicationsForCustomer(String customerId) {
    return _applications.values
        .where((app) => app.customerId == customerId)
        .toList();
  }
}

