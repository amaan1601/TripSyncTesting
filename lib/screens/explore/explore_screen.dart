import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

/// Explore & Destination Discovery Screen
class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  String _selectedCategory = 'All';

  final List<String> _categories = [
    'All',
    'Mountains',
    'Beaches',
    'Historic',
    'Nature',
    'Culinary',
  ];

  final List<Map<String, dynamic>> _destinations = [
    {
      'title': 'Kyoto, Japan',
      'category': 'Historic',
      'tag': 'Popular Spot',
      'rating': '4.9',
      'imageIcon': Icons.temple_buddhist,
      'color': AppColors.forestGreen,
      'description':
          'Ancient temples, sublime zen gardens, and vibrant autumn foliage.',
    },
    {
      'title': 'Amalfi Coast, Italy',
      'category': 'Beaches',
      'tag': 'Coastal Getaway',
      'rating': '4.8',
      'imageIcon': Icons.sailing,
      'color': AppColors.terracotta,
      'description':
          'Pastel-colored cliffside villages, azure waters, and Mediterranean dining.',
    },
    {
      'title': 'Banff, Canada',
      'category': 'Mountains',
      'tag': 'Alpine Adventure',
      'rating': '4.9',
      'imageIcon': Icons.landscape,
      'color': AppColors.oliveGreen,
      'description':
          'Turquoise glacial lakes, dramatic Rocky Mountain peaks, and abundant wildlife.',
    },
    {
      'title': 'Santorini, Greece',
      'category': 'Beaches',
      'tag': 'Romantic Escape',
      'rating': '4.7',
      'imageIcon': Icons.beach_access,
      'color': AppColors.sand,
      'description':
          'Iconic whitewashed architecture, volcanic beaches, and legendary sunsets.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final filteredDestinations = _selectedCategory == 'All'
        ? _destinations
        : _destinations
            .where((d) => d['category'] == _selectedCategory)
            .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Explore Destinations'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Search Input
              TextField(
                decoration: InputDecoration(
                  hintText: 'Search city, country, or attraction...',
                  prefixIcon: const Icon(Icons.search, color: AppColors.mutedText),
                  suffixIcon: const Icon(Icons.tune, color: AppColors.brownText),
                  filled: true,
                  fillColor: AppColors.paperBackground,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(color: AppColors.borders),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Category Filter Chips
              SizedBox(
                height: 38,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: _categories.length,
                  separatorBuilder: (context, index) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final cat = _categories[index];
                    final isSelected = cat == _selectedCategory;
                    return ChoiceChip(
                      label: Text(cat),
                      selected: isSelected,
                      selectedColor: AppColors.terracotta,
                      backgroundColor: AppColors.paperBackground,
                      labelStyle: TextStyle(
                        color: isSelected ? AppColors.white : AppColors.brownText,
                        fontWeight:
                            isSelected ? FontWeight.bold : FontWeight.normal,
                        fontSize: 13,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                        side: BorderSide(
                          color: isSelected
                              ? AppColors.terracotta
                              : AppColors.borders,
                        ),
                      ),
                      onSelected: (selected) {
                        setState(() {
                          _selectedCategory = cat;
                        });
                      },
                    );
                  },
                ),
              ),
              const SizedBox(height: 22),

              const Text(
                'Top Travel Destinations',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.brownText,
                ),
              ),
              const SizedBox(height: 12),

              // Destination Cards Grid / List
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: filteredDestinations.length,
                separatorBuilder: (context, index) => const SizedBox(height: 14),
                itemBuilder: (context, index) {
                  final dest = filteredDestinations[index];
                  return Card(
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Exploring ${dest['title']} (Prototype)'),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      },
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 120,
                            width: double.infinity,
                            color: dest['color'] as Color,
                            child: Stack(
                              children: [
                                Center(
                                  child: Icon(
                                    dest['imageIcon'] as IconData,
                                    size: 64,
                                    color: AppColors.white.withValues(alpha: 0.3),
                                  ),
                                ),
                                Positioned(
                                  top: 12,
                                  left: 12,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: AppColors.brownText.withValues(alpha: 0.75),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Text(
                                      dest['tag'] as String,
                                      style: const TextStyle(
                                        color: AppColors.white,
                                        fontSize: 11,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ),
                                Positioned(
                                  top: 12,
                                  right: 12,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: AppColors.paperBackground,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Row(
                                      children: [
                                        const Icon(
                                          Icons.star,
                                          size: 14,
                                          color: AppColors.warningAmber,
                                        ),
                                        const SizedBox(width: 4),
                                        Text(
                                          dest['rating'] as String,
                                          style: const TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.bold,
                                            color: AppColors.brownText,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(14),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  dest['title'] as String,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.brownText,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  dest['description'] as String,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    color: AppColors.mutedText,
                                    height: 1.3,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
