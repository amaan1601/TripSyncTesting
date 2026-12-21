import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../widgets/compass_pin_logo.dart';
import '../../widgets/primary_button.dart';
import '../../widgets/trip_card.dart';
import '../../widgets/empty_state.dart';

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
  bool _showEmptyState = false;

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
                    Row(
                      children: [
                        IconButton(
                          icon: Icon(
                            _showEmptyState
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                            color: AppColors.mutedText,
                          ),
                          tooltip: 'Toggle Empty State Demo',
                          onPressed: () {
                            setState(() {
                              _showEmptyState = !_showEmptyState;
                            });
                          },
                        ),
                        GestureDetector(
                          onTap: () {
                            if (widget.onNavigateTab != null) {
                              widget.onNavigateTab!(3); // Profile tab
                            }
                          },
                          child: const CircleAvatar(
                            radius: 20,
                            backgroundColor: AppColors.sand,
                            child: Text(
                              'AM',
                              style: TextStyle(
                                color: AppColors.brownText,
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ),
                      ],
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
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Filter settings (Prototype)'),
                              behavior: SnackBarBehavior.floating,
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 22),

                // Featured Forest Green Hero Card
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppColors.forestGreen,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.forestGreen.withValues(alpha: 0.25),
                        blurRadius: 14,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Stack(
                    children: [
                      Positioned(
                        right: -20,
                        bottom: -20,
                        child: Icon(
                          Icons.map_outlined,
                          size: 140,
                          color: AppColors.white.withValues(alpha: 0.08),
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: AppColors.oliveGreen,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.explore_outlined,
                                    size: 14, color: AppColors.white),
                                SizedBox(width: 4),
                                Text(
                                  'FEATURED EXPEDITION',
                                  style: TextStyle(
                                    color: AppColors.white,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'Plan Your Next Group Adventure',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: AppColors.white,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Coordinate itineraries, track expenses, and sync schedules effortlessly with your team.',
                            style: TextStyle(
                              fontSize: 13,
                              color: AppColors.white.withValues(alpha: 0.85),
                              height: 1.3,
                            ),
                          ),
                          const SizedBox(height: 16),
                          SizedBox(
                            width: 180,
                            child: ElevatedButton.icon(
                              onPressed: () {
                                if (widget.onNavigateTab != null) {
                                  widget.onNavigateTab!(2); // Explore tab
                                }
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.terracotta,
                                foregroundColor: AppColors.white,
                                elevation: 0,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 16, vertical: 10),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              icon: const Icon(Icons.compass_calibration, size: 18),
                              label: const Text(
                                'Explore Guides',
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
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

                // Content Area (Cards or Empty State)
                if (_showEmptyState)
                  EmptyState(
                    icon: Icons.card_travel_outlined,
                    title: 'No Active Trips Yet',
                    message:
                        'Ready to explore? Create your first trip itinerary and invite travel companions.',
                    buttonText: 'Plan First Trip',
                    onButtonPressed: _navigateToCreateTrip,
                  )
                else ...[
                  TripCard(
                    title: 'Kyoto Autumn Explorer',
                    destination: 'Kyoto, Japan',
                    dateRange: 'Oct 12 - Oct 20, 2026',
                    status: 'Upcoming',
                    memberCount: 4,
                    bannerColor: AppColors.forestGreen,
                    categoryIcon: Icons.temple_buddhist,
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Opening Kyoto Autumn Explorer (Prototype)'),
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 14),
                  TripCard(
                    title: 'Amalfi Coast Retreat',
                    destination: 'Positano & Amalfi, Italy',
                    dateRange: 'Nov 02 - Nov 09, 2026',
                    status: 'Upcoming',
                    memberCount: 2,
                    bannerColor: AppColors.oliveGreen,
                    categoryIcon: Icons.sailing,
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Opening Amalfi Coast Retreat (Prototype)'),
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 24),

                  // Recent Explorations Section
                  const Text(
                    'Recent Explorations',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.brownText,
                    ),
                  ),
                  const SizedBox(height: 10),
                  TripCard(
                    title: 'Banff National Park Hiking',
                    destination: 'Alberta, Canada',
                    dateRange: 'Aug 10 - Aug 17, 2026',
                    status: 'Completed',
                    memberCount: 3,
                    bannerColor: AppColors.sand,
                    categoryIcon: Icons.hiking,
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Opening Banff Expedition (Prototype)'),
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                    },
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
