class CalEvent {
  final String title;
  final String place;
  final String timeLabel;
  final double startHour; // 24h เช่น 10.0
  final double endHour; // 24h เช่น 11.0

  const CalEvent({
    required this.title,
    required this.place,
    required this.timeLabel,
    required this.startHour,
    required this.endHour,
  });
}
