import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zyromate_app/core/api/api_client.dart';
import 'package:zyromate_app/core/api/api_constants.dart';

import '../model/attendance_status_model.dart';
import 'attendance_event.dart';
import 'attendance_state.dart';

class AttendanceBloc extends Bloc<AttendanceEvent, AttendanceState> {
  final ApiClient apiClient;

  AttendanceBloc(this.apiClient) : super(AttendanceInitial()) {
    /// 🔹 GET STATUS
    on<GetAttendanceStatus>((event, emit) async {
      emit(AttendanceLoading());

      try {
        final response = await apiClient.get(
          ApiConstants.attendanceStatus,
        );

        final attendanceResponse =
            AttendanceStatusResponse.fromJson(response.data);
        emit(AttendanceLoaded(attendanceResponse.attendance));
      } catch (e) {
        emit(AttendanceError("Failed to load status"));
      }
    });

    /// 🔹 MARK ATTENDANCE
    on<MarkAttendance>((event, emit) async {
      emit(AttendanceLoading());

      try {
        await apiClient.post(
          ApiConstants.markAttendance,
          {
            "attendance_status": event.status,
            "latitude": "10.00",
            "longitude": "76.00",
          },
        );

        emit(AttendanceSuccess());

        /// refresh status
        add(GetAttendanceStatus());
      } catch (e) {
        emit(AttendanceError("Failed to mark attendance"));
      }
    });
  }
}
