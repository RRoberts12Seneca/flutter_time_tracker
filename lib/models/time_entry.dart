class TimeEntry {
  final String id;
  final String projectId;
  final String taskId;
  final double hours;
  final DateTime date;
  final String notes;

  TimeEntry({
    required this.id,
    required this.projectId,
    required this.taskId,
    required this.hours,
    required this.date,
    required this.notes,
  });
}
