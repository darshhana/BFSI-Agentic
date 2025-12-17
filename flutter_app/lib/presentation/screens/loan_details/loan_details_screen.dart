import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/routes/app_routes.dart';
import '../../controllers/loan_controller.dart';
import '../../controllers/chat_controller.dart';
import '../../../core/utils/helpers.dart';

class LoanDetailsScreen extends StatelessWidget {
  const LoanDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final loanController = Get.find<LoanController>();
    final chatController = Get.find<ChatController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Loan Details'),
      ),
      body: Obx(() {
        final amount = loanController.loanAmount.value;
        final tenure = loanController.tenureMonths.value;
        final interest = loanController.interestRate.value;
        final emi = loanController.emi.value;
        final application = loanController.currentApplication.value;

        if (amount == 0 && application == null) {
          return const Center(
            child: Text('No loan details available yet'),
          );
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Loan Amount Card
              _buildDetailCard(
                context,
                title: 'Loan Amount',
                value: Helpers.formatCurrency(amount > 0 ? amount : application?.requestedAmount ?? 0),
                icon: Icons.account_balance_wallet,
                color: Colors.blue,
              ),
              const SizedBox(height: 16),

              // Interest Rate Card
              _buildDetailCard(
                context,
                title: 'Interest Rate',
                value: '${interest > 0 ? interest : application?.interestRate ?? 0}% per annum',
                icon: Icons.percent,
                color: Colors.green,
              ),
              const SizedBox(height: 16),

              // Tenure Card
              _buildDetailCard(
                context,
                title: 'Tenure',
                value: '${tenure > 0 ? tenure : application?.tenureMonths ?? 0} months',
                icon: Icons.calendar_today,
                color: Colors.orange,
              ),
              const SizedBox(height: 16),

              // EMI Card
              _buildDetailCard(
                context,
                title: 'EMI',
                value: Helpers.formatCurrency(emi > 0 ? emi : application?.emi ?? 0),
                icon: Icons.payment,
                color: Colors.purple,
              ),
              const SizedBox(height: 24),

              // Status Card
              if (application != null) ...[
                _buildStatusCard(context, application),
                const SizedBox(height: 24),
              ],

              // Workflow Steps
              if (loanController.workflowSteps.isNotEmpty) ...[
                const Text(
                  'Application Progress',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                ...loanController.workflowSteps.map((step) => _buildWorkflowStep(context, step)),
                const SizedBox(height: 24),
              ],

              // Action Buttons
              if (application?.isApproved == true && application?.sanctionLetterUrl != null) ...[
                ElevatedButton.icon(
                  onPressed: () => Get.toNamed(
                    AppRoutes.pdfViewer,
                    arguments: application?.sanctionLetterUrl,
                  ),
                  icon: const Icon(Icons.download),
                  label: const Text('Download Sanction Letter'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              ] else if (application?.status == 'pending') ...[
                ElevatedButton.icon(
                  onPressed: () => Get.toNamed(AppRoutes.fileUpload),
                  icon: const Icon(Icons.upload_file),
                  label: const Text('Upload Salary Slip'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              ],
            ],
          ),
        );
      }),
    );
  }

  Widget _buildDetailCard(
    BuildContext context, {
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    value,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusCard(BuildContext context, application) {
    Color statusColor;
    IconData statusIcon;
    String statusText;

    if (application.isApproved) {
      statusColor = Colors.green;
      statusIcon = Icons.check_circle;
      statusText = 'Approved';
    } else if (application.isRejected) {
      statusColor = Colors.red;
      statusIcon = Icons.cancel;
      statusText = 'Rejected';
    } else {
      statusColor = Colors.orange;
      statusIcon = Icons.pending;
      statusText = 'Pending';
    }

    return Card(
      color: statusColor.withOpacity(0.1),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(statusIcon, color: statusColor, size: 32),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Status',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    statusText,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: statusColor,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWorkflowStep(BuildContext context, step) {
    final isCompleted = step.status == 'completed';
    final isInProgress = step.status == 'in_progress';

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isCompleted
                  ? Colors.green
                  : isInProgress
                      ? Colors.orange
                      : Colors.grey[300],
            ),
            child: isCompleted
                ? const Icon(Icons.check, size: 16, color: Colors.white)
                : isInProgress
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : null,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              step.stepName.replaceAll('_', ' ').toUpperCase(),
              style: TextStyle(
                fontWeight: isCompleted ? FontWeight.bold : FontWeight.normal,
                color: isCompleted ? Colors.black87 : Colors.grey[600],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

