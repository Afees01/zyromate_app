abstract class AttendanceEvent {}

class GetAttendanceStatus extends AttendanceEvent {}

class MarkAttendance extends AttendanceEvent {
  final String status;

  MarkAttendance(this.status);
}