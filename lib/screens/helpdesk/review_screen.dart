import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_constants.dart';
import '../../core/theme/app_text_styles.dart';
import '../../providers/helpdesk_provider.dart';
import '../../services/review_service.dart';
import '../../widgets/app_button.dart';
import '../../widgets/custom_appbar.dart';

class ReviewScreen extends StatefulWidget {
  const ReviewScreen({Key? key}) : super(key: key);

  @override
  State<ReviewScreen> createState() => _ReviewScreenState();
}

class _ReviewScreenState extends State<ReviewScreen> {
  final _formKey = GlobalKey<FormState>();
  final _feedbackController = TextEditingController();
  bool _isSubmitting = false;

  @override
  void dispose() {
    _feedbackController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final helpDeskProvider = Provider.of<HelpDeskProvider>(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CustomAppBar(title: 'Submit Review'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstants.paddingLarge),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Rate Your Experience',
                style: AppTextStyles.h2,
              ),
              const SizedBox(height: 8),
              Text(
                'We continuously improve based on your feedback. Tell us how your experience has been at Radhe Radhe Self Study Centre.',
                style: AppTextStyles.bodyMedium,
              ),
              AppConstants.spaceXL,
              
              // Stars Rating Row
              Center(
                child: Column(
                  children: [
                    Text(
                      helpDeskProvider.rating.toString(),
                      style: AppTextStyles.h1.copyWith(
                        fontSize: 48,
                        color: AppColors.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(5, (index) {
                        final starValue = index + 1.0;
                        final isSelected = helpDeskProvider.rating >= starValue;
                        return IconButton(
                          iconSize: 40,
                          icon: Icon(
                            isSelected ? Icons.star_rounded : Icons.star_border_rounded,
                            color: isSelected ? Colors.amber : AppColors.textLight,
                          ),
                          onPressed: () {
                            helpDeskProvider.setRating(starValue);
                          },
                        );
                      }),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _getRatingText(helpDeskProvider.rating),
                      style: AppTextStyles.bodyLarge.copyWith(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
              AppConstants.spaceXL,
              
              // Feedback Comments Box
              Text(
                'Suggestions / Feedback',
                style: AppTextStyles.labelStyle,
              ),
              const SizedBox(height: 6),
              TextFormField(
                controller: _feedbackController,
                maxLines: 5,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter your comments';
                  }
                  return null;
                },
                decoration: const InputDecoration(
                  hintText: 'Tell us how we can make your study experience better...',
                ),
              ),
              AppConstants.spaceXL,
              
              AppButton(
                text: 'Submit Feedback',
                isLoading: _isSubmitting,
                onPressed: () async {
                  if (_formKey.currentState?.validate() ?? false) {
                    final scaffoldMessenger = ScaffoldMessenger.of(context);
                    final navigator = Navigator.of(context);
                    
                    setState(() {
                      _isSubmitting = true;
                    });
                    
                    final success = await ReviewService.submitReview(
                      rating: helpDeskProvider.rating,
                      reviewText: _feedbackController.text,
                    );
                    
                    setState(() {
                      _isSubmitting = false;
                    });

                    if (success && mounted) {
                      scaffoldMessenger.showSnackBar(
                        const SnackBar(
                          content: Text('Feedback submitted successfully! Thank you.'),
                          backgroundColor: AppColors.success,
                        ),
                      );
                      _feedbackController.clear();
                      helpDeskProvider.setRating(5.0);
                      navigator.pop();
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

  String _getRatingText(double rating) {
    if (rating >= 5.0) return 'Excellent Study Environment!';
    if (rating >= 4.0) return 'Good Facilities';
    if (rating >= 3.0) return 'Satisfactory';
    if (rating >= 2.0) return 'Needs Improvement';
    return 'Unsatisfactory';
  }
}
