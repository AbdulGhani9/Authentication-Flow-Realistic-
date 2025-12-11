import 'dart:async';
import 'package:authenticationflow/data/models/auth_models.dart';
import 'package:dio/dio.dart';

class AuthApiService {
  final Dio dio;
  final String baseUrl;

  AuthApiService({required this.dio, required this.baseUrl}) {
    dio.options.baseUrl = baseUrl;
  }

  Future<AuthResponseModel> login(String email, String password) async {
    if (baseUrl.contains('example.com')) {
      await Future.delayed(const Duration(seconds: 1));
      if (email.isNotEmpty && password.isNotEmpty) {
        final fake = {
          'token': 'fake_jwt_token_${email.hashCode}',
          'userId': 'user_${email.hashCode}',
          'email': email,
        };
        return AuthResponseModel.fromJson(fake);
      } else {
        throw Exception('Invalid credentials (demo)');
      }
    }

    try {
      final response = await dio.post(
        '/login',
        data: {'email': email, 'password': password},
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = response.data;

        if (data is Map<String, dynamic>) {
          return AuthResponseModel.fromJson(data);
        } else {
          throw Exception('Unexpected response format');
        }
      } else {
        throw Exception('Login failed: ${response.statusCode}');
      }
    } on DioException catch (e) {
      final msg = e.response?.data?.toString() ?? e.message;
      throw Exception('Network error: $msg');
    }
  }
}
