import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'dart:io';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import '../../core/constants/app_constants.dart';
import '../models/chat_message.dart';
import '../models/loan_application.dart';

class FirebaseService extends GetxService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;

  // Chat Messages
  Stream<List<ChatMessage>> getChatMessages(String sessionId) {
    return _firestore
        .collection(AppConstants.chatMessagesCollection)
        .where('session_id', isEqualTo: sessionId)
        .orderBy('timestamp', descending: false)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => ChatMessage.fromJson({
                  'id': doc.id,
                  ...doc.data(),
                }))
            .toList());
  }

  Future<void> saveChatMessage(ChatMessage message) async {
    await _firestore
        .collection(AppConstants.chatMessagesCollection)
        .add(message.toJson());
  }

  // Loan Applications
  Future<void> saveLoanApplication(LoanApplication application) async {
    await _firestore
        .collection(AppConstants.applicationsCollection)
        .doc(application.applicationId)
        .set(application.toJson());
  }

  Stream<LoanApplication?> getLoanApplication(String applicationId) {
    return _firestore
        .collection(AppConstants.applicationsCollection)
        .doc(applicationId)
        .snapshots()
        .map((doc) => doc.exists
            ? LoanApplication.fromJson({
                'application_id': doc.id,
                ...doc.data()!,
              })
            : null);
  }

  // File Upload
  Future<String> uploadFile({
    required String filePath,
    required String fileName,
    required String folder,
  }) async {
    try {
      final file = File(filePath);
      if (!await file.exists()) {
        throw 'File does not exist';
      }
      
      final ref = _storage.ref().child('$folder/$fileName');
      final uploadTask = ref.putFile(file);
      final snapshot = await uploadTask;
      return await snapshot.ref.getDownloadURL();
    } catch (e) {
      throw 'File upload failed: ${e.toString()}';
    }
  }

  Future<String> downloadFile(String url, String fileName) async {
    try {
      final ref = _storage.refFromURL(url);
      final bytes = await ref.getData();
      
      if (bytes == null) {
        throw 'Failed to download file';
      }
      
      final directory = await getApplicationDocumentsDirectory();
      final file = File('${directory.path}/$fileName');
      await file.writeAsBytes(bytes);
      
      return file.path;
    } catch (e) {
      throw 'File download failed: ${e.toString()}';
    }
  }

  // Session Management
  Future<String> createSession(String customerId) async {
    final sessionRef = _firestore
        .collection(AppConstants.sessionsCollection)
        .doc();
    
    await sessionRef.set({
      'customer_id': customerId,
      'status': 'active',
      'current_state': 'initial_greeting',
      'created_at': FieldValue.serverTimestamp(),
      'last_activity': FieldValue.serverTimestamp(),
    });

    return sessionRef.id;
  }

  Future<void> updateSessionStatus(String sessionId, String status) async {
    await _firestore
        .collection(AppConstants.sessionsCollection)
        .doc(sessionId)
        .update({
      'status': status,
      'last_activity': FieldValue.serverTimestamp(),
    });
  }

  Future<void> updateSessionState(String sessionId, String state) async {
    await _firestore
        .collection(AppConstants.sessionsCollection)
        .doc(sessionId)
        .update({
      'current_state': state,
      'last_activity': FieldValue.serverTimestamp(),
    });
  }
}

