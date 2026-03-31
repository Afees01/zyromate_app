import 'package:flutter/material.dart';

import '../../../core/widgets/success_screen.dart';

class ApplyLeaveScreen extends StatefulWidget {
  const ApplyLeaveScreen({super.key});

  @override
  State<ApplyLeaveScreen> createState() => _ApplyLeaveScreenState();
}

class _ApplyLeaveScreenState extends State<ApplyLeaveScreen> {
  final reasonController = TextEditingController();

  String selectedType = "sick";
  String selectedMode = "full_day";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Apply Leave"),
        backgroundColor: const Color(0xFF0F3D2E),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            /// LEAVE TYPE
            TextField(
              decoration: const InputDecoration(
                hintText: "Leave Type (sick/casual)",
              ),
              onChanged: (v) {
                setState(() {
                  selectedType = v;
                });
              },
            ),

            const SizedBox(height: 10),

            /// MODE
            TextField(
              decoration: const InputDecoration(
                hintText: "Mode (full_day/half_day)",
              ),
              onChanged: (v) {
                setState(() {
                  selectedMode = v;
                });
              },
            ),

            const SizedBox(height: 10),

            /// START DATE
            TextField(
              decoration: const InputDecoration(
                hintText: "Start Date (YYYY-MM-DD)",
              ),
            ),

            const SizedBox(height: 10),

            /// END DATE
            TextField(
              decoration: const InputDecoration(
                hintText: "End Date (YYYY-MM-DD)",
              ),
            ),

            const SizedBox(height: 10),

            /// REASON
            TextField(
              controller: reasonController,
              decoration: const InputDecoration(
                hintText: "Reason",
              ),
            ),

            const SizedBox(height: 20),

            /// APPLY BUTTON
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0F3D2E),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(26),
                  ),
                ),
                onPressed: () {
                  if (reasonController.text.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Please enter a reason"),
                      ),
                    );
                    return;
                  }

                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => SuccessScreen(
                        title: "Leave Applied!",
                        message:
                            "Your leave request has been submitted successfully.",
                        buttonText: "Back to Dashboard",
                        onPressed: () {
                          Navigator.pop(context);
                        },
                      ),
                    ),
                  );
                },
                child: const Text(
                  "Apply Leave",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
