import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Reusable Map Placeholder box for TripSync forms
class MapPlaceholder extends StatelessWidget {
  final String? destinationName;
  final double height;

  const MapPlaceholder({
    super.key,
    this.destinationName,
    this.height = 125.0,
  });

  @override
  Widget build(BuildContext context) {
    final bool hasDestination =
        destinationName != null && destinationName!.trim().isNotEmpty;

    return Container(
      width: double.infinity,
      height: height,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.sand.withValues(alpha: 0.25),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.borders, width: 1.2),
      ),
      child: Stack(
        children: [
          // Background decorative compass outline
          Positioned(
            right: -10,
            bottom: -15,
            child: Icon(
              Icons.map_outlined,
              size: 90,
              color: AppColors.oliveGreen.withValues(alpha: 0.12),
            ),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: AppColors.paperBackground,
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.borders),
                    ),
                    child: const Icon(
                      Icons.location_on,
                      size: 18,
                      color: AppColors.terracotta,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    hasDestination
                        ? destinationName!
                        : 'Map preview',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: hasDestination
                          ? AppColors.brownText
                          : AppColors.brownText.withValues(alpha: 0.8),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                decoration: BoxDecoration(
                  color: AppColors.paperBackground.withValues(alpha: 0.8),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.borders.withValues(alpha: 0.6)),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.info_outline,
                      size: 12,
                      color: AppColors.mutedText,
                    ),
                    SizedBox(width: 4),
                    Text(
                      'Map integration coming soon',
                      style: TextStyle(
                        fontSize: 11,
                        color: AppColors.mutedText,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
