import 'package:flutter/material.dart';
import '../../../../core/utils/validators.dart';
import '../../../../widgets/app_textfield.dart';

class NameField extends StatelessWidget {
  final TextEditingController controller;

  const NameField({
    Key? key,
    required this.controller,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppTextField(
      label: 'Student Full Name',
      hintText: 'Enter your first and last name',
      controller: controller,
      keyboardType: TextInputType.name,
      prefixIcon: Icons.person_outline_rounded,
      validator: Validators.validateName,
    );
  }
}
