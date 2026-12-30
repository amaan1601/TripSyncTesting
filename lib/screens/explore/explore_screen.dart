import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

/// Explore & Place Discovery Screen (Prepared for Google Maps Places)
class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final TextEditingController _searchController = TextEditingController();
  String? _selectedPlace;

  // Placeholder place search results prepared for Google Maps Places API
  final List<String> _samplePlaces = [
    'Kyoto, Japan',
    'Amalfi Coast, Italy',
    'Banff National Park, Canada',
    'Santorini, Greece',
    'Paris, France',
    'Tokyo, Japan',
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final query = _searchController.text.trim().toLowerCase();
    final results = query.isEmpty
        ? _samplePlaces
        : _samplePlaces
            .where((place) => place.toLowerCase().contains(query))
            .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Explore Places'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Simple Place Search Input
              TextField(
                controller: _searchController,
                onChanged: (val) {
                  setState(() {});
                },
                decoration: InputDecoration(
                  hintText: 'Search city, landmark, or place...',
                  prefixIcon: const Icon(Icons.search, color: AppColors.mutedText),
                  suffixIcon: _searchController.text.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear, size: 18),
                          onPressed: () {
                            _searchController.clear();
                            setState(() {
                              _selectedPlace = null;
                            });
                          },
                        )
                      : null,
                  filled: true,
                  fillColor: AppColors.paperBackground,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(color: AppColors.borders),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              const Text(
                'Places & Locations',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.brownText,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Search places to add directly to your trip itinerary.',
                style: TextStyle(
                  fontSize: 12,
                  color: AppColors.mutedText,
                ),
              ),
              const SizedBox(height: 14),

              // Search Results List
              Expanded(
                child: results.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(
                              Icons.location_off_outlined,
                              size: 44,
                              color: AppColors.mutedText,
                            ),
                            const SizedBox(height: 12),
                            Text(
                              'No places found for "${_searchController.text}"',
                              style: const TextStyle(
                                fontSize: 14,
                                color: AppColors.brownText,
                              ),
                            ),
                          ],
                        ),
                      )
                    : ListView.separated(
                        itemCount: results.length,
                        separatorBuilder: (context, index) =>
                            const SizedBox(height: 10),
                        itemBuilder: (context, index) {
                          final place = results[index];
                          final isSelected = _selectedPlace == place;

                          return Container(
                            decoration: BoxDecoration(
                              color: AppColors.paperBackground,
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                color: isSelected
                                    ? AppColors.terracotta
                                    : AppColors.borders,
                                width: isSelected ? 1.5 : 1.0,
                              ),
                            ),
                            child: ListTile(
                              leading: Container(
                                padding: const EdgeInsets.all(8),
                                decoration: const BoxDecoration(
                                  color: AppColors.creamBackground,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.place_outlined,
                                  color: AppColors.terracotta,
                                  size: 20,
                                ),
                              ),
                              title: Text(
                                place,
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.brownText,
                                ),
                              ),
                              subtitle: const Text(
                                'Prepared for Google Maps Places API',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: AppColors.mutedText,
                                ),
                              ),
                              trailing: ElevatedButton.icon(
                                onPressed: () {
                                  setState(() {
                                    _selectedPlace = place;
                                  });
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        'Selected "$place" (Add to Itinerary placeholder)',
                                      ),
                                      backgroundColor: AppColors.forestGreen,
                                      behavior: SnackBarBehavior.floating,
                                    ),
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: isSelected
                                      ? AppColors.forestGreen
                                      : AppColors.terracotta,
                                  foregroundColor: AppColors.white,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 6),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                icon: Icon(
                                  isSelected ? Icons.check : Icons.add,
                                  size: 14,
                                ),
                                label: Text(
                                  isSelected ? 'Selected' : 'Add to Trip',
                                  style: const TextStyle(fontSize: 11),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
