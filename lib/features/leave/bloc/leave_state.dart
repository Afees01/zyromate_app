abstract class LeaveState {}

class LeaveInitial extends LeaveState {}

class LeaveLoading extends LeaveState {}

class LeaveApplied extends LeaveState {}

class LeaveLoaded extends LeaveState {
  final List leaves;

  LeaveLoaded(this.leaves);
}

class LeaveError extends LeaveState {
  final String message;

  LeaveError(this.message);
}