import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/api/api_client.dart';
import '../../../core/api/api_constants.dart';
import '../../../core/storage/local_storage.dart';

import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final ApiClient apiClient;

  AuthBloc(this.apiClient) : super(AuthInitial()) {
    on<LoginEvent>((event, emit) async {
      emit(AuthLoading());

      try {
        final response = await apiClient.post(
          ApiConstants.login,
          {
            "mobile_number": event.mobile,
            "password": event.password,
          },
        );

        if (response.statusCode == 200) {
          await LocalStorage.saveLogin(true);
          emit(AuthSuccess());
        } else {
          emit(AuthFailure("Invalid credentials"));
        }
      } catch (e) {
        emit(AuthFailure("Something went wrong"));
      }
    });

    on<RegisterEvent>((event, emit) async {
      emit(AuthLoading());

      try {
        final response = await apiClient.post(
          "/register",
          {
            "first_name": event.firstName,
            "last_name": event.lastName,
            "email": event.email,
            "password": event.password,
            "address": event.address,
            "dob": "2000-01-01",
            "mobile_number": event.mobile,
            "doj": "2024-01-01",
            "location": "India"
          },
        );

        if (response.statusCode == 200) {
          emit(AuthSuccess());
        } else {
          emit(AuthFailure("Registration failed"));
        }
      } catch (e) {
        emit(AuthFailure("Something went wrong"));
      }
    });
  }
}
