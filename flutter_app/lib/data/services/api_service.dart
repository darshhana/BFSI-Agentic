import 'package:dio/dio.dart' as dio;
import 'package:get/get.dart';
import '../../core/constants/app_constants.dart';
import '../models/chat_message.dart';
import '../models/loan_application.dart';
import '../models/customer.dart';

class ApiService extends GetxService {
  late dio.Dio _dio;

  @override
  void onInit() {
    super.onInit();
    _dio = dio.Dio(
      dio.BaseOptions(
        baseUrl: AppConstants.baseUrl,
        connectTimeout: AppConstants.apiTimeout,
        receiveTimeout: AppConstants.apiTimeout,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    // Add interceptors for logging (optional)
    _dio.interceptors.add(
      dio.LogInterceptor(
        requestBody: true,
        responseBody: true,
        error: true,
      ),
    );
  }

  // Send chat message
  Future<Map<String, dynamic>> sendChatMessage({
    required String customerId,
    required String message,
    String? sessionId,
  }) async {
    try {
      print('📤 Sending message to: ${AppConstants.baseUrl}/chat/message');
      print('📤 Data: customer_id=$customerId, message=$message, session_id=$sessionId');
      
      final response = await _dio.post(
        '/chat/message',
        data: {
          'customer_id': customerId,
          'message': message,
          'session_id': sessionId,
        },
      );
      
      print('✅ Response received: ${response.statusCode}');
      print('✅ Response data: ${response.data}');
      return response.data;
    } catch (e) {
      print('❌ Error sending message: $e');
      print('❌ Error type: ${e.runtimeType}');
      throw _handleError(e);
    }
  }

  // Get chat status
  Future<Map<String, dynamic>> getChatStatus(String sessionId) async {
    try {
      final response = await _dio.get('/chat/status/$sessionId');
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // Get conversation history
  Future<List<ChatMessage>> getChatHistory({
    required String sessionId,
    int limit = 50,
    int offset = 0,
  }) async {
    try {
      final url = '${AppConstants.baseUrl}/chat/history/$sessionId';
      print('📜 Fetching chat history from: $url');
      
      final response = await _dio.get(
        '/chat/history/$sessionId',
        queryParameters: {
          'limit': limit,
          'offset': offset,
        },
      );
      
      print('✅ Chat history received: ${response.statusCode}');
      final messages = (response.data['messages'] as List)
          .map((e) => ChatMessage.fromJson(e))
          .toList();
      return messages;
    } catch (e) {
      print('❌ Error fetching chat history: $e');
      print('❌ Error type: ${e.runtimeType}');
      throw _handleError(e);
    }
  }

  // Get loan application status
  Future<LoanApplication> getApplicationStatus(String applicationId) async {
    try {
      final response = await _dio.get('/applications/$applicationId');
      return LoanApplication.fromJson(response.data['application']);
    } catch (e) {
      throw _handleError(e);
    }
  }

  // Upload salary slip
  Future<Map<String, dynamic>> uploadSalarySlip({
    required String customerId,
    required String applicationId,
    required String filePath,
  }) async {
    try {
      final formData = dio.FormData.fromMap({
        'customer_id': customerId,
        'application_id': applicationId,
        'file': await dio.MultipartFile.fromFile(filePath),
      });

      final response = await _dio.post(
        '/upload/salary-slip',
        data: formData,
        options: dio.Options(
          headers: {
            'Content-Type': 'multipart/form-data',
          },
        ),
      );
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // Get sanction letter
  Future<String> getSanctionLetterUrl(String applicationId) async {
    try {
      final response = await _dio.get('/sanction-letter/$applicationId');
      return response.data['sanction_letter']['sanction_letter_url'];
    } catch (e) {
      throw _handleError(e);
    }
  }

  // Error handling
  String _handleError(dynamic error) {
    if (error is dio.DioException) {
      if (error.type == dio.DioExceptionType.connectionTimeout ||
          error.type == dio.DioExceptionType.receiveTimeout) {
        return 'Connection timeout. Please check your internet.';
      } else if (error.type == dio.DioExceptionType.badResponse) {
        final statusCode = error.response?.statusCode;
        final message = error.response?.data['error']?['message'] ??
            'Something went wrong';
        return 'Error $statusCode: $message';
      } else if (error.type == dio.DioExceptionType.connectionError) {
        return 'No internet connection. Please check your network.';
      }
    }
    return error.toString();
  }
}

