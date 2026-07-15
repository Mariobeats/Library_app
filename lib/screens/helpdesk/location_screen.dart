import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_constants.dart';
import '../../core/theme/app_text_styles.dart';
import '../../services/location_service.dart';
import '../../widgets/app_button.dart';
import '../../widgets/custom_appbar.dart';

class LocationScreen extends StatelessWidget {
  const LocationScreen({Key? key}) : super(key: key);

  static const double latitude = 22.716491;
  static const double longitude = 75.823240;
  static const String mapUrl = 'https://maps.app.goo.gl/N6KHLZ2iNGAZqpjR7';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CustomAppBar(title: 'Library Location'),
      body: Padding(
        padding: const EdgeInsets.all(AppConstants.paddingLarge),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Visit Our Branch',
              style: AppTextStyles.h2,
            ),
            const SizedBox(height: 8),
            Text(
              'Find our premium study sanctuary at the address listed below or open it directly in maps.',
              style: AppTextStyles.bodyMedium,
            ),
            AppConstants.spaceL,
            
            // Map Placeholder layout (premium design)
            Container(
              height: 200,
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.05),
                borderRadius: BorderRadius.circular(AppConstants.borderRadiusLarge),
                border: Border.all(color: AppColors.border, width: 1.5),
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(AppConstants.paddingMedium),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.my_location_rounded,
                        color: AppColors.primary,
                        size: 32,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Radhe Radhe Self Study Centre\n(Main Branch)',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.bodyLarge.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Latitude: $latitude • Longitude: $longitude',
                      style: AppTextStyles.bodySmall,
                    ),
                  ],
                ),
              ),
            ),
            AppConstants.spaceL,
            
            // Physical Address Block
            Container(
              padding: const EdgeInsets.all(AppConstants.paddingLarge),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(AppConstants.borderRadiusMedium),
                border: Border.all(color: AppColors.border, width: 1),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.location_on_rounded, color: AppColors.primary),
                      const SizedBox(width: 8),
                      Text(
                        'Full Address',
                        style: AppTextStyles.bodyLarge.copyWith(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    '103/c Nagin Nagar, \nIndore, Madhya Pradesh',
                    style: AppTextStyles.bodyMedium,
                  ),
                  const SizedBox(height: 16),
                  const Divider(color: AppColors.border),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Timing:',
                        style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        'Open 24/7 (All Shifts)',
                        style: AppTextStyles.bodyMedium,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const Spacer(),
            AppButton(
              text: 'Open in Google Maps',
              icon: Icons.directions_rounded,
              onPressed: () async {
                final success = await LocationService.openMap(latitude, longitude, customUrl: mapUrl);
                if (!success && context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Could not launch maps application.'),
                      backgroundColor: AppColors.error,
                    ),
                  );
                }
              },
            ),
            AppConstants.spaceM,
          ],
        ),
      ),
    );
  }
}
