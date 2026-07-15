import 'package:url_launcher/url_launcher.dart';

class LocationService {
  LocationService._();

  // TODO: Add support for native Map SDKs if needed in future
  static Future<bool> openMap(double latitude, double longitude, {String? customUrl}) async {
    if (customUrl != null) {
      final Uri customUri = Uri.parse(customUrl);
      try {
        if (await canLaunchUrl(customUri)) {
          return await launchUrl(customUri, mode: LaunchMode.externalApplication);
        }
      } catch (_) {
        // Fail silently and fallback to coordinates
      }
    }

    final Uri googleMapsUrl = Uri.parse("https://www.google.com/maps/search/?api=1&query=$latitude,$longitude");
    final Uri appleMapsUrl = Uri.parse("https://maps.apple.com/?q=$latitude,$longitude");
    
    try {
      if (await canLaunchUrl(googleMapsUrl)) {
        return await launchUrl(googleMapsUrl, mode: LaunchMode.externalApplication);
      } else if (await canLaunchUrl(appleMapsUrl)) {
        return await launchUrl(appleMapsUrl, mode: LaunchMode.externalApplication);
      }
    } catch (_) {
      // Fail silently
    }
    return false;
  }
}
