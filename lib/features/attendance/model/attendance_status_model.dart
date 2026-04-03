class AttendanceStatusResponse {
  final bool status;
  final String message;
  final AttendanceData attendance;

  AttendanceStatusResponse({
    required this.status,
    required this.message,
    required this.attendance,
  });

  factory AttendanceStatusResponse.fromJson(Map<String, dynamic> json) {
    return AttendanceStatusResponse(
      status: json['status'],
      message: json['message'],
      attendance: AttendanceData.fromJson(json['attendance']),
    );
  }
}

class AttendanceData {
  final String attendanceStatus;
  final String shiftStartTime;
  final String? markInTime;
  final String? markOutTime;

  AttendanceData({
    required this.attendanceStatus,
    required this.shiftStartTime,
    this.markInTime,
    this.markOutTime,
  });

  factory AttendanceData.fromJson(Map<String, dynamic> json) {
    return AttendanceData(
      attendanceStatus: json['attendance_status'],
      shiftStartTime: json['shift_start_time'],
      markInTime: json['mark_in_time'],
      markOutTime: json['mark_out_time'],
    );
  }
}
