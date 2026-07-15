import 'package:flutter/material.dart';
import '../../core/routes/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_constants.dart';
import '../../core/theme/app_text_styles.dart';
import '../../widgets/custom_appbar.dart';
import '../../widgets/option_tile.dart';

class HelpDeskScreen extends StatelessWidget {
  const HelpDeskScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CustomAppBar(title: 'Help Desk'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstants.paddingLarge),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'How can we help you?',
              style: AppTextStyles.h2,
            ),
            const SizedBox(height: 8),
            Text(
              'Get in touch with the library management, find our location, write a review, or chat with our automated AI assistant.',
              style: AppTextStyles.bodyMedium,
            ),
            AppConstants.spaceL,
            
            // Sub Options
            OptionTile(
              title: 'Contact Us',
              description: 'Call our support line directly for immediate queries.',
              icon: Icons.phone_in_talk_rounded,
              onTap: () {
                Navigator.pushNamed(context, AppRoutes.contact);
              },
            ),
            OptionTile(
              title: 'Email Support',
              description: 'Send us an email query and receive answers within 24 hours.',
              icon: Icons.alternate_email_rounded,
              onTap: () {
                Navigator.pushNamed(context, AppRoutes.email);
              },
            ),
            OptionTile(
              title: 'Library Location',
              description: 'Find us on the map and view library directions.',
              icon: Icons.map_rounded,
              onTap: () {
                Navigator.pushNamed(context, AppRoutes.location);
              },
            ),
            OptionTile(
              title: 'Write a Review',
              description: 'We value your feedback. Leave a rating and suggestions.',
              icon: Icons.rate_review_rounded,
              onTap: () {
                Navigator.pushNamed(context, AppRoutes.review);
              },
            ),
            OptionTile(
              title: 'AI Study Assistant',
              description: 'Chat instantly with our offline FAQ robot for instant answers.',
              icon: Icons.psychology_rounded,
              onTap: () {
                Navigator.pushNamed(context, AppRoutes.aiAssistant);
              },
            ),
          ],
        ),
      ),
    );
  }
}
