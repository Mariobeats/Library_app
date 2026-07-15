import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/validators.dart';

class ShiftDropdown extends StatelessWidget {
  final String? value;
  final ValueChanged<String?> onChanged;

  static const List<String> shifts = [
    'Select Shift',
    'Full Time (7:00 AM - 10:20 PM)',
    'Morning (7:00 AM - 3:00 PM)',
    'Evening (3:00 PM - 10:20 PM)',
  ];

  const ShiftDropdown({
    Key? key,
    required this.value,
    required this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Select Study Shift',
          style: AppTextStyles.labelStyle,
        ),
        const SizedBox(height: 6),
        DropdownButtonFormField<String>(
          value: value,
          items: shifts.map((shift) {
            final isPlaceholder = shift == 'Select Shift';
            return DropdownMenuItem<String>(
              value: shift,
              child: Text(
                shift,
                style: AppTextStyles.bodyMedium.copyWith(
                  color: isPlaceholder ? AppColors.textLight : AppColors.textPrimary,
                ),
              ),
            );
          }).toList(),
          onChanged: onChanged,
          validator: Validators.validateShift,
          decoration: const InputDecoration(
            prefixIcon: Icon(Icons.access_time_rounded, size: 20),
          ),
        ),
      ],
    );
  }
}
