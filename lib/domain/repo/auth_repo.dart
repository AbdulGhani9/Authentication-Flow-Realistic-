import 'package:authenticationflow/data/models/auth_models.dart';


abstract class AuthRepository {
  Future<AuthResponseModel> login(String email, String password);
  Future<void> persistToken(String token);
  Future<void> clearToken();
  Future<String?> getToken();
}
