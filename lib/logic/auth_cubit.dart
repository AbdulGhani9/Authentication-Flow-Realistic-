import 'package:authenticationflow/domain/repo/auth_repo.dart';
import 'package:authenticationflow/logic/auth_state.dart';
import 'package:bloc/bloc.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepository repository;

  AuthCubit({required this.repository}) : super(AuthInitial());

  Future<void> checkAuthStatus() async {
    try {
      emit(AuthLoading());
      final token = await repository.getToken();
      if (token != null && token.isNotEmpty) {
        emit(Authenticated(token: token));
      } else {
        emit(Unauthenticated());
      }
    } catch (e) {
      emit(Unauthenticated());
    }
  }

  Future<void> login(String email, String password) async {
    try {
      emit(AuthLoading());
      final resp = await repository.login(email, password);
      emit(Authenticated(token: resp.token));
    } catch (e) {
      emit(AuthError(message: e.toString()));
      emit(Unauthenticated());
    }
  }

  Future<void> logout() async {
    await repository.clearToken();
    emit(Unauthenticated());
  }
}
