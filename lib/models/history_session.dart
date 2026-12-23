class HistorySessionData {
  const HistorySessionData({
    required this.petName,
    required this.type,
    required this.date,
    required this.time,
    required this.provider,
    required this.notes,
    required this.rating,
  });

  final String petName;
  final String type;
  final String date;
  final String time;
  final String provider;
  final String notes;
  final int rating;
}
