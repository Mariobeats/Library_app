import 'package:flutter/material.dart';
import '../../core/routes/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_constants.dart';
import '../../core/theme/app_text_styles.dart';
import '../../widgets/home_menu_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          'Radhe Radhe Self Study Centre',
          style: AppTextStyles.h3.copyWith(fontWeight: FontWeight.bold),
          overflow: TextOverflow.ellipsis,
          maxLines: 1,
        ),
        elevation: 0,
        backgroundColor: Colors.transparent,
        actions: [
          IconButton(
            icon: const Icon(Icons.admin_panel_settings_outlined, color: AppColors.primary),
            tooltip: 'Admin Portal',
            onPressed: () {
              Navigator.pushNamed(context, AppRoutes.adminLogin);
            },
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppConstants.paddingLarge),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Welcome Banner Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppConstants.paddingLarge),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppColors.primary, AppColors.primary.withOpacity(0.8)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(AppConstants.borderRadiusLarge),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Welcome to Library Desk',
                      style: AppTextStyles.h2.copyWith(color: Colors.white),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Select an option below to register for a seat or request assistance from our desk.',
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: Colors.white.withOpacity(0.9),
                      ),
                    ),
                  ],
                ),
              ),
              AppConstants.spaceXL,
              Text(
                'Services Available',
                style: AppTextStyles.h3,
              ),
              AppConstants.spaceM,
              
              // Menu Options
              HomeMenuCard(
                title: 'Help Desk',
                description: 'Support, location details, direct email, and instant offline AI chat assistant.',
                icon: Icons.support_agent_rounded,
                accentColor: AppColors.primary,
                onTap: () {
                  Navigator.pushNamed(context, AppRoutes.helpdesk);
                },
              ),
              HomeMenuCard(
                title: 'Registration Desk',
                description: 'Apply for library membership, select your preferred study shift, and secure a seat.',
                icon: Icons.how_to_reg_rounded,
                accentColor: AppColors.success,
                onTap: () {
                  Navigator.pushNamed(context, AppRoutes.registration);
                },
              ),
              HomeMenuCard(
                title: 'Reserved Seats',
                description: 'View live seat availability map (vacant vs occupied seats) and check layout.',
                icon: Icons.chair_rounded,
                accentColor: AppColors.warning,
                onTap: () {
                  Navigator.pushNamed(context, AppRoutes.seatStatus);
                },
              ),
              
              AppConstants.spaceXL,
              // Quick Features Grid / Quick Info
              Text(
                'Library Highlights',
                style: AppTextStyles.h3,
              ),
              AppConstants.spaceM,
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: AppConstants.paddingMedium,
                  mainAxisSpacing: AppConstants.paddingMedium,
                  childAspectRatio: 1.45,
                ),
                itemCount: _highlights.length,
                itemBuilder: (context, index) {
                  final item = _highlights[index];
                  return _buildInfoItem(
                    icon: item.icon,
                    title: item.title,
                    subtitle: item.subtitle,
                    onTap: null,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoItem({
    required IconData icon,
    required String title,
    required String subtitle,
    VoidCallback? onTap,
  }) {
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(AppConstants.borderRadiusMedium),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(12.0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppConstants.borderRadiusMedium),
            border: Border.all(color: AppColors.border, width: 1),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: AppColors.primary, size: 20),
              const SizedBox(height: 8),
              Text(
                title,
                style: AppTextStyles.bodyLarge.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: AppTextStyles.bodySmall.copyWith(fontSize: 10),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HighlightItem {
  final IconData icon;
  final String title;
  final String subtitle;

  const _HighlightItem({
    required this.icon,
    required this.title,
    required this.subtitle,
  });
}

const List<_HighlightItem> _highlights = [
  _HighlightItem(
    icon: Icons.wifi,
    title: 'High-speed Wi-Fi',
    subtitle: 'Always connected',
  ),
  _HighlightItem(
    icon: Icons.ac_unit,
    title: 'Air Conditioned',
    subtitle: 'Comfortable study',
  ),
  _HighlightItem(
    icon: Icons.power_rounded,
    title: 'Charging Points',
    subtitle: 'At every desk',
  ),
  _HighlightItem(
    icon: Icons.door_sliding_outlined,
    title: 'Discussion Rooms',
    subtitle: 'Collaborative space',
  ),
  _HighlightItem(
    icon: Icons.local_dining_rounded,
    title: 'Lunch Section',
    subtitle: 'Dedicated area',
  ),
  _HighlightItem(
    icon: Icons.newspaper_rounded,
    title: 'All Newspapers',
    subtitle: 'Daily updates',
  ),
  _HighlightItem(
    icon: Icons.water_drop_rounded,
    title: 'RO Water',
    subtitle: 'Pure drinking water',
  ),
  _HighlightItem(
    icon: Icons.wc_rounded,
    title: 'Separate Washrooms',
    subtitle: 'For boys & girls',
  ),
  _HighlightItem(
    icon: Icons.chair_rounded,
    title: 'Comfortable Chairs',
    subtitle: 'Ergonomic seating',
  ),
  _HighlightItem(
    icon: Icons.table_restaurant_rounded,
    title: 'Spacious Desks',
    subtitle: 'Enough study space',
  ),
];
