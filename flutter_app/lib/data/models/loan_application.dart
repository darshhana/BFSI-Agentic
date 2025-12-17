class LoanApplication {
  final String applicationId;
  final String customerId;
  final String? sessionId;
  final double requestedAmount;
  final double? approvedAmount;
  final int tenureMonths;
  final double interestRate;
  final double emi;
  final String status; // 'pending', 'approved', 'rejected'
  final String? approvalType; // 'instant', 'salary_slip_required'
  final String? rejectionReason;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final DateTime? approvedAt;
  final DateTime? rejectedAt;
  final String? sanctionLetterUrl;
  final List<WorkflowStep>? workflowSteps;

  LoanApplication({
    required this.applicationId,
    required this.customerId,
    this.sessionId,
    required this.requestedAmount,
    this.approvedAmount,
    required this.tenureMonths,
    required this.interestRate,
    required this.emi,
    required this.status,
    this.approvalType,
    this.rejectionReason,
    required this.createdAt,
    this.updatedAt,
    this.approvedAt,
    this.rejectedAt,
    this.sanctionLetterUrl,
    this.workflowSteps,
  });

  factory LoanApplication.fromJson(Map<String, dynamic> json) {
    return LoanApplication(
      applicationId: json['application_id'] ?? '',
      customerId: json['customer_id'] ?? '',
      sessionId: json['session_id'],
      requestedAmount: (json['requested_amount'] ?? 0).toDouble(),
      approvedAmount: json['approved_amount'] != null
          ? (json['approved_amount'] as num).toDouble()
          : null,
      tenureMonths: json['tenure_months'] ?? 0,
      interestRate: (json['interest_rate'] ?? 0).toDouble(),
      emi: (json['emi'] ?? 0).toDouble(),
      status: json['status'] ?? 'pending',
      approvalType: json['approval_type'],
      rejectionReason: json['rejection_reason'],
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : DateTime.now(),
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'])
          : null,
      approvedAt: json['approved_at'] != null
          ? DateTime.parse(json['approved_at'])
          : null,
      rejectedAt: json['rejected_at'] != null
          ? DateTime.parse(json['rejected_at'])
          : null,
      sanctionLetterUrl: json['sanction_letter_url'],
      workflowSteps: json['workflow_steps'] != null
          ? (json['workflow_steps'] as List)
              .map((e) => WorkflowStep.fromJson(e))
              .toList()
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'application_id': applicationId,
      'customer_id': customerId,
      'session_id': sessionId,
      'requested_amount': requestedAmount,
      'approved_amount': approvedAmount,
      'tenure_months': tenureMonths,
      'interest_rate': interestRate,
      'emi': emi,
      'status': status,
      'approval_type': approvalType,
      'rejection_reason': rejectionReason,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
      'approved_at': approvedAt?.toIso8601String(),
      'rejected_at': rejectedAt?.toIso8601String(),
      'sanction_letter_url': sanctionLetterUrl,
      'workflow_steps': workflowSteps?.map((e) => e.toJson()).toList(),
    };
  }

  bool get isApproved => status == 'approved';
  bool get isRejected => status == 'rejected';
  bool get isPending => status == 'pending';
}

class WorkflowStep {
  final String stepId;
  final String stepName;
  final String status; // 'pending', 'in_progress', 'completed'
  final String? agentType;
  final DateTime? startedAt;
  final DateTime? completedAt;
  final String? errorMessage;

  WorkflowStep({
    required this.stepId,
    required this.stepName,
    required this.status,
    this.agentType,
    this.startedAt,
    this.completedAt,
    this.errorMessage,
  });

  factory WorkflowStep.fromJson(Map<String, dynamic> json) {
    return WorkflowStep(
      stepId: json['step_id'] ?? '',
      stepName: json['step_name'] ?? json['step'] ?? '',
      status: json['status'] ?? 'pending',
      agentType: json['agent_type'],
      startedAt: json['started_at'] != null
          ? DateTime.parse(json['started_at'])
          : null,
      completedAt: json['completed_at'] != null
          ? DateTime.parse(json['completed_at'])
          : null,
      errorMessage: json['error_message'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'step_id': stepId,
      'step_name': stepName,
      'status': status,
      'agent_type': agentType,
      'started_at': startedAt?.toIso8601String(),
      'completed_at': completedAt?.toIso8601String(),
      'error_message': errorMessage,
    };
  }
}

