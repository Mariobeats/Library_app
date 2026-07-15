import 'package:flutter/material.dart';
import '../../../../core/utils/validators.dart';
import '../../../../widgets/app_textfield.dart';

class MobileField extends StatelessWidget {
  final TextEditingController controller;

  const MobileField({
    Key? key,
    required this.controller,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppTextField(
      label: 'Mobile Number',
      hintText: 'Enter 10-digit mobile number',
      controller: controller,
      keyboardType: TextInputType.phone,
      prefixIcon: Icons.phone_android_rounded,
      validator: Validators.validateMobile,
    );
  }
}
