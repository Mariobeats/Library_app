import 'package:flutter/material.dart';
import '../../../../core/utils/validators.dart';
import '../../../../widgets/app_textfield.dart';

class AddressField extends StatelessWidget {
  final TextEditingController controller;

  const AddressField({
    Key? key,
    required this.controller,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppTextField(
      label: 'Permanent/Local Address',
      hintText: 'Enter your flat/street, locality, city',
      controller: controller,
      keyboardType: TextInputType.streetAddress,
      prefixIcon: Icons.home_work_outlined,
      validator: Validators.validateAddress,
    );
  }
}
