import 'package:get/get.dart';
import '../routes/app_routes.dart';
import '../../presentation/screens/splash/splash_screen.dart';
import '../../presentation/screens/home/home_screen.dart';
import '../../presentation/screens/chat/chat_screen.dart';
import '../../presentation/screens/loan_details/loan_details_screen.dart';
import '../../presentation/screens/file_upload/file_upload_screen.dart';
import '../../presentation/screens/status/status_screen.dart';
import '../../presentation/screens/pdf_viewer/pdf_viewer_screen.dart';

class AppPages {
  static final List<GetPage> routes = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashScreen(),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeScreen(),
    ),
    GetPage(
      name: AppRoutes.chat,
      page: () => const ChatScreen(),
    ),
    GetPage(
      name: AppRoutes.loanDetails,
      page: () => const LoanDetailsScreen(),
    ),
    GetPage(
      name: AppRoutes.fileUpload,
      page: () => const FileUploadScreen(),
    ),
    GetPage(
      name: AppRoutes.status,
      page: () => const StatusScreen(),
    ),
    GetPage(
      name: AppRoutes.pdfViewer,
      page: () => const PdfViewerScreen(),
    ),
  ];
}

