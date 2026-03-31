import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zyromate_app/features/leave/bloc/leave_bloc.dart';

import 'core/api/api_client.dart';
import 'core/storage/local_storage.dart';

import 'features/auth/bloc/auth_bloc.dart';
import 'features/auth/screen/login_screen.dart';
import 'features/dashboard/screen/dashboard_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final isLoggedIn = await LocalStorage.isLoggedIn();

  runApp(MyApp(isLoggedIn: isLoggedIn));
}

class MyApp extends StatelessWidget {
  final bool isLoggedIn;

  const MyApp({super.key, required this.isLoggedIn});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => AuthBloc(ApiClient()),
        ),
        BlocProvider(
          create: (_) => LeaveBloc(ApiClient()),
        )
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: isLoggedIn ? DashboardScreen() : LoginScreen(),
      ),
    );
  }
}
