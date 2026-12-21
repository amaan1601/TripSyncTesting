import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../models/trip_draft.dart';
import '../../widgets/primary_button.dart';
import '../../widgets/map_placeholder.dart';
import '../../widgets/step_progress_indicator.dart';

/// Main Create Trip Screen (Step 1: Trip Details)
class CreateTripScreen extends StatefulWidget {
  final TripDraft? initialDraft;

  const CreateTripScreen({
    super.key,
    this.initialDraft,
  });

  @override
  State<CreateTripScreen> createState() => _CreateTripScreenState();
}

class _CreateTripScreenState extends State<CreateTripScreen> {
  final _formKey = GlobalKey<FormState>();

  late TripDraft _draft;

  late TextEditingController _nameController;
  late TextEditingController _destinationController;
  late TextEditingController _descriptionController;

  String? _dateError;

  @override
  void initState() {
    super.initState();
    _draft = widget.initialDraft ?? TripDraft();

    _nameController = TextEditingController(text: _draft.tripName);
    _destinationController = TextEditingController(text: _draft.destination);
    _descriptionController = TextEditingController(text: _draft.description);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _destinationController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _selectStartDate(BuildContext context) async {
    final now = DateTime.now();
    final initial = _draft.startDate ?? now;
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: now.subtract(const Duration(days: 365)),
      lastDate: now.add(const Duration(days: 365 * 3)),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.terracotta,
              onPrimary: AppColors.white,
              surface: AppColors.paperBackground,
              onSurface: AppColors.brownText,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        _draft.startDate = picked;
        _dateError = null;

        // Reset end date if it is before the new start date
        if (_draft.endDate != null && _draft.endDate!.isBefore(picked)) {
          _draft.endDate = null;
        }
      });
    }
  }

  Future<void> _selectEndDate(BuildContext context) async {
    final now = DateTime.now();
    final firstDateAllowed = _draft.startDate ?? now;
    final initial = (_draft.endDate != null &&
            !_draft.endDate!.isBefore(firstDateAllowed))
        ? _draft.endDate!
        : firstDateAllowed;

    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: firstDateAllowed,
      lastDate: now.add(const Duration(days: 365 * 3)),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.terracotta,
              onPrimary: AppColors.white,
              surface: AppColors.paperBackground,
              onSurface: AppColors.brownText,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        _draft.endDate = picked;
        _dateError = null;
      });
    }
  }

  String _formatDate(DateTime? dt) {
    if (dt == null) return 'Select date';
    final months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return '${months[dt.month - 1]} ${dt.day}, ${dt.year}';
  }

  void _handleContinue() {
    setState(() {
      _dateError = null;
    });

    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (_draft.startDate == null) {
      setState(() {
        _dateError = 'Please select a start date';
      });
      return;
    }

    if (_draft.endDate == null) {
      setState(() {
        _dateError = 'Please select an end date';
      });
      return;
    }

    if (_draft.endDate!.isBefore(_draft.startDate!)) {
      setState(() {
        _dateError = 'End date cannot precede start date';
      });
      return;
    }

    // Update draft model
    _draft.tripName = _nameController.text.trim();
    _draft.destination = _destinationController.text.trim();
    _draft.description = _descriptionController.text.trim();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Step 1 saved for "${_draft.tripName}" (${_draft.durationInDays} days)! Proceeding to Travellers (Stage 2 next).',
        ),
        backgroundColor: AppColors.forestGreen,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Create your trip'),
            Text(
              'Step 1 of 4 • Details',
              style: TextStyle(
                fontSize: 12,
                color: AppColors.mutedText,
                fontWeight: FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Scrollable Form Body
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Step Progress Indicator
                      const StepProgressIndicator(currentStep: 1),
                      const SizedBox(height: 12),

                      // Introductory Section
                      Container(
                        padding: const EdgeInsets.all(16),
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
                                Icons.explore_outlined,
                                color: AppColors.terracotta,
                                size: 24,
                              ),
                            ),
                            const SizedBox(width: 14),
                            const Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Let's plan something memorable.",
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.brownText,
                                    ),
                                  ),
                                  SizedBox(height: 2),
                                  Text(
                                    'Bring your destination, dates and travel plans together.',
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
                      const SizedBox(height: 20),

                      // Main Form Container Card
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: AppColors.paperBackground,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: AppColors.borders),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.brownText.withValues(alpha: 0.03),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Trip Information',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: AppColors.brownText,
                              ),
                            ),
                            const SizedBox(height: 16),

                            // Trip Name Field
                            TextFormField(
                              controller: _nameController,
                              maxLength: 50,
                              textCapitalization: TextCapitalization.words,
                              decoration: const InputDecoration(
                                labelText: 'Trip Name *',
                                hintText: 'e.g., Goa Escape',
                                prefixIcon: Icon(Icons.flight_takeoff_outlined, size: 20),
                              ),
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return 'Please enter a trip name';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 14),

                            // Destination Field
                            TextFormField(
                              controller: _destinationController,
                              textCapitalization: TextCapitalization.words,
                              onChanged: (val) {
                                setState(() {
                                  _draft.destination = val;
                                });
                              },
                              decoration: InputDecoration(
                                labelText: 'Destination *',
                                hintText: 'Where are you heading?',
                                prefixIcon: const Icon(Icons.place_outlined, size: 20),
                                suffixIcon: _destinationController.text.isNotEmpty
                                    ? IconButton(
                                        icon: const Icon(Icons.clear, size: 18),
                                        onPressed: () {
                                          _destinationController.clear();
                                          setState(() {
                                            _draft.destination = '';
                                          });
                                        },
                                      )
                                    : null,
                              ),
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return 'Please enter a destination';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 16),

                            // Map Placeholder Container
                            MapPlaceholder(
                              destinationName: _destinationController.text,
                            ),
                            const SizedBox(height: 16),

                            // Trip Description Field
                            TextFormField(
                              controller: _descriptionController,
                              maxLines: 3,
                              maxLength: 200,
                              decoration: const InputDecoration(
                                labelText: 'Trip Description (Optional)',
                                hintText: 'What makes this journey special?',
                                alignLabelWithHint: true,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Travel Dates Section Card
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: AppColors.paperBackground,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: AppColors.borders),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  'Travel Dates',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.brownText,
                                  ),
                                ),
                                if (_draft.durationInDays > 0)
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: AppColors.forestGreen,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Text(
                                      '${_draft.durationInDays} ${_draft.durationInDays == 1 ? "day" : "days"}',
                                      style: const TextStyle(
                                        color: AppColors.white,
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                            const SizedBox(height: 14),

                            Row(
                              children: [
                                Expanded(
                                  child: InkWell(
                                    onTap: () => _selectStartDate(context),
                                    borderRadius: BorderRadius.circular(12),
                                    child: InputDecorator(
                                      decoration: const InputDecoration(
                                        labelText: 'Start Date *',
                                        prefixIcon: Icon(
                                          Icons.calendar_month_outlined,
                                          size: 18,
                                          color: AppColors.terracotta,
                                        ),
                                      ),
                                      child: Text(
                                        _formatDate(_draft.startDate),
                                        style: TextStyle(
                                          fontSize: 13,
                                          color: _draft.startDate != null
                                              ? AppColors.brownText
                                              : AppColors.mutedText,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: InkWell(
                                    onTap: () => _selectEndDate(context),
                                    borderRadius: BorderRadius.circular(12),
                                    child: InputDecorator(
                                      decoration: const InputDecoration(
                                        labelText: 'End Date *',
                                        prefixIcon: Icon(
                                          Icons.calendar_today_outlined,
                                          size: 18,
                                          color: AppColors.terracotta,
                                        ),
                                      ),
                                      child: Text(
                                        _formatDate(_draft.endDate),
                                        style: TextStyle(
                                          fontSize: 13,
                                          color: _draft.endDate != null
                                              ? AppColors.brownText
                                              : AppColors.mutedText,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            if (_dateError != null) ...[
                              const SizedBox(height: 8),
                              Text(
                                _dateError!,
                                style: const TextStyle(
                                  color: AppColors.errorRed,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),
            ),

            // Fixed Bottom Action Area
            Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: AppColors.paperBackground,
                border: Border(
                  top: BorderSide(color: AppColors.borders),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    flex: 1,
                    child: PrimaryButton(
                      text: 'Cancel',
                      isOutlined: true,
                      height: 48,
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: PrimaryButton(
                      text: 'Continue',
                      icon: Icons.arrow_forward,
                      height: 48,
                      onPressed: _handleContinue,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
