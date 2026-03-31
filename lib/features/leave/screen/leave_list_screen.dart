import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zyromate_app/core/api/api_client.dart';

import '../bloc/leave_bloc.dart';
import '../bloc/leave_event.dart';
import '../bloc/leave_state.dart';

class LeaveListScreen extends StatelessWidget {
  const LeaveListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => LeaveBloc(ApiClient())..add(GetLeavesEvent("all")),
      child: Scaffold(
        appBar: AppBar(
          title: const Text("My Leaves"),
          backgroundColor: const Color(0xFF0F3D2E),
        ),
        body: BlocBuilder<LeaveBloc, LeaveState>(
          builder: (context, state) {
            if (state is LeaveLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is LeaveLoaded) {
              final leaves = state.leaves;

              if (leaves.isEmpty) {
                return const Center(child: Text("No leaves found"));
              }

              return ListView.builder(
                itemCount: leaves.length,
                itemBuilder: (context, index) {
                  final leave = leaves[index];

                  return Card(
                    child: ListTile(
                      title: Text(leave["leave_type"] ?? ""),
                      subtitle: Text(leave["reason"] ?? ""),
                      trailing: Text(leave["status"] ?? ""),
                    ),
                  );
                },
              );
            }

            return const SizedBox();
          },
        ),
      ),
    );
  }
}