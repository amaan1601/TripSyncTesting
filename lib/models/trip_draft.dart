/// Model representing a Trip Draft during the creation process
class TripDraft {
  String tripName;
  String destination;
  String description;
  DateTime? startDate;
  DateTime? endDate;
  int travellerCount;

  TripDraft({
    this.tripName = '',
    this.destination = '',
    this.description = '',
    this.startDate,
    this.endDate,
    this.travellerCount = 1,
  });

  /// Calculate trip duration in days
  int get durationInDays {
    if (startDate == null || endDate == null) return 0;
    if (endDate!.isBefore(startDate!)) return 0;
    return endDate!.difference(startDate!).inDays + 1;
  }

  /// Copy with helper for state updates
  TripDraft copyWith({
    String? tripName,
    String? destination,
    String? description,
    DateTime? startDate,
    DateTime? endDate,
    int? travellerCount,
  }) {
    return TripDraft(
      tripName: tripName ?? this.tripName,
      destination: destination ?? this.destination,
      description: description ?? this.description,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      travellerCount: travellerCount ?? this.travellerCount,
    );
  }
}
