import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_constants.dart';
import '../../core/theme/app_text_styles.dart';
import '../../services/contact_service.dart';
import '../../widgets/app_button.dart';
import '../../widgets/custom_appbar.dart';

class ContactScreen extends StatelessWidget {
  const ContactScreen({Key? key}) : super(key: key);

  static const String phonePrimary = '8718850098';
  static const String phoneSecondary = '810978488';

  Future<void> _callNumber(BuildContext context, String phoneNumber) async {
    final success = await ContactService.makePhoneCall(phoneNumber);
    if (!success && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Could not launch dialer for $phoneNumber.'),
          backgroundColor: AppColors.error,
        ),
      );
    }
  }

  void _showCallBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppConstants.borderRadiusLarge),
        ),
      ),
      backgroundColor: AppColors.background,
      builder: (BuildContext context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(AppConstants.paddingLarge),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: AppColors.border,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                AppConstants.spaceM,
                Text(
                  'Select Number to Call',
                  style: AppTextStyles.h2,
                  textAlign: TextAlign.center,
                ),
                AppConstants.spaceM,
                ListTile(
                  leading: const Icon(Icons.phone, color: AppColors.primary),
                  title: Text(phonePrimary, style: AppTextStyles.bodyLarge),
                  subtitle: const Text('Primary Contact'),
                  trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
                  onTap: () {
                    Navigator.pop(context);
                    _callNumber(context, phonePrimary);
                  },
                ),
                const Divider(color: AppColors.border),
                ListTile(
                  leading: const Icon(Icons.phone, color: AppColors.primary),
                  title: Text(phoneSecondary, style: AppTextStyles.bodyLarge),
                  subtitle: const Text('Secondary Contact'),
                  trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
                  onTap: () {
                    Navigator.pop(context);
                    _callNumber(context, phoneSecondary);
                  },
                ),
                AppConstants.spaceM,
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildContactItem(BuildContext context, String label, String phoneNumber) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: AppTextStyles.bodySmall,
            ),
            const SizedBox(height: 4),
            Text(
              phoneNumber,
              style: AppTextStyles.h3.copyWith(color: AppColors.primary),
            ),
          ],
        ),
        IconButton(
          icon: const Icon(Icons.phone),
          color: AppColors.primary,
          onPressed: () => _callNumber(context, phoneNumber),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CustomAppBar(title: 'Contact Support'),
      body: Padding(
        padding: const EdgeInsets.all(AppConstants.paddingLarge),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(AppConstants.paddingLarge),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.phone_in_talk_rounded,
                size: 64,
                color: AppColors.primary,
              ),
            ),
            AppConstants.spaceXL,
            Text(
              'Call Radhe Radhe Self Study Centre',
              style: AppTextStyles.h2,
            ),
            const SizedBox(height: 8),
            Text(
              'Have any immediate query regarding seats availability, charges, or custom packages? Call our coordinator directly.',
              style: AppTextStyles.bodyMedium,
              textAlign: TextAlign.center,
            ),
            AppConstants.spaceL,
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                horizontal: AppConstants.paddingMedium,
                vertical: AppConstants.paddingLarge,
              ),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(AppConstants.borderRadiusMedium),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Direct Contact Numbers',
                    style: AppTextStyles.bodySmall,
                    textAlign: TextAlign.center,
                  ),
                  AppConstants.spaceM,
                  _buildContactItem(context, 'Primary Contact', phonePrimary),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: AppConstants.paddingSmall),
                    child: Divider(color: AppColors.border, height: 1),
                  ),
                  _buildContactItem(context, 'Secondary Contact', phoneSecondary),
                  AppConstants.spaceM,
                  Text(
                    'Available: 8:00 AM - 10:00 PM',
                    style: AppTextStyles.bodySmall,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            const Spacer(),
            AppButton(
              text: 'Call Now',
              icon: Icons.phone,
              onPressed: () => _showCallBottomSheet(context),
            ),
            AppConstants.spaceM,
          ],
        ),
      ),
    );
  }
}
