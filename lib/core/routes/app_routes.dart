import 'package:flutter/material.dart';
import '../../screens/splash/splash_screen.dart';
import '../../screens/home/home_screen.dart';
import '../../screens/helpdesk/helpdesk_screen.dart';
import '../../screens/helpdesk/contact_screen.dart';
import '../../screens/helpdesk/email_screen.dart';
import '../../screens/helpdesk/location_screen.dart';
import '../../screens/helpdesk/review_screen.dart';
import '../../screens/helpdesk/ai_assistant_screen.dart';
import '../../screens/helpdesk/seat_status_screen.dart';
import '../../screens/registration/registration_screen.dart';
import '../../screens/registration/registration_success_screen.dart';
import '../../screens/admin/admin_login_screen.dart';
import '../../screens/admin/dashboard_screen.dart';
import '../../screens/admin/students_screen.dart';

class AppRoutes {
  AppRoutes._();

  static const String splash = '/';
  static const String home = '/home';
  static const String helpdesk = '/helpdesk';
  static const String contact = '/helpdesk/contact';
  static const String email = '/helpdesk/email';
  static const String location = '/helpdesk/location';
  static const String review = '/helpdesk/review';
  static const String aiAssistant = '/helpdesk/ai-assistant';
  static const String registration = '/registration';
  static const String registrationSuccess = '/registration/success';
  static const String adminLogin = '/admin/login';
  static const String adminDashboard = '/admin/dashboard';
  static const String adminStudents = '/admin/students';
  static const String seatStatus = '/seat-status';

  static Map<String, WidgetBuilder> get routes => {
        splash: (context) => const SplashScreen(),
        home: (context) => const HomeScreen(),
        helpdesk: (context) => const HelpDeskScreen(),
        contact: (context) => const ContactScreen(),
        email: (context) => const EmailScreen(),
        location: (context) => const LocationScreen(),
        review: (context) => const ReviewScreen(),
        aiAssistant: (context) => const AIAssistantScreen(),
        seatStatus: (context) {
          final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
          final isSelectionMode = args?['isSelectionMode'] as bool? ?? false;
          final initialShift = args?['initialShift'] as String?;
          return SeatStatusScreen(
            isSelectionMode: isSelectionMode,
            initialShift: initialShift,
          );
        },
        registration: (context) => const RegistrationScreen(),
        registrationSuccess: (context) => const RegistrationSuccessScreen(),
        adminLogin: (context) => const AdminLoginScreen(),
        adminDashboard: (context) => const AdminDashboardScreen(),
        adminStudents: (context) => const AdminStudentsScreen(),
      };
}
