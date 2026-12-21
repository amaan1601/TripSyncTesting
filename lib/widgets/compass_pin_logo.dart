import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Reusable branding widget displaying the compass-pin icon and TripSync title
class CompassPinLogo extends StatelessWidget {
  final double iconSize;
  final double fontSize;
  final bool showSubtitle;
  final Color? iconColor;
  final Color? textColor;

  const CompassPinLogo({
    super.key,
    this.iconSize = 36,
    this.fontSize = 24,
    this.showSubtitle = false,
    this.iconColor,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveIconColor = iconColor ?? AppColors.terracotta;
    final effectiveTextColor = textColor ?? AppColors.brownText;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(iconSize * 0.22),
              decoration: BoxDecoration(
                color: AppColors.paperBackground,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.borders, width: 1.5),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.brownText.withValues(alpha: 0.06),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Icon(
                    Icons.explore,
                    size: iconSize,
                    color: effectiveIconColor,
                  ),
                  Positioned(
                    top: iconSize * 0.15,
                    child: Icon(
                      Icons.location_on,
                      size: iconSize * 0.45,
                      color: AppColors.forestGreen,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: 'Trip',
                    style: TextStyle(
                      fontSize: fontSize,
                      fontWeight: FontWeight.w800,
                      color: effectiveTextColor,
                      letterSpacing: -0.5,
                    ),
                  ),
                  TextSpan(
                    text: 'Sync',
                    style: TextStyle(
                      fontSize: fontSize,
                      fontWeight: FontWeight.w800,
                      color: AppColors.terracotta,
                      letterSpacing: -0.5,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        if (showSubtitle) ...[
          const SizedBox(height: 6),
          Text(
            'Smart Travel Planning & Trip Coordination',
            style: TextStyle(
              fontSize: fontSize * 0.5,
              fontWeight: FontWeight.w500,
              color: AppColors.mutedText,
              letterSpacing: 0.2,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ],
    );
  }
}
