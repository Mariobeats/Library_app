import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_constants.dart';
import '../../core/theme/app_text_styles.dart';
import '../../providers/registration_provider.dart';
import '../../widgets/app_button.dart';
import '../../widgets/custom_appbar.dart';

class SeatStatusScreen extends StatefulWidget {
  final bool isSelectionMode;
  final String? initialShift;

  const SeatStatusScreen({
    Key? key,
    this.isSelectionMode = false,
    this.initialShift,
  }) : super(key: key);

  @override
  State<SeatStatusScreen> createState() => _SeatStatusScreenState();
}

class _SeatStatusScreenState extends State<SeatStatusScreen> {
  late String _selectedShift;
  String? _temporarySelectedSeat;

  static const List<String> _shifts = [
    'Full Time (7:00 AM - 10:20 PM)',
    'Morning (7:00 AM - 3:00 PM)',
    'Evening (3:00 PM - 10:20 PM)',
  ];

  @override
  void initState() {
    super.initState();
    // Default to initial shift or fallback to first shift
    if (widget.initialShift != null && widget.initialShift != 'Select Shift') {
      _selectedShift = widget.initialShift!;
    } else {
      _selectedShift = _shifts[0];
    }
  }

  @override
  Widget build(BuildContext context) {
    final regProvider = Provider.of<RegistrationProvider>(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(
        title: widget.isSelectionMode ? 'Choose Your Seat' : 'Seat Availability',
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Top Section - Filter & Indicators
            Container(
              padding: const EdgeInsets.all(AppConstants.paddingMedium),
              decoration: BoxDecoration(
                color: AppColors.surface,
                border: const Border(
                  bottom: BorderSide(color: AppColors.border),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Shift Dropdown Filter
                  Row(
                    children: [
                      const Icon(Icons.access_time_rounded, color: AppColors.primary, size: 20),
                      const SizedBox(width: 8),
                      Text(
                        'Shift Filter:',
                        style: AppTextStyles.labelStyle.copyWith(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(AppConstants.borderRadiusSmall),
                            border: Border.all(color: AppColors.border),
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              value: _shifts.contains(_selectedShift) ? _selectedShift : _shifts[0],
                              isExpanded: true,
                              items: _shifts.map((shift) {
                                return DropdownMenuItem<String>(
                                  value: shift,
                                  child: Text(shift, style: AppTextStyles.bodyMedium),
                                );
                              }).toList(),
                              onChanged: widget.isSelectionMode
                                  ? null // Prevent shift changing if in selection mode from registration
                                  : (val) {
                                      if (val != null) {
                                        setState(() {
                                          _selectedShift = val;
                                        });
                                      }
                                    },
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  // Color indicators
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildIndicator(AppColors.success, 'Available'),
                      _buildIndicator(AppColors.error, 'Occupied'),
                      if (widget.isSelectionMode)
                        _buildIndicator(AppColors.primary, 'Selected'),
                    ],
                  ),
                ],
              ),
            ),

            // Middle Section - Seats Grid
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.all(AppConstants.paddingMedium),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4, // 4 seats per row
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 1.1,
                ),
                itemCount: 80,
                itemBuilder: (context, index) {
                  final seatNumber = index + 1;
                  final seatLabel = 'RR-${seatNumber.toString().padLeft(2, '0')}';
                  final isOccupied = regProvider.isSeatOccupied(seatLabel, _selectedShift);
                  final isSelected = _temporarySelectedSeat == seatLabel;

                  Color cardColor;
                  Color textColor = Colors.white;
                  IconData? icon;

                  if (isOccupied) {
                    cardColor = AppColors.error;
                    icon = Icons.person_rounded;
                  } else if (isSelected) {
                    cardColor = AppColors.primary;
                    icon = Icons.check_circle_rounded;
                  } else {
                    cardColor = AppColors.success.withOpacity(0.08);
                    textColor = AppColors.success;
                  }

                  return InkWell(
                    onTap: isOccupied
                        ? () {
                            ScaffoldMessenger.of(context).clearSnackBars();
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Seat $seatLabel is occupied in this shift.'),
                                backgroundColor: AppColors.error,
                                duration: const Duration(seconds: 1),
                              ),
                            );
                          }
                        : () {
                            if (widget.isSelectionMode) {
                              setState(() {
                                _temporarySelectedSeat = seatLabel;
                              });
                            } else {
                              ScaffoldMessenger.of(context).clearSnackBars();
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('Seat $seatLabel is available in this shift.'),
                                  backgroundColor: AppColors.success,
                                  duration: const Duration(seconds: 1),
                                ),
                              );
                            }
                          },
                    borderRadius: BorderRadius.circular(AppConstants.borderRadiusSmall),
                    child: Container(
                      decoration: BoxDecoration(
                        color: isOccupied || isSelected ? cardColor : Colors.white,
                        borderRadius: BorderRadius.circular(AppConstants.borderRadiusSmall),
                        border: Border.all(
                          color: isOccupied || isSelected ? cardColor : AppColors.success.withOpacity(0.4),
                          width: 1.5,
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (icon != null) ...[
                            Icon(icon, color: Colors.white, size: 18),
                            const SizedBox(height: 2),
                          ],
                          Text(
                            seatLabel,
                            style: AppTextStyles.bodyMedium.copyWith(
                              fontWeight: FontWeight.bold,
                              color: isOccupied || isSelected ? textColor : AppColors.success,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            // Bottom Section - Confirm Selection Button
            if (widget.isSelectionMode)
              Container(
                padding: const EdgeInsets.all(AppConstants.paddingMedium),
                decoration: const BoxDecoration(
                  color: AppColors.surface,
                  border: Border(
                    top: BorderSide(color: AppColors.border),
                  ),
                ),
                child: AppButton(
                  text: _temporarySelectedSeat != null
                      ? 'Confirm Seat $_temporarySelectedSeat'
                      : 'Select a Seat',
                  icon: Icons.check_rounded,
                  onPressed: _temporarySelectedSeat != null
                      ? () {
                          Navigator.pop(context, _temporarySelectedSeat);
                        }
                      : null, // Disabled until a seat is selected
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildIndicator(Color color, String text) {
    return Row(
      children: [
        Container(
          width: 14,
          height: 14,
          decoration: BoxDecoration(
            color: color == AppColors.success ? color.withOpacity(0.08) : color,
            shape: BoxShape.circle,
            border: Border.all(
              color: color == AppColors.success ? color : color,
              width: color == AppColors.success ? 1.5 : 0,
            ),
          ),
        ),
        const SizedBox(width: 6),
        Text(
          text,
          style: AppTextStyles.bodySmall.copyWith(
            fontWeight: FontWeight.bold,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}
