import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/routes/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_constants.dart';
import '../../core/theme/app_text_styles.dart';
import '../../providers/registration_provider.dart';
import '../../widgets/custom_appbar.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final regProvider = Provider.of<RegistrationProvider>(context);
    final totalStudents = regProvider.students.length;

    // Calculate shift distribution
    int fullTimeCount = 0;
    int morningCount = 0;
    int eveningCount = 0;

    for (var s in regProvider.students) {
      if (s.shift.contains('Full Time')) {
        fullTimeCount++;
      } else if (s.shift.contains('Morning')) {
        morningCount++;
      } else if (s.shift.contains('Evening')) {
        eveningCount++;
      }
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(
        title: 'Admin Dashboard',
        showBackButton: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout_rounded, color: AppColors.error),
            tooltip: 'Sign Out',
            onPressed: () {
              Navigator.pushNamedAndRemoveUntil(
                context,
                AppRoutes.home,
                (route) => false,
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstants.paddingLarge),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Library Administration',
              style: AppTextStyles.h2,
            ),
            const SizedBox(height: 4),
            Text(
              'Realtime overview of seat registrations and shift status.',
              style: AppTextStyles.bodyMedium,
            ),
            AppConstants.spaceXL,
            
            // Total Registrations Hero Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppConstants.paddingLarge),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.08),
                borderRadius: BorderRadius.circular(AppConstants.borderRadiusLarge),
                border: Border.all(color: AppColors.primary.withOpacity(0.2), width: 1.5),
              ),
              child: Column(
                children: [
                  Text(
                    'TOTAL REGISTRATIONS',
                    style: AppTextStyles.bodySmall.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.5,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    totalStudents.toString(),
                    style: AppTextStyles.h1.copyWith(
                      fontSize: 64,
                      color: AppColors.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(200, 44),
                      backgroundColor: AppColors.primary,
                    ),
                    icon: const Icon(Icons.people_alt_rounded, size: 18),
                    label: const Text('View Student Records'),
                    onPressed: () {
                      Navigator.pushNamed(context, AppRoutes.adminStudents);
                    },
                  ),
                ],
              ),
            ),
            AppConstants.spaceXL,
            
            // Shift Distribution List
            Text(
              'Shift Distribution',
              style: AppTextStyles.h3,
            ),
            AppConstants.spaceM,
            _buildShiftMetricTile(
              title: 'Full Time Shift',
              subtitle: '7:00 AM - 10:20 PM',
              count: fullTimeCount,
              color: Colors.blue,
              icon: Icons.all_inclusive_rounded,
            ),
            _buildShiftMetricTile(
              title: 'Morning Shift',
              subtitle: '7:00 AM - 3:00 PM',
              count: morningCount,
              color: Colors.orange,
              icon: Icons.light_mode_rounded,
            ),
            _buildShiftMetricTile(
              title: 'Evening Shift',
              subtitle: '3:00 PM - 10:20 PM',
              count: eveningCount,
              color: Colors.indigo,
              icon: Icons.dark_mode_rounded,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildShiftMetricTile({
    required String title,
    required String subtitle,
    required int count,
    required Color color,
    required IconData icon,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppConstants.paddingMedium),
      padding: const EdgeInsets.all(AppConstants.paddingMedium),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppConstants.borderRadiusMedium),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(AppConstants.paddingSmall + 2),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          AppConstants.spaceM,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextStyles.bodyLarge.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: AppTextStyles.bodySmall,
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.border),
            ),
            child: Text(
              '$count Active',
              style: AppTextStyles.bodyMedium.copyWith(
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
