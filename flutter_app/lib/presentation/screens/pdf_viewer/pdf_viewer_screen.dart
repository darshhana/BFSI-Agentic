import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

class PdfViewerScreen extends StatefulWidget {
  const PdfViewerScreen({super.key});

  @override
  State<PdfViewerScreen> createState() => _PdfViewerScreenState();
}

class _PdfViewerScreenState extends State<PdfViewerScreen> {
  bool _isLoading = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadPdf();
  }

  Future<void> _loadPdf() async {
    final pdfUrl = Get.arguments as String?;

    if (pdfUrl == null || pdfUrl.isEmpty) {
      setState(() {
        _error = 'PDF URL not available';
        _isLoading = false;
      });
      return;
    }

    try {
      // For mock URLs, show a message
      if (pdfUrl.contains('example.com') || pdfUrl.contains('mock')) {
        setState(() {
          _error = 'This is a mock URL. In production, this would display the actual sanction letter PDF.';
          _isLoading = false;
        });
        return;
      }

      // Open PDF externally using url_launcher
      final uri = Uri.parse(pdfUrl);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
        setState(() {
          _isLoading = false;
        });
      } else {
        setState(() {
          _error = 'Unable to open PDF URL';
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _error = 'Failed to open PDF: ${e.toString()}';
        _isLoading = false;
      });
    }
  }

  Future<void> _downloadPdf() async {
    final pdfUrl = Get.arguments as String?;
    if (pdfUrl != null && await canLaunchUrl(Uri.parse(pdfUrl))) {
      await launchUrl(Uri.parse(pdfUrl), mode: LaunchMode.externalApplication);
      Get.snackbar(
        'Download',
        'Opening PDF in browser',
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } else {
      Get.snackbar(
        'Download',
        'PDF URL not available',
        backgroundColor: Colors.orange,
        colorText: Colors.white,
      );
    }
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pdfUrl = Get.arguments as String?;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Sanction Letter'),
        actions: [
          if (pdfUrl != null && !pdfUrl.contains('example.com'))
          IconButton(
            icon: const Icon(Icons.download),
              onPressed: _downloadPdf,
              tooltip: 'Download PDF',
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.description,
                          size: 64,
                          color: Colors.grey,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          _error!,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.grey,
                          ),
                        ),
                        const SizedBox(height: 24),
                        ElevatedButton(
                          onPressed: () => Get.back(),
                          child: const Text('Go Back'),
                        ),
                      ],
                    ),
                  ),
                )
              : Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.description,
                        size: 64,
                        color: Colors.grey,
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'PDF will open in external viewer',
                        style: TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                      const SizedBox(height: 24),
                      ElevatedButton(
                        onPressed: () => Get.back(),
                        child: const Text('Go Back'),
                      ),
                    ],
        ),
      ),
    );
  }
}

