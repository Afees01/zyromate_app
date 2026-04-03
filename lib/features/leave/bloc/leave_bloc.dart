import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/api/api_client.dart';
import '../../../core/api/api_constants.dart';

import 'leave_event.dart';
import 'leave_state.dart';

class LeaveBloc extends Bloc<LeaveEvent, LeaveState> {
  final ApiClient apiClient;

  LeaveBloc(this.apiClient) : super(LeaveInitial()) {
    /// APPLY LEAVE
    on<ApplyLeaveEvent>((event, emit) async {
      emit(LeaveLoading());

      try {
        await apiClient.post(
          ApiConstants.applyLeave,
          {
            "leave_mode": event.mode,
            "leave_type": event.type,
            "start_date": event.start,
            "end_date": event.end,
            "reason": event.reason,
            "user_id": 1,
          },
        );

        emit(LeaveApplied());
      } catch (e) {
        emit(LeaveError("Failed to apply leave"));
      }
    });

    /// GET LEAVES
    on<GetLeavesEvent>((event, emit) async {
      emit(LeaveLoading());

      try {
        final response = await apiClient.post(
          ApiConstants.leaves,
          {
            "employee_id": 1,
            "leave_type": event.filter,
            "month": event.month,
          },
        );

        var leavesData = response.data;

        if (leavesData is Map &&
            leavesData.containsKey('sales_executive_leaves')) {
          leavesData = leavesData['sales_executive_leaves'];
        } else if (leavesData is Map && leavesData.containsKey('data')) {
          leavesData = leavesData['data'];
        } else if (leavesData is Map && leavesData.containsKey('leaves')) {
          leavesData = leavesData['leaves'];
        }

        if (leavesData is! List) {
          leavesData = [];
        }

        emit(LeaveLoaded(leavesData));
      } catch (e) {
        emit(LeaveError("Failed to load leaves"));
      }
    });
  }
}
