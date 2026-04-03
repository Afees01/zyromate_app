import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:zyromate_app/core/theme/app_colors.dart';
import 'package:zyromate_app/core/widgets/leaveCard.dart';

import '../bloc/leave_bloc.dart';
import '../bloc/leave_event.dart';
import '../bloc/leave_state.dart';
import '../../leave/screen/leave_list_screen.dart';

class ApplyLeaveScreen extends StatefulWidget {
  const ApplyLeaveScreen({super.key});

  @override
  State<ApplyLeaveScreen> createState() => _ApplyLeaveScreenState();
}

class _ApplyLeaveScreenState extends State<ApplyLeaveScreen> {
  final reasonController = TextEditingController();
  final startDateController = TextEditingController();
  final endDateController = TextEditingController();

  String selectedMode = "Full Day"; // Full Day / Half Day
  String? selectedLeaveType; // sick / casual / earned etc.

  final List<String> leaveTypes = [
    "Sick Leave",
    "Casual Leave",
    "Earned Leave",
    "Maternity Leave",
    "Emergency Leave",
  ];

  // Validation errors
  String? startError;
  String? endError;
  String? reasonError;
  String? typeError;

  Future<void> _pickDate(TextEditingController controller,
      {String? errorKey}) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: Color(0xFF0F3D2E),
              onPrimary: AppColors.white,
              onSurface: Colors.black87,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      // 👉 Format: YYYY-MM-DD
      final formattedDate = DateFormat('yyyy-MM-dd').format(picked);

