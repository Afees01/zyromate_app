import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zyromate_app/core/core.dart';
import 'package:zyromate_app/core/storage/local_storage.dart';
import 'package:zyromate_app/core/widgets/attenence_card.dart';
import 'package:zyromate_app/features/attendance/bloc/attendance_bloc.dart';
import 'package:zyromate_app/features/attendance/bloc/attendance_event.dart';
import 'package:zyromate_app/features/attendance/bloc/attendance_state.dart';
import 'package:zyromate_app/features/attendance/model/attendance_status_model.dart';
import 'package:zyromate_app/features/auth/model/register_request.dart';
import 'package:zyromate_app/features/auth/screen/login_screen.dart';
import '../../leave/screen/leave_list_screen.dart';
import '../../route/screen/route_screen.dart';
import '../../leave/screen/apply_leave_screen.dart';

const int kMarkInStatus = 1;
const int kMarkOutStatus = 2;

class DashboardScreen extends StatefulWidget {
  final RegisterRequest? registerRequest;

  const DashboardScreen({super.key, this.registerRequest});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  RegisterRequest? _user;
  bool _isMarkingAttendance = false;

  final String userRole = "Sales Executive";
  final String shiftStart = "9:30";
  int selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _user = widget.registerRequest;
    if (_user == null) {
      LocalStorage.getUserProfile().then((loadedUser) {
        if (loadedUser != null) setState(() => _user = loadedUser);
      });
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AttendanceBloc>().add(GetAttendanceStatus());
    });
  }

  Future<void> _markAttendance(int status) async {
    if (_isMarkingAttendance) return;
    setState(() => _isMarkingAttendance = true);
    context.read<AttendanceBloc>().add(MarkAttendance(status: status));
    await Future.delayed(const Duration(milliseconds: 300));
    if (mounted) setState(() => _isMarkingAttendance = false);
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        actions: [
          IconButton(
            icon: Icon(Icons.logout_outlined),
            color: Colors.black,
            onPressed: _confirmLogout,
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: size.width * 0.06,
              vertical: 20,
            ),
            child: BlocConsumer<AttendanceBloc, AttendanceState>(
              listener: (context, state) {
                if (state is AttendanceError) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(state.message),
                      backgroundColor: AppColors.errorBackground,
                    ),
                  );
                }
              },
              builder: (context, state) {
                AttendanceData? attendanceData;
                List<dynamic> recentActivity = [];

                if (state is AttendanceLoaded) {
                  attendanceData = state.attendanceData;
                }

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: CircleAvatar(
                        radius: 36,
                        backgroundColor: Colors.grey.shade800,
                        child: Image.asset(
                          'assets/image/profile.png',
                          fit: BoxFit.cover,
                          width: 80,
                          height: 80,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),

                    // ── Name ──
                    Center(
                      child: Text(
                        "Hi ${_user?.firstName ?? 'User'} ${_user?.lastName ?? ''}",
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: AppColors.black,
                          fontFamily: 'Inter',
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),

                    // ── Role ──
                    Center(
                      child: Text(
                        userRole,
                        style: TextStyle(
                            fontSize: 13,
                            color: AppColors.gray600,
                            fontFamily: 'Inter'),
                      ),
                    ),
                    const SizedBox(height: 2),

                    // ── Location ──
                    Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.location_on,
                              size: 14, color: Colors.grey.shade500),
                          const SizedBox(width: 2),
                          Text(
                            _user?.location ?? 'Location not available',
                            style: TextStyle(
                                fontSize: 13,
                                color: AppColors.gray500,
                                fontFamily: 'Inter'),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    AttendanceCard(
                      leftTitle: "Start Your Day!",
                      leftSubtitle: "Your shift start at $shiftStart",
                      buttonIcon: Icons.login,
                      buttonLabel: "Mark In",
                      onButtonTap: () => _markAttendance(kMarkInStatus),
                    ),
                    const SizedBox(height: 12),
                    AttendanceCard(
                      leftTitle: "Your work started",
                      leftSubtitle:
                          "Checked In at ${attendanceData?.markInTime ?? '--:--'}",
                      buttonIcon: Icons.logout,
                      buttonLabel: "Mark Out",
                      onButtonTap: () => _markAttendance(kMarkOutStatus),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 18),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [
                            Color(0xFF052E2B),
                            Color(0xFF0F6F52),
                          ],
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                        ),
                        borderRadius: BorderRadius.circular(40),
                      ),
                      child: Column(
                        children: [
                          Icon(Icons.check_circle_outline,
                              color: AppColors.white, size: 26),
                          const SizedBox(height: 6),
                          Text(
                            "Your Day Completed",
                            style: TextStyle(
                                color: AppColors.white,
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                fontFamily: 'Inter'),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "Started at ${attendanceData?.markInTime ?? '--:--'}  •  Ended at ${attendanceData?.markOutTime ?? '--:--'}",
                            style: TextStyle(
                              color: AppColors.white.withOpacity(0.7),
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              setState(() => selectedIndex = 0);

                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (_) => RouteScreen()),
                              );
                            },
                            child: QuickTile(
                              icon: Icons.map_outlined,
                              label: "Route",
                              isSelected: selectedIndex == 0,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              setState(() => selectedIndex = 1);

                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (_) => ApplyLeaveScreen()),
                              );
                            },
                            child: QuickTile(
                              icon: Icons.note_add_outlined,
                              label: "Apply Leave",
                              isSelected: selectedIndex == 1,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),

                    // ── Recent Activity Header ──
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "Recent Activity",
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: Colors.black,
                          ),
                        ),
                        GestureDetector(
                          onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => LeaveListScreen())),
                          child: Row(
                            children: const [
                              Text("View All",
                                  style: TextStyle(
                                      fontSize: 13, color: Colors.black54)),
                              Icon(Icons.chevron_right,
                                  size: 18, color: Colors.black54),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    if (state is AttendanceLoading)
                      const Center(
                        child: Padding(
                          padding: EdgeInsets.symmetric(vertical: 20),
                          child: CircularProgressIndicator(
                              color: Color(0xFF0F3D2E)),
                        ),
                      )
                    else if (recentActivity.isEmpty)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 20),
                        child: Center(
                          child: Text(
                            "No recent activity",
                            style: TextStyle(
                                fontSize: 13, color: Colors.grey.shade500),
                          ),
                        ),
                      )
                    else
                      ...recentActivity.map((item) => ActivityRow(
                            date: item.date?.toString() ?? '',
                            markIn: item.markInTime?.toString() ?? '--',
                            markOut: item.markOutTime?.toString() ?? '--',
                            icon: item.icon,
                          )),

                    const SizedBox(height: 20),
                    Center(
                      child: Container(
                        width: 120,
                        height: 4,
                        decoration: BoxDecoration(
                          color: Colors.black87,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _confirmLogout() async {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Logout"),
        content: const Text("Are you sure you want to logout?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _logout();
            },
            child: const Text("Logout"),
          ),
        ],
      ),
    );
  }

  Future<void> _logout() async {
    await LocalStorage.clear();
    // or clearAll()

    if (!mounted) return;

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => LoginScreen()),
      (route) => false,
    );
  }
}
