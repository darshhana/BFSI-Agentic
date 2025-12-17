class ChatMessage {
  final String id;
  final String sessionId;
  final String sender; // 'customer' or 'agent'
  final String message;
  final String? agentType; // 'master_agent', 'sales_agent', etc.
  final DateTime timestamp;
  final Map<String, dynamic>? metadata;

  ChatMessage({
    required this.id,
    required this.sessionId,
    required this.sender,
    required this.message,
    this.agentType,
    required this.timestamp,
    this.metadata,
  });

  factory ChatMessage.fromJson(Map<String, dynamic> json) {
    return ChatMessage(
      id: json['id'] ?? json['message_id'] ?? '',
      sessionId: json['session_id'] ?? '',
      sender: json['sender'] ?? '',
      message: json['message'] ?? json['message_text'] ?? '',
      agentType: json['agent_type'],
      timestamp: json['timestamp'] != null
          ? DateTime.parse(json['timestamp'])
          : DateTime.now(),
      metadata: json['metadata'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'session_id': sessionId,
      'sender': sender,
      'message': message,
      'agent_type': agentType,
      'timestamp': timestamp.toIso8601String(),
      'metadata': metadata,
    };
  }

  bool get isCustomer => sender == 'customer';
  bool get isAgent => sender == 'agent';
}