      controller.text = formattedDate;
    }
  }

  void _validate() {
    setState(() {
      startError = startDateController.text.isEmpty
          ? 'Please select a start date'
          : null;
      endError =
          endDateController.text.isEmpty ? 'Please select an end date' : null;
      reasonError =
          reasonController.text.trim().isEmpty ? 'Please enter a reason' : null;
      typeError =
          selectedLeaveType == null ? 'Please select a leave type' : null;
    });
  }

  bool get _isValid =>
      startError == null &&
      endError == null &&
      reasonError == null &&
      typeError == null &&
      startDateController.text.isNotEmpty &&
      endDateController.text.isNotEmpty &&
      reasonController.text.isNotEmpty &&
      selectedLeaveType != null;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return BlocListener<LeaveBloc, LeaveState>(
      listener: (context, state) {
        if (state is LeaveApplied) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const LeaveSuccessScreen()),
          );
        } else if (state is LeaveError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message)),
          );
        }
      },
      child: BlocBuilder<LeaveBloc, LeaveState>(
        builder: (context, state) {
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
            body: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Title ──
                Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: size.width * 0.05, vertical: 4),
                  child: const Text(
                    "Apply Leave",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                // ── Full Day / Half Day Toggle ──
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
                  child: Container(
                    height: 42,
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Row(
                      children: ["Full Day", "Half Day"].map((mode) {
                        final isSelected = selectedMode == mode;
                        return Expanded(
                          child: GestureDetector(
                            onTap: () => setState(() => selectedMode = mode),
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
                                mode,
                                style: TextStyle(
                                  fontSize: 14,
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
                ),

                const SizedBox(height: 14),

                // ── White Form Card ──
                Expanded(
                  child: SingleChildScrollView(
                    padding:
                        EdgeInsets.symmetric(horizontal: size.width * 0.05),
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // From
                          _labeledDateField(
                            label: "From",
                            hint: "YYYY-MM-DD",
                            controller: startDateController,
                            error: startError,
                            onTap: () => _pickDate(startDateController,
                                errorKey: 'start'),
                          ),

                          const SizedBox(height: 14),

                          // To
                          _labeledDateField(
                            label: "To",
                            hint: "YYYY-MM-DD",
                            controller: endDateController,
                            error: endError,
                            onTap: () =>
                                _pickDate(endDateController, errorKey: 'end'),
                          ),

                          const SizedBox(height: 14),

                          // Reason
                          _fieldLabel("Reason"),
                          const SizedBox(height: 5),
                          TextField(
                            controller: reasonController,
                            maxLines: 3,
                            onChanged: (_) =>
                                setState(() => reasonError = null),
                            style: const TextStyle(
                                fontSize: 13, color: Colors.black87),
                            decoration: InputDecoration(
                              hintText: "Enter Leave reason",
                              hintStyle: TextStyle(
                                  fontSize: 13, color: Colors.grey.shade400),
                              errorText: reasonError,
                              errorStyle: const TextStyle(fontSize: 11),
                              isDense: true,
                              contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 12),
                              filled: true,
                              fillColor: AppColors.white,
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: BorderSide(
                                  color: reasonError != null
                                      ? Colors.red.shade400
                                      : Colors.grey.shade300,
                                  width: 1.0,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: const BorderSide(
                                    color: Color(0xFF0F3D2E), width: 1.4),
                              ),
                              errorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: BorderSide(
                                    color: Colors.red.shade400, width: 1.0),
                              ),
                              focusedErrorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: BorderSide(
                                    color: Colors.red.shade600, width: 1.4),
                              ),
                            ),
                          ),

                          const SizedBox(height: 14),

                          // Leave Type Dropdown
                          _fieldLabel("Leave Type"),
                          const SizedBox(height: 5),
                          Container(
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: typeError != null
                                    ? Colors.red.shade400
                                    : Colors.grey.shade300,
                                width: 1.0,
                              ),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton<String>(
                                value: selectedLeaveType,
                                isExpanded: true,
                                hint: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12),
                                  child: Text(
                                    "Select your Leave type",
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: Colors.grey.shade400,
                                    ),
                                  ),
                                ),
                                icon: Padding(
                                  padding: const EdgeInsets.only(right: 12),
                                  child: Icon(Icons.keyboard_arrow_down,
                                      color: Colors.grey.shade600),
                                ),
                                items: leaveTypes
                                    .map(
                                      (type) => DropdownMenuItem(
                                        value: type,
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 12),
                                          child: Text(
                                            type,
                                            style: const TextStyle(
                                                fontSize: 13,
                                                color: Colors.black87),
                                          ),
                                        ),
                                      ),
                                    )
                                    .toList(),
                                onChanged: (val) {
                                  setState(() {
                                    selectedLeaveType = val;
                                    typeError = null;
                                  });
                                },
                              ),
                            ),
                          ),
                          if (typeError != null)
                            Padding(
                              padding: const EdgeInsets.only(top: 4, left: 4),
                              child: Text(
                                typeError!,
                                style: TextStyle(
                                    fontSize: 11, color: Colors.red.shade600),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),

                // ── Bottom Buttons ──
                Padding(
                  padding: EdgeInsets.fromLTRB(
                      size.width * 0.05, 10, size.width * 0.05, 24),
                  child: Column(
                    children: [
                      // Apply Button
                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF0F3D2E),
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          onPressed: state is LeaveLoading
                              ? null
                              : () {
                                  _validate();
                                  if (!_isValid) return;
                                  context.read<LeaveBloc>().add(
                                        ApplyLeaveEvent(
                                          mode: selectedMode == "Full Day"
                                              ? "full_day"
                                              : "half_day",
                                          type: selectedLeaveType!,
                                          start: startDateController.text,
                                          end: endDateController.text,
                                          reason: reasonController.text.trim(),
                                        ),
                                      );
                                },
                          child: state is LeaveLoading
                              ? CircularProgressIndicator(
                                  color: AppColors.white)
                              : Text(
                                  "Apply",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.white,
                                  ),
                                ),
                        ),
                      ),

                      const SizedBox(height: 10),

                      // Leave List Button
                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(
                                color: Colors.black87, width: 1.2),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => LeaveListScreen()),
                            );
                          },
                          child: const Text(
                            "Leave List",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: Colors.black87,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _fieldLabel(String text) => Text(
        text,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w500,
          color: Colors.black87,
        ),
      );

  Widget _labeledDateField({
    required String label,
    required String hint,
    required TextEditingController controller,
    String? error,
    required VoidCallback onTap,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _fieldLabel(label),
        const SizedBox(height: 5),
        TextField(
          controller: controller,
          readOnly: true,
          onTap: onTap,
          style: const TextStyle(fontSize: 13, color: Colors.black87),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(fontSize: 13, color: Colors.grey.shade400),
            errorText: error,
            errorStyle: const TextStyle(fontSize: 11),
            isDense: true,
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            filled: true,
            fillColor: AppColors.white,
            suffixIcon: Padding(
              padding: const EdgeInsets.only(right: 10),
              child: Icon(Icons.calendar_month_outlined,
                  size: 18, color: Colors.grey.shade500),
            ),
            suffixIconConstraints:
                const BoxConstraints(minWidth: 36, minHeight: 36),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color:
                    error != null ? Colors.red.shade400 : Colors.grey.shade300,
                width: 1.0,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide:
                  const BorderSide(color: Color(0xFF0F3D2E), width: 1.4),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.red.shade400, width: 1.0),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.red.shade600, width: 1.4),
            ),
          ),
        ),
      ],
    );
  }
}
