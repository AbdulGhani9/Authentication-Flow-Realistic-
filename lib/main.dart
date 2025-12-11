import 'package:authenticationflow/data/repo/auth_repo_impl.dart';
import 'package:authenticationflow/domain/repo/auth_repo.dart';
import 'package:authenticationflow/logic/auth_cubit.dart';
import 'package:authenticationflow/presentation/home_screen.dart';
import 'package:authenticationflow/presentation/login_screen.dart';
import 'package:authenticationflow/presentation/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:dio/dio.dart';
import 'data/datasources/auth_api_service.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final sharedPreferences = await SharedPreferences.getInstance();

  // Configure Dio
  final dio = Dio(
    BaseOptions(
      baseUrl: 'https://example.com/api',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {
        'Content-Type': 'application/json',
      },
    ),
  );

  final apiService = AuthApiService(dio: dio, baseUrl: 'https://example.com/api');

  final authRepo = AuthRepositoryImpl(
    apiService: apiService,
    sharedPreferences: sharedPreferences,
    dio: dio,
  );

  runApp(MyApp(authRepository: authRepo));
}

class MyApp extends StatelessWidget {
  final AuthRepository authRepository;

  const MyApp({required this.authRepository});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider.value(
      value: authRepository,
      child: BlocProvider(
        create: (_) => AuthCubit(repository: authRepository),
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Auth Flow Demo (Dio)',
          routes: {
            '/': (context) => SplashScreen(),
            '/login': (context) => LoginScreen(),
            '/home': (context) => HomeScreenPage(),
          },
        ),
      ),
    );
  }
}
