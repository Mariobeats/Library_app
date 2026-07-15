import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_constants.dart';
import '../../core/theme/app_text_styles.dart';
import '../../services/email_service.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_textfield.dart';
import '../../widgets/custom_appbar.dart';

class EmailScreen extends StatefulWidget {
  const EmailScreen({Key? key}) : super(key: key);

  @override
  State<EmailScreen> createState() => _EmailScreenState();
}

class _EmailScreenState extends State<EmailScreen> {
  final _formKey = GlobalKey<FormState>();
  final _subjectController = TextEditingController();
  final _bodyController = TextEditingController();

  static const String adminEmail = 'radheradheselfstudycentre@gmail.com';

  @override
  void dispose() {
    _subjectController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CustomAppBar(title: 'Email Support'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstants.paddingLarge),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Send Us a Query',
                style: AppTextStyles.h2,
              ),
              const SizedBox(height: 8),
              Text(
                'Draft your concern below, and we will get back to you via email as soon as possible.',
                style: AppTextStyles.bodyMedium,
              ),
              AppConstants.spaceL,
              
              // Recipient Read-Only
              AppTextField(
                label: 'To (Library Support)',
                hintText: adminEmail,
                obscureText: false,
                keyboardType: TextInputType.text,
                prefixIcon: Icons.email_outlined,
                controller: TextEditingController(text: adminEmail),
                // read-only simulation by validator returning null and passing custom keyboardType
                validator: null,
              ),
              AppConstants.spaceM,
              
              // Subject Input
              AppTextField(
                label: 'Subject',
                hintText: 'e.g., Seat Booking Query / Fee Details',
                controller: _subjectController,
                prefixIcon: Icons.subject_rounded,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter a subject';
                  }
                  return null;
                },
              ),
              AppConstants.spaceM,
              
              // Body Input
              Text(
                'Message Body',
                style: AppTextStyles.labelStyle,
              ),
              const SizedBox(height: 6),
              TextFormField(
                controller: _bodyController,
                maxLines: 8,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please write your message';
                  }
                  return null;
                },
                decoration: const InputDecoration(
                  hintText: 'Type your detailed queries or feedback here...',
                ),
              ),
              AppConstants.spaceXL,
              
              AppButton(
                text: 'Draft Email',
                icon: Icons.send_rounded,
                onPressed: () async {
                  if (_formKey.currentState?.validate() ?? false) {
                    final scaffoldMessenger = ScaffoldMessenger.of(context);
                    final success = await EmailService.sendEmail(
                      recipient: adminEmail,
                      subject: _subjectController.text,
                      body: _bodyController.text,
                    );
                    if (!success && mounted) {
                      scaffoldMessenger.showSnackBar(
                        const SnackBar(
                          content: Text('Could not open your email application.'),
                          backgroundColor: AppColors.error,
                        ),
                      );
                    }
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
