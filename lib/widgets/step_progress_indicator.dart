import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Step Progress Indicator widget for Trip Creation workflow
class StepProgressIndicator extends StatelessWidget {
  final int currentStep; // 1 to 4

  static const List<String> _stepLabels = [
    'Details',
    'Travellers',
    'Itinerary',
    'Review',
  ];

  const StepProgressIndicator({
    super.key,
    required this.currentStep,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Column(
        children: [
          Row(
            children: List.generate(4, (index) {
              final stepNumber = index + 1;
              final isCompleted = stepNumber < currentStep;
              final isCurrent = stepNumber == currentStep;

              return Expanded(
                child: Row(
                  children: [
                    // Step Circle
                    Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: isCompleted
                            ? AppColors.forestGreen
                            : (isCurrent
                                ? AppColors.terracotta
                                : AppColors.paperBackground),
                        border: Border.all(
                          color: isCompleted
                              ? AppColors.forestGreen
                              : (isCurrent
                                  ? AppColors.terracotta
                                  : AppColors.borders),
                          width: 2,
                        ),
                      ),
                      child: Center(
                        child: isCompleted
                            ? const Icon(
                                Icons.check,
                                size: 16,
                                color: AppColors.white,
                              )
                            : Text(
                                '$stepNumber',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: isCurrent
                                      ? AppColors.white
                                      : AppColors.mutedText,
                                ),
                              ),
                      ),
                    ),

                    // Connecting Line (if not last step)
                    if (index < 3)
                      Expanded(
                        child: Container(
                          height: 2,
                          color: stepNumber < currentStep
                              ? AppColors.forestGreen
                              : AppColors.borders,
                        ),
                      ),
                  ],
                ),
              );
            }),
          ),
          const SizedBox(height: 6),

          // Step Labels Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(4, (index) {
              final stepNumber = index + 1;
              final isCurrent = stepNumber == currentStep;
              final isCompleted = stepNumber < currentStep;

              return SizedBox(
                width: 70,
                child: Text(
                  _stepLabels[index],
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: isCurrent || isCompleted
                        ? FontWeight.bold
                        : FontWeight.normal,
                    color: isCurrent
                        ? AppColors.terracotta
                        : (isCompleted
                            ? AppColors.forestGreen
                            : AppColors.mutedText),
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}
