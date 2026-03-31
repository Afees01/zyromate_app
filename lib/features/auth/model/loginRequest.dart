class Loginrequest {
  final String mobile;
  final String password;

  Loginrequest({required this.mobile, required this.password});

  Map<String, dynamic> toJson() => {
    "mobile_number": mobile,
    "password": password,
  };
}