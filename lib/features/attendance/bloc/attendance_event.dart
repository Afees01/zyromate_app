abstract class AttendanceEvent {}

class GetAttendanceStatus extends AttendanceEvent {}

class MarkAttendance extends AttendanceEvent {
  final int status;

  MarkAttendance({required this.status});
}
