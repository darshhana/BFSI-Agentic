import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/loan_controller.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/utils/helpers.dart';

class StatusScreen extends StatelessWidget {
  const StatusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final loanController = Get.find<LoanController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Application Status'),
      ),
      body: Obx(() {
        final application = loanController.currentApplication.value;

        if (application == null) {
          return const Center(
            child: Text('No application found'),
          );
        }

        if (application.isApproved) {
          return _buildApprovedView(context, application, loanController);
        } else if (application.isRejected) {
          return _buildRejectedView(context, application);
        } else {
          return _buildPendingView(context, application);
        }
      }),
    );
  }

  Widget _buildApprovedView(context, application, loanController) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: 40),
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: Colors.green.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.check_circle,
              size: 80,
              color: Colors.green,
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Congratulations!',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Your loan application has been approved',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[600],
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 40),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  _buildDetailRow('Loan Amount', Helpers.formatCurrency(application.approvedAmount ?? application.requestedAmount)),
                  const Divider(),
                  _buildDetailRow('Interest Rate', '${application.interestRate}%'),
                  const Divider(),
                  _buildDetailRow('Tenure', '${application.tenureMonths} months'),
                  const Divider(),
                  _buildDetailRow('EMI', Helpers.formatCurrency(application.emi)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 32),
          if (application.sanctionLetterUrl != null) ...[
            ElevatedButton.icon(
              onPressed: () => Get.toNamed(
                AppRoutes.pdfViewer,
                arguments: application.sanctionLetterUrl,
              ),
              icon: const Icon(Icons.download),
              label: const Text('Download Sanction Letter'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 16,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildRejectedView(context, application) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: 40),
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: Colors.red.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.cancel,
              size: 80,
              color: Colors.red,
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Application Rejected',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          if (application.rejectionReason != null) ...[
            Card(
              color: Colors.red[50],
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  application.rejectionReason!,
                  style: const TextStyle(color: Colors.red),
                ),
              ),
            ),
            const SizedBox(height: 24),
          ],
          const Text(
            'We\'re sorry, but we cannot approve your loan application at this time.',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: () => Get.back(),
            child: const Text('Back to Chat'),
          ),
        ],
      ),
    );
  }

  Widget _buildPendingView(context, application) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: 40),
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: Colors.orange.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.pending,
              size: 80,
              color: Colors.orange,
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Application Pending',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Your application is being processed',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 40),
          const CircularProgressIndicator(),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[600],
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

