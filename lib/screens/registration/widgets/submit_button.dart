import 'package:flutter/material.dart';
import '../../../../widgets/app_button.dart';

class SubmitButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final bool isLoading;

  const SubmitButton({
    Key? key,
    required this.onPressed,
    this.isLoading = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppButton(
      text: 'Submit Application',
      icon: Icons.how_to_reg_rounded,
      onPressed: onPressed,
      isLoading: isLoading,
    );
  }
}
