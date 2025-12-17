import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:uuid/uuid.dart';
import '../../data/services/api_service.dart';
import '../../data/services/firebase_service.dart';
import '../../data/models/chat_message.dart';
import '../../core/constants/app_constants.dart';

class ChatController extends GetxController {
  final ApiService _apiService = Get.find();
  final FirebaseService _firebaseService = Get.find();

  // Observable state
  final RxList<ChatMessage> messages = <ChatMessage>[].obs;
  final RxString sessionId = ''.obs;
  final RxString currentState = 'initial'.obs;
  final RxString activeAgent = ''.obs;
  final RxBool isLoading = false.obs;
  final RxBool isSending = false.obs;
  final RxString errorMessage = ''.obs;
  final RxInt progress = 0.obs;

  @override
  void onInit() {
    super.onInit();
    // Initialize chat in background - don't block UI
    initializeChat();
  }

  Future<void> initializeChat() async {
    // Don't block UI - initialize in background
    try {
      // Create session immediately with local ID
      sessionId.value = 'local_${DateTime.now().millisecondsSinceEpoch}';
      
      // Try Firebase in background (non-blocking)
      _firebaseService.createSession(
        AppConstants.defaultCustomerId,
      ).timeout(const Duration(seconds: 2)).then((id) {
        if (id.isNotEmpty) {
          sessionId.value = id;
        }
      }).catchError((e) {
        debugPrint('Firebase session creation failed, using local session: $e');
      });

      // Send initial greeting immediately
      sendInitialGreeting();

      // Load chat history in background (non-blocking)
      loadChatHistory().timeout(const Duration(seconds: 2)).catchError((e) {
        debugPrint('Failed to load chat history: $e');
      });
    } catch (e) {
      errorMessage.value = 'Failed to initialize chat: ${e.toString()}';
      debugPrint('Chat initialization error: $e');
    }
  }

  Future<void> loadChatHistory() async {
    try {
      if (sessionId.value.isEmpty) return;

      final history = await _apiService.getChatHistory(
        sessionId: sessionId.value,
      );
      messages.assignAll(history);
    } catch (e) {
      // If no history exists, that's okay
      print('No chat history: $e');
    }
  }

  Future<void> sendInitialGreeting() async {
    if (messages.isNotEmpty) return; // Already has messages

    final greeting = ChatMessage(
      id: const Uuid().v4(),
      sessionId: sessionId.value,
      sender: 'agent',
      message: "Hi! I'm your personal loan assistant from Tata Capital. How can I help you today?",
      agentType: 'master_agent',
      timestamp: DateTime.now(),
    );

    messages.add(greeting);
    await _firebaseService.saveChatMessage(greeting);
  }

  Future<void> sendMessage(String messageText) async {
    if (messageText.trim().isEmpty || isSending.value) return;

    try {
      isSending.value = true;
      errorMessage.value = '';

      // Add user message to UI immediately
      final userMessage = ChatMessage(
        id: const Uuid().v4(),
        sessionId: sessionId.value,
        sender: 'customer',
        message: messageText,
        timestamp: DateTime.now(),
      );
      messages.add(userMessage);
      // Save to Firebase in background (non-blocking)
      _firebaseService.saveChatMessage(userMessage).catchError((e) {
        debugPrint('Firebase save failed (non-critical): $e');
      });

      // Send to backend (with timeout)
      debugPrint('📤 Sending message to backend: $messageText');
      final response = await _apiService.sendChatMessage(
        customerId: AppConstants.defaultCustomerId,
        message: messageText,
        sessionId: sessionId.value,
      ).timeout(
        const Duration(seconds: 30),
        onTimeout: () {
          debugPrint('⏱️ Request timeout after 30 seconds');
          throw Exception('Request timeout. Please check if backend is running.');
        },
      );
      debugPrint('✅ Got response from backend: ${response.toString()}');

      // Update state from response
      if (response['agent_status'] != null) {
        currentState.value = response['agent_status']['state'] ?? 'unknown';
        activeAgent.value = response['agent_status']['current_agent'] ?? '';
      }

      // Add agent response
      debugPrint('📥 Response keys: ${response.keys}');
      debugPrint('📥 Response: $response');
      
      if (response['response'] != null && response['response'].toString().isNotEmpty) {
        final agentMessage = ChatMessage(
          id: const Uuid().v4(),
          sessionId: sessionId.value,
          sender: 'agent',
          message: response['response'].toString(),
          agentType: response['agent_status']?['current_agent']?.toString(),
          timestamp: DateTime.now(),
          metadata: response['metadata'] is Map ? response['metadata'] : {},
        );
        messages.add(agentMessage);
        debugPrint('✅ Added agent message to UI: ${agentMessage.message}');
        // Save to Firebase in background (non-blocking)
        _firebaseService.saveChatMessage(agentMessage).catchError((e) {
          debugPrint('Firebase save failed (non-critical): $e');
        });
      } else {
        debugPrint('⚠️ No response field in response or it is empty');
        debugPrint('⚠️ Full response: $response');
      }

      // Check for workflow updates (non-blocking)
      checkWorkflowStatus().catchError((e) {
        debugPrint('Workflow status check failed: $e');
      });
    } catch (e) {
      errorMessage.value = e.toString();
      debugPrint('❌ Chat error: $e');
      debugPrint('❌ Error type: ${e.runtimeType}');
      
      // Show error message to user with more details
      final errorMsg = ChatMessage(
        id: const Uuid().v4(),
        sessionId: sessionId.value,
        sender: 'agent',
        message: 'Sorry, I encountered an error. Please try again. Error: ${e.toString().length > 100 ? e.toString().substring(0, 100) : e.toString()}',
        agentType: 'system',
        timestamp: DateTime.now(),
      );
      messages.add(errorMsg);
    } finally {
      debugPrint('🔄 Setting isSending to false');
      isSending.value = false;
    }
  }

  Future<void> checkWorkflowStatus() async {
    try {
      if (sessionId.value.isEmpty) return;

      final status = await _apiService.getChatStatus(sessionId.value);
      
      if (status['current_state'] != null) {
        currentState.value = status['current_state'];
      }
      
      if (status['active_agent'] != null) {
        activeAgent.value = status['active_agent'];
      }
      
      if (status['progress'] != null) {
        progress.value = status['progress'];
      }

      // If workflow completed, check for application
      if (status['current_state'] == 'sanction_letter_generated') {
        // Navigate to status screen or show success
      }
    } catch (e) {
      print('Error checking workflow status: $e');
    }
  }

  void clearError() {
    errorMessage.value = '';
  }

  @override
  void onClose() {
    // Update session status when closing
    if (sessionId.value.isNotEmpty) {
      _firebaseService.updateSessionStatus(sessionId.value, 'closed');
    }
    super.onClose();
  }
}

