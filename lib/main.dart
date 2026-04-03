import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zyromate_app/features/leave/bloc/leave_bloc.dart';
import 'package:zyromate_app/features/attendance/bloc/attendance_bloc.dart';

import 'core/api/api_client.dart';
import 'core/storage/local_storage.dart';
import 'core/core.dart';

import 'features/auth/bloc/auth_bloc.dart';
import 'features/auth/screen/login_screen.dart';
import 'features/dashboard/screen/dashboard_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final isLoggedIn = await LocalStorage.isLoggedIn();
  final token = await LocalStorage.getToken();

  final apiClient = ApiClient();
  if (token != null) {
    apiClient.setToken(token);
  }

  runApp(MyApp(isLoggedIn: isLoggedIn, apiClient: apiClient));
}

class MyApp extends StatelessWidget {
  final bool isLoggedIn;
  final ApiClient apiClient;

  const MyApp({super.key, required this.isLoggedIn, required this.apiClient});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider<ApiClient>(
      create: (_) => apiClient,
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) => AuthBloc(apiClient),
          ),
          BlocProvider(
            create: (_) => LeaveBloc(apiClient),
          ),
          BlocProvider(
            create: (_) => AttendanceBloc(apiClient),
          )
        ],
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          home: isLoggedIn ? DashboardScreen() : LoginScreen(),
        ),
      ),
    );
  }
}
