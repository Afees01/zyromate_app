import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zyromate_app/core/theme/app_colors.dart';
import 'package:zyromate_app/core/widgets/app_widgets.dart';

import '../bloc/leave_bloc.dart';
import '../bloc/leave_event.dart';
import '../bloc/leave_state.dart';

class LeaveListScreen extends StatefulWidget {
  const LeaveListScreen({super.key});

  @override
  State<LeaveListScreen> createState() => _LeaveListScreenState();
}

class _LeaveListScreenState extends State<LeaveListScreen> {
  String selectedFilter = "All"; // All / Pending / Approved / Reject
  String selectedMonth = "January";

  final List<String> filters = ["All", "Pending", "Approved", "Rejected"];

  final List<String> months = [
    "January",
    "February",
    "March",
    "April",
    "May",
    "June",
    "July",
    "August",
    "September",
    "October",
    "November",
    "December"
  ];

  @override
  void initState() {
    super.initState();
    _loadLeaves();
  }

  String _monthNumber(String month) {
    final idx = months.indexOf(month);
    if (idx < 0) return "01";
    final num = idx + 1;
    return num < 10 ? '0$num' : num.toString();
  }

  void _loadLeaves() {
    final monthCode = _monthNumber(selectedMonth);
    final filterCode = selectedFilter.toLowerCase() == 'all'
        ? 'all'
        : selectedFilter.toLowerCase();
    context.read<LeaveBloc>().add(
          GetLeavesEvent(filter: filterCode, month: monthCode),
        );
  }

  List<Map<String, dynamic>> _filteredLeaves(List<dynamic> leaves) {
    if (selectedFilter == "All") return List<Map<String, dynamic>>.from(leaves);
    return leaves
        .where((l) =>
            (l["status"] ?? "").toString().toLowerCase() ==
            selectedFilter.toLowerCase())
        .toList()
        .cast<Map<String, dynamic>>();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xFFEAF2F1),
      appBar: AppBar(
        backgroundColor: const Color(0xFFEAF2F1),
        elevation: 0,
        leading: const BackButton(color: Colors.black),
        title: const SizedBox.shrink(),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: CircleAvatar(
              backgroundColor: Colors.grey.shade800,
              radius: 18,
              child: Icon(Icons.person, color: AppColors.white, size: 20),
            ),
          ),
        ],
      ),
      body: BlocBuilder<LeaveBloc, LeaveState>(
        builder: (context, state) {
          final rawLeaves = state is LeaveLoaded ? state.leaves : [];
          final bool isLoading = state is LeaveLoading;
          final List<Map<String, String>> displayLeaves = rawLeaves.isNotEmpty
              ? rawLeaves.map<Map<String, String>>((l) {
                  final status = (l["status"] ?? "Pending").toString();
                  return {
                    "mode": l["leave_mode"] ?? "Full Day Application",
                    "date":
                        _formatDate(l["start_date"] ?? l["created_at"] ?? ""),
                    "type": l["leave_type"] ?? l["type"] ?? "Casual",
                    "status": status,
                  };
                }).toList()
              : [];

          final filtered = _filteredLeaves(displayLeaves);

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ── Title ──
                    const Text(
                      "Leave List",
                      style: TextStyle(
                        fontSize: 27,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                        fontFamily: 'Inter',
                      ),
                    ),

                    const SizedBox(height: 14),

                    // ── Filter Tabs: All / Pending / Approved / Reject ──
                    Container(
                      height: 36,
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Row(
                        children: filters.map((f) {
                          final isSelected = selectedFilter == f;
                          return Expanded(
                            child: GestureDetector(
                              onTap: () {
                                setState(() => selectedFilter = f);
                                _loadLeaves();
                              },
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 200),
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? const Color(0xFF0F3D2E)
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  f,
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                    color: isSelected
                                        ? AppColors.white
                                        : Colors.black54,
                                  ),
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),

                    const SizedBox(height: 12),
                    Row(
                      children: [
                        // Month pill
                        GestureDetector(
                          onTap: () async {
                            final picked = await showDialog<String>(
                              context: context,
                              builder: (_) => MonthPickerDialog(
                                months: months,
                                selected: selectedMonth,
                              ),
                            );
                            if (picked != null) {
                              setState(() => selectedMonth = picked);
                              _loadLeaves();
                            }
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 8),
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                  color: Colors.grey.shade300, width: 1),
                            ),
                            child: Row(
                              children: [
                                Text(
                                  selectedMonth,
                                  style: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w500),
                                ),
                                const SizedBox(width: 6),
                                Icon(Icons.calendar_month_outlined,
                                    size: 15, color: Colors.grey.shade600),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(width: 10),

                        // Your Leave count pill
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 8),
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                                color: Colors.grey.shade300, width: 1),
                          ),
                          child: Text(
                            "Your Leave  ${filtered.length.toString()}",
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 14),
                  ],
                ),
              ),

              // ── Leave Cards ──
              Expanded(
                child: isLoading
                    ? const Center(
                        child:
                            CircularProgressIndicator(color: Color(0xFF0F3D2E)))
                    : filtered.isEmpty
                        ? Center(
                            child: Text(
                              "No ${selectedFilter == 'All' ? '' : selectedFilter} leaves found",
                              style: TextStyle(
                                  color: Colors.grey.shade500, fontSize: 14),
                            ),
                          )
                        : ListView.separated(
                            padding: EdgeInsets.symmetric(
                              horizontal: size.width * 0.05,
                              vertical: 4,
                            ),
                            itemCount: filtered.length,
                            separatorBuilder: (_, __) =>
                                const SizedBox(height: 0),
                            itemBuilder: (context, index) {
                              final leave = filtered[index];
                              return LeaveCard(leave: leave);
                            },
                          ),
              ),

              // ── Home indicator ──
              Padding(
                padding: const EdgeInsets.only(bottom: 20),
                child: Center(
                  child: Container(
                    width: 120,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.black87,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  String _formatDate(String raw) {
    if (raw.isEmpty) return "-";
    try {
      final dt = DateTime.parse(raw);
      const days = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"];
      const mons = [
        "Jan",
        "Feb",
        "Mar",
        "Apr",
        "May",
        "Jun",
        "Jul",
        "Aug",
        "Sep",
        "Oct",
        "Nov",
        "Dec"
      ];
      return "${days[dt.weekday - 1]}, ${mons[dt.month - 1]} ${dt.day}, ${dt.year}";
    } catch (_) {
      return raw;
    }
  }
}



