import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../widgets/empty_state.dart';

/// Trips Management Screen (Prepared for Supabase trips query)
class TripsScreen extends StatefulWidget {
  const TripsScreen({super.key});

  @override
  State<TripsScreen> createState() => _TripsScreenState();
}

class _TripsScreenState extends State<TripsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // Prepared for trips loaded from Supabase in a later phase
  final List<dynamic> _upcomingTrips = [];
  final List<dynamic> _completedTrips = [];
  final List<dynamic> _allTrips = [];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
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
          _buildTripsList(_upcomingTrips, 'No Upcoming Trips',
              'Plan a new trip and invite travel companions.'),

          // Completed Trips Tab
          _buildTripsList(_completedTrips, 'No Completed Trips',
              'Past travel itineraries will be archived here.'),

          // All Trips Tab
          _buildTripsList(_allTrips, 'No Trips Found',
              'Start your journey by creating your first trip.'),
        ],
      ),
    );
  }

  Widget _buildTripsList(List<dynamic> trips, String emptyTitle, String emptyMessage) {
    if (trips.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: EmptyState(
            icon: Icons.luggage_outlined,
            title: emptyTitle,
            message: emptyMessage,
            buttonText: 'Create Trip',
            onButtonPressed: _navigateToCreateTrip,
          ),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.only(left: 20, right: 20, top: 20, bottom: 80),
      itemCount: trips.length,
      itemBuilder: (context, index) {
        // Render trip cards when real trips are retrieved from Supabase
        return const SizedBox.shrink();
      },
    );
  }
}
