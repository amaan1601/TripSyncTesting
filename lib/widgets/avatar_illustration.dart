import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Predefined illustrated avatar definition
class AvatarData {
  final int id;
  final String name;
  final IconData icon;
  final Color backgroundColor;
  final Color iconColor;

  const AvatarData({
    required this.id,
    required this.name,
    required this.icon,
    required this.backgroundColor,
    required this.iconColor,
  });
}

/// Helper & Reusable Widget for Predefined Illustrated Character Avatars
class AvatarIllustration extends StatelessWidget {
  final int avatarId;
  final double radius;
  final bool showBorder;

  const AvatarIllustration({
    super.key,
    required this.avatarId,
    this.radius = 28,
    this.showBorder = false,
  });

  static const List<AvatarData> avatars = [
    AvatarData(
      id: 0,
      name: 'Explorer',
      icon: Icons.explore_outlined,
      backgroundColor: AppColors.terracotta,
      iconColor: AppColors.white,
    ),
    AvatarData(
      id: 1,
      name: 'Hiker',
      icon: Icons.hiking_outlined,
      backgroundColor: AppColors.forestGreen,
      iconColor: AppColors.white,
    ),
    AvatarData(
      id: 2,
      name: 'Traveler',
      icon: Icons.flight_takeoff_outlined,
      backgroundColor: AppColors.oliveGreen,
      iconColor: AppColors.white,
    ),
    AvatarData(
      id: 3,
      name: 'Sailor',
      icon: Icons.sailing_outlined,
      backgroundColor: AppColors.sand,
      iconColor: AppColors.brownText,
    ),
    AvatarData(
      id: 4,
      name: 'Ranger',
      icon: Icons.forest_outlined,
      backgroundColor: AppColors.brownText,
      iconColor: AppColors.white,
    ),
    AvatarData(
      id: 5,
      name: 'Nomad',
      icon: Icons.map_outlined,
      backgroundColor: AppColors.creamBackground,
      iconColor: AppColors.terracotta,
    ),
  ];

  static AvatarData getAvatar(int id) {
    if (id < 0 || id >= avatars.length) {
      return avatars[0];
    }
    return avatars[id];
  }

  @override
  Widget build(BuildContext context) {
    final avatar = getAvatar(avatarId);

    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: showBorder
            ? Border.all(color: AppColors.borders, width: 2)
            : null,
      ),
      child: CircleAvatar(
        radius: radius,
        backgroundColor: avatar.backgroundColor,
        child: Icon(
          avatar.icon,
          size: radius * 1.0,
          color: avatar.iconColor,
        ),
      ),
    );
  }
}
