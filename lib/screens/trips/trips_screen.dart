import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../widgets/trip_card.dart';

/// Trips Management Screen
class TripsScreen extends StatefulWidget {
  const TripsScreen({super.key});

  @override
  State<TripsScreen> createState() => _TripsScreenState();
}

class _TripsScreenState extends State<TripsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _navigateToCreateTrip() {
    Navigator.of(context).pushNamed('/trips/create');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Trips'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_circle_outline, color: AppColors.terracotta),
            onPressed: _navigateToCreateTrip,
            tooltip: 'Create New Trip',
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          labelColor: AppColors.terracotta,
          unselectedLabelColor: AppColors.mutedText,
          indicatorColor: AppColors.terracotta,
          indicatorWeight: 3,
          tabs: const [
            Tab(text: 'Upcoming'),
            Tab(text: 'Completed'),
            Tab(text: 'All Trips'),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _navigateToCreateTrip,
        backgroundColor: AppColors.terracotta,
        foregroundColor: AppColors.white,
        icon: const Icon(Icons.add),
        label: const Text(
          'Create Trip',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // Upcoming Trips Tab
          ListView(
            padding: const EdgeInsets.only(left: 20, right: 20, top: 20, bottom: 80),
            children: [
              TripCard(
                title: 'Kyoto Autumn Explorer',
                destination: 'Kyoto, Japan',
                dateRange: 'Oct 12 - Oct 20, 2026',
                status: 'Upcoming',
                memberCount: 4,
                bannerColor: AppColors.forestGreen,
                categoryIcon: Icons.temple_buddhist,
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
              ),
            ],
          ),

          // Completed Trips Tab
          ListView(
            padding: const EdgeInsets.only(left: 20, right: 20, top: 20, bottom: 80),
            children: [
              TripCard(
                title: 'Banff National Park Hiking',
                destination: 'Alberta, Canada',
                dateRange: 'Aug 10 - Aug 17, 2026',
                status: 'Completed',
                memberCount: 3,
                bannerColor: AppColors.sand,
                categoryIcon: Icons.hiking,
              ),
            ],
          ),

          // All Trips Tab
          ListView(
            padding: const EdgeInsets.only(left: 20, right: 20, top: 20, bottom: 80),
            children: [
              TripCard(
                title: 'Kyoto Autumn Explorer',
                destination: 'Kyoto, Japan',
                dateRange: 'Oct 12 - Oct 20, 2026',
                status: 'Upcoming',
                memberCount: 4,
                bannerColor: AppColors.forestGreen,
                categoryIcon: Icons.temple_buddhist,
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
              ),
              const SizedBox(height: 14),
              TripCard(
                title: 'Banff National Park Hiking',
                destination: 'Alberta, Canada',
                dateRange: 'Aug 10 - Aug 17, 2026',
                status: 'Completed',
                memberCount: 3,
                bannerColor: AppColors.sand,
                categoryIcon: Icons.hiking,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
