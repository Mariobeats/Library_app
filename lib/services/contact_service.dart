import 'package:url_launcher/url_launcher.dart';

class ContactService {
  ContactService._();

  // TODO: Add contact logger or analytics integration in future
  static Future<bool> makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    try {
      if (await canLaunchUrl(launchUri)) {
        return await launchUrl(launchUri);
      }
    } catch (_) {
      // Fail silently or handle error in UI
    }
    return false;
  }
}
