abstract class LeaveEvent {}

class ApplyLeaveEvent extends LeaveEvent {
  final String type;
  final String mode;
  final String start;
  final String end;
  final String reason;

  ApplyLeaveEvent({
    required this.type,
    required this.mode,
    required this.start,
    required this.end,
    required this.reason,
  });
}

class GetLeavesEvent extends LeaveEvent {
  final String filter;
  final String month;

  GetLeavesEvent({required this.filter, required this.month});
}