import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/routes/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_constants.dart';
import '../../core/theme/app_text_styles.dart';
import '../../providers/registration_provider.dart';
import '../../widgets/custom_appbar.dart';
import 'widgets/address_field.dart';
import 'widgets/mobile_field.dart';
import 'widgets/name_field.dart';
import 'widgets/shift_dropdown.dart';
import 'widgets/submit_button.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({Key? key}) : super(key: key);

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _mobileController = TextEditingController();
  final _addressController = TextEditingController();
  String? _selectedShift = 'Select Shift';
  String? _selectedSeat;

  @override
  void dispose() {
    _nameController.dispose();
    _mobileController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final registrationProvider = Provider.of<RegistrationProvider>(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CustomAppBar(title: 'Library Registration'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstants.paddingLarge),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Join Radhe Radhe Self Study Centre',
                style: AppTextStyles.h2,
              ),
              const SizedBox(height: 8),
              Text(
                'Complete the form below with your accurate details. We will process your membership and confirm seat reservation.',
                style: AppTextStyles.bodyMedium,
              ),
              AppConstants.spaceXL,
              
              // Inputs
              NameField(controller: _nameController),
              AppConstants.spaceM,
              
              MobileField(controller: _mobileController),
              AppConstants.spaceM,
              
              AddressField(controller: _addressController),
              AppConstants.spaceM,
              
              ShiftDropdown(
                value: _selectedShift,
                onChanged: (val) {
                  setState(() {
                    _selectedShift = val;
                    _selectedSeat = null; // Clear selected seat on shift change
                  });
                },
              ),
              AppConstants.spaceM,
              
              // Seat Selector Field
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Select Library Seat',
                    style: AppTextStyles.labelStyle,
                  ),
                  const SizedBox(height: 6),
                  InkWell(
                    onTap: () async {
                      if (_selectedShift == null || _selectedShift == 'Select Shift') {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Please select a study shift first!'),
                            backgroundColor: AppColors.error,
                          ),
                        );
                        return;
                      }
                      
                      final selected = await Navigator.pushNamed(
                        context,
                        AppRoutes.seatStatus,
                        arguments: {
                          'isSelectionMode': true,
                          'initialShift': _selectedShift,
                        },
                      ) as String?;
                      
                      if (selected != null) {
                        setState(() {
                          _selectedSeat = selected;
                        });
                      }
                    },
                    borderRadius: BorderRadius.circular(AppConstants.borderRadiusSmall),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppConstants.paddingMedium,
                        vertical: 18,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(AppConstants.borderRadiusSmall),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.chair_rounded, color: AppColors.primary, size: 20),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              _selectedSeat != null
                                  ? 'Selected Seat: $_selectedSeat'
                                  : 'Tap to view and select seat',
                              style: AppTextStyles.bodyMedium.copyWith(
                                color: _selectedSeat != null
                                    ? AppColors.textPrimary
                                    : AppColors.textLight,
                                fontWeight: _selectedSeat != null ? FontWeight.bold : FontWeight.normal,
                              ),
                            ),
                          ),
                          const Icon(Icons.arrow_forward_ios_rounded, color: AppColors.textLight, size: 16),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              AppConstants.spaceXL,
              
              SubmitButton(
                isLoading: registrationProvider.isRegistering,
                onPressed: () async {
                  if (_formKey.currentState?.validate() ?? false) {
                    if (_selectedSeat == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Please select a library seat.'),
                          backgroundColor: AppColors.error,
                        ),
                      );
                      return;
                    }
                    final navigator = Navigator.of(context);
                    final success = await registrationProvider.registerStudent(
                      name: _nameController.text.trim(),
                      mobile: _mobileController.text.trim(),
                      address: _addressController.text.trim(),
                      shift: _selectedShift!,
                      seatNo: _selectedSeat!,
                    );
                    
                    if (success && mounted) {
                      navigator.pushReplacementNamed(
                        AppRoutes.registrationSuccess,
                      );
                    }
                  }
                },
              ),
              AppConstants.spaceXL,
            ],
          ),
        ),
      ),
    );
  }
}
