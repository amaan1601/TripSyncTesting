import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../widgets/compass_pin_logo.dart';
import '../../widgets/primary_button.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/avatar_illustration.dart';

/// Home Dashboard Screen
class HomeScreen extends StatefulWidget {
  final Function(int index)? onNavigateTab;

  const HomeScreen({
    super.key,
    this.onNavigateTab,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();

  // Placeholder list for backend integration in a later phase
  final List<dynamic> _upcomingTrips = [];
  final List<dynamic> _recentTrips = [];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _navigateToCreateTrip() {
    Navigator.of(context).pushNamed('/trips/create');
  }

  @override
  Widget build(BuildContext context) {
    final bool hasTrips = _upcomingTrips.isNotEmpty || _recentTrips.isNotEmpty;

    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          color: AppColors.terracotta,
          backgroundColor: AppColors.paperBackground,
          onRefresh: () async {
            await Future.delayed(const Duration(milliseconds: 600));
          },
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top Header Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const CompassPinLogo(
                      iconSize: 32,
                      fontSize: 22,
                    ),
                    GestureDetector(
                      onTap: () {
                        if (widget.onNavigateTab != null) {
                          widget.onNavigateTab!(3); // Profile tab
                        }
                      },
                      child: const AvatarIllustration(
                        avatarId: 0,
                        radius: 20,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // Welcome Banner Heading
                const Text(
                  'Where will you go next?',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w800,
                    color: AppColors.brownText,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Explore destinations, organize plans & travel together.',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.mutedText,
                  ),
                ),
                const SizedBox(height: 18),

                // Destination Search Field
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _searchController,
                        decoration: InputDecoration(
                          hintText: 'Search destinations, trips, places...',
                          prefixIcon: const Icon(Icons.search, color: AppColors.mutedText),
                          suffixIcon: _searchController.text.isNotEmpty
                              ? IconButton(
                                  icon: const Icon(Icons.clear, size: 18),
                                  onPressed: () {
                                    _searchController.clear();
                                    setState(() {});
                                  },
                                )
                              : null,
                        ),
                        onChanged: (val) {
                          setState(() {});
                        },
                      ),
                    ),
                    const SizedBox(width: 10),
                    Container(
                      height: 50,
                      width: 50,
                      decoration: BoxDecoration(
                        color: AppColors.paperBackground,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.borders),
                      ),
                      child: IconButton(
                        icon: const Icon(Icons.tune, color: AppColors.brownText),
                        onPressed: () {
                          if (widget.onNavigateTab != null) {
                            widget.onNavigateTab!(2); // Explore tab
                          }
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 22),

                // Terracotta Create New Trip Button
                PrimaryButton(
                  text: 'Create New Trip',
                  icon: Icons.add_circle_outline,
                  backgroundColor: AppColors.terracotta,
                  onPressed: _navigateToCreateTrip,
                ),
                const SizedBox(height: 28),

                // Upcoming Trips Section Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Upcoming Trips',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.brownText,
                      ),
                    ),
                    if (hasTrips)
                      TextButton(
                        onPressed: () {
                          if (widget.onNavigateTab != null) {
                            widget.onNavigateTab!(1); // Trips tab
                          }
                        },
                        child: const Text('View All'),
                      ),
                  ],
                ),
                const SizedBox(height: 10),

                // Clean Empty State when no trips exist
                if (!hasTrips) ...[
                  EmptyState(
                    icon: Icons.card_travel_outlined,
                    title: 'No Active Trips Yet',
                    message:
                        'Ready to explore? Create your first trip itinerary and invite travel companions.',
                    buttonText: 'Plan First Trip',
                    onButtonPressed: _navigateToCreateTrip,
                  ),
                  const SizedBox(height: 24),

                  // Recent Explorations Section Header
                  const Text(
                    'Recent Explorations',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.brownText,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColors.paperBackground,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.borders),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: const BoxDecoration(
                            color: AppColors.creamBackground,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.history_outlined,
                            color: AppColors.mutedText,
                            size: 24,
                          ),
                        ),
                        const SizedBox(width: 14),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'No Recent Trips',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.brownText,
                                ),
                              ),
                              SizedBox(height: 2),
                              Text(
                                'Completed trips will appear here.',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: AppColors.mutedText,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
