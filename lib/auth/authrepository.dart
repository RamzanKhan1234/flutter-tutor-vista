import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:tutor_vista/auth/model/loginm.dart';
import 'package:tutor_vista/auth/model/signupm.dart';
import 'package:tutor_vista/utilities/constants.dart';

class AuthRepository {
  Future<LoginModel> login(String email, String password) async {
    final response = await http.post(
      Uri.parse("${ApiUrl.baseUrl}/login"),
      body: {"email": email, "password": password},
    );

    final data = jsonDecode(response.body);
    final statuscode = response.statusCode;

    print(statuscode.toString());

    if (response.statusCode == 200) {
      return LoginModel.fromJson(data['data']);
    } else {
      throw Exception(data['message']);
    }
  }

  Future<SignupResponseModel> signup({
    required String email,
    required String phone,
    required String password,
    required String role,
  }) async {
    final response = await http.post(
      Uri.parse("${ApiUrl.baseUrl}/signup"),
      body: {
        "email": email,
        "phone": phone,
        "password": password,
        "role": role,
      },
    );

    final data = jsonDecode(response.body);

    if (response.statusCode == 200) {
      return SignupResponseModel.fromJson(data);
    } else {
      throw Exception(data['errors']?.toString() ?? data['message']);
    }
  }
}
