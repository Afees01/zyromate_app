import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/api/api_client.dart';
import '../../../core/api/api_constants.dart';
import '../../../core/storage/local_storage.dart';

import '../model/register_request.dart';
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
          final token = response.data['token'];
          if (token != null) {
            await LocalStorage.saveToken(token);
            apiClient.setToken(token);
          }

          final userJson = response.data['user'] ?? response.data;
          final user = RegisterRequest(
            firstName: userJson['first_name'] ?? '',
            lastName: userJson['last_name'] ?? '',
            email: userJson['email'] ?? '',
            password: '',
            address: userJson['address'] ?? '',
            dob: userJson['dob'] ?? '',
            mobileNumber: userJson['mobile_number'] ?? '',
            doj: userJson['doj'] ?? '',
            location: userJson['location'] ?? '',
          );

          await LocalStorage.saveLogin(true);
          await LocalStorage.saveUserProfile(user);
          emit(LoginSuccess(user: user));
        } else {
          emit(AuthFailure("Invalid credentials"));
        }
      } catch (e) {
        emit(AuthFailure("Invalid credentials"));
      }
    });

    on<RegisterEvent>((event, emit) async {
      emit(AuthLoading());

      try {
        final registerRequest = RegisterRequest.fromEvent(event);
        final response = await apiClient.post(
          ApiConstants.register,
          registerRequest.toJson(),
        );

        if (response.statusCode == 201) {
          final user = RegisterRequest(
            firstName: event.firstName,
            lastName: event.lastName,
            email: event.email,
            password: event.password,
            address: event.address,
            dob: event.dob,
            mobileNumber: event.mobile,
            doj: event.doj,
            location: event.location,
          );
          await LocalStorage.saveUserProfile(user);

          emit(RegisterSuccess(user: user));
        } else {
          emit(AuthFailure("Registration failed"));
        }
      } catch (e) {
        emit(AuthFailure("Registration failed"));
      }
    });

    on<AuthReset>((event, emit) {
      emit(AuthInitial());
    });
  }
}
