import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_constants.dart';
import '../core/theme/app_text_styles.dart';

class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final IconData? icon;
  final bool isOutline;

  const AppButton({
    Key? key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
    this.icon,
    this.isOutline = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final style = ElevatedButton.styleFrom(
      backgroundColor: isOutline ? Colors.transparent : AppColors.primary,
      foregroundColor: isOutline ? AppColors.primary : Colors.white,
      elevation: 0,
      side: isOutline ? const BorderSide(color: AppColors.primary, width: 1.5) : null,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.borderRadiusMedium),
      ),
    );

    return SizedBox(
      height: AppConstants.buttonHeight,
      child: ElevatedButton(
        style: style,
        onPressed: (isLoading || onPressed == null) ? null : onPressed,
        child: isLoading
            ? const SizedBox(
                height: 24,
                width: 24,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (icon != null) ...[
                    Icon(icon, size: 20),
                    AppConstants.spaceS,
                  ],
                  Text(
                    text,
                    style: AppTextStyles.buttonText.copyWith(
                      color: isOutline ? AppColors.primary : Colors.white,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
