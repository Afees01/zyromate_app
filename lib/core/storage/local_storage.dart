import 'package:shared_preferences/shared_preferences.dart';
import '../../features/auth/model/register_request.dart';

class LocalStorage {
  static Future<void> saveLogin(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool("isLoggedIn", value);
  }

  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool("isLoggedIn") ?? false;
  }

  static Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("token", token);
  }

  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString("token");
  }

  static Future<void> saveUserProfile(RegisterRequest profile) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("first_name", profile.firstName);
    await prefs.setString("last_name", profile.lastName);
    await prefs.setString("email", profile.email);
    await prefs.setString("address", profile.address);
    await prefs.setString("dob", profile.dob);
    await prefs.setString("mobile_number", profile.mobileNumber);
    await prefs.setString("doj", profile.doj);
    await prefs.setString("location", profile.location);
  }

  static Future<RegisterRequest?> getUserProfile() async {
    final prefs = await SharedPreferences.getInstance();
    final firstName = prefs.getString("first_name");
    final lastName = prefs.getString("last_name");
    final email = prefs.getString("email");
    final address = prefs.getString("address");
    final dob = prefs.getString("dob");
    final mobileNumber = prefs.getString("mobile_number");
    final doj = prefs.getString("doj");
    final location = prefs.getString("location");

    if (firstName == null || lastName == null || email == null) {
      return null;
    }

    return RegisterRequest(
      firstName: firstName,
      lastName: lastName,
      email: email,
      password: "",
      address: address ?? "",
      dob: dob ?? "",
      mobileNumber: mobileNumber ?? "",
      doj: doj ?? "",
      location: location ?? "",
    );
  }

  static Future<void> clearToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove("token");
  }

  static Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove("isLoggedIn");
    await prefs.remove("token");
    await prefs.remove("first_name");
    await prefs.remove("last_name");
    await prefs.remove("email");
    await prefs.remove("address");
    await prefs.remove("dob");
    await prefs.remove("mobile_number");
    await prefs.remove("doj");
    await prefs.remove("location");
  }
}
