import 'package:authenticationflow/core/constants.dart';
import 'package:authenticationflow/data/datasources/auth_api_service.dart';
import 'package:authenticationflow/data/models/auth_models.dart';
import 'package:authenticationflow/domain/repo/auth_repo.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';


class AuthRepositoryImpl implements AuthRepository {
  final AuthApiService apiService;
  final SharedPreferences sharedPreferences;
  final Dio dio;

  AuthRepositoryImpl({
    required this.apiService,
    required this.sharedPreferences,
    required this.dio,
  });

  @override
  Future<AuthResponseModel> login(String email, String password) async {
    final result = await apiService.login(email, password);
    await persistToken(result.token);

    dio.options.headers['Authorization'] = 'Bearer ${result.token}';
    return result;
  }

  @override
  Future<void> persistToken(String token) async {
    await sharedPreferences.setString(Constants.tokenKey, token);
    
    dio.options.headers['Authorization'] = 'Bearer $token';
  }

  @override
  Future<void> clearToken() async {
    await sharedPreferences.remove(Constants.tokenKey);
    dio.options.headers.remove('Authorization');
  }

  @override
  Future<String?> getToken() async {
    return sharedPreferences.getString(Constants.tokenKey);
  }
}
