import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile/core/api/dio_client.dart';
import 'package:mobile/core/api/endpoints.dart';
import 'package:mobile/features/auth/data/user_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

final authServiceProvider = Provider((ref) => AuthService(ref.read(dioProvider)));

class AuthService {
  final Dio _dio;

  AuthService(this._dio);

  Future<String?> login(String email, String password) async {
    try {
      final response = await _dio.post(Endpoints.login, data: {
        'email': email,
        'password': password,
        'device_name': 'flutter_mobile_app',
      });

      if (response.statusCode == 200) {
        final token = response.data['token'];
        // The Laravel API likely returns the token in a different format based on Sanctum setup
        // Adjust based on your API response structure
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('auth_token', token);
        return token;
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 422) {
        throw Exception(e.response?.data['message'] ?? 'Validation failed');
      }
      throw Exception('Login failed. Please check your credentials.');
    }
    return null;
  }

  Future<User?> getMe() async {
    try {
      final response = await _dio.get(Endpoints.me);
      if (response.statusCode == 200) {
        return User.fromJson(response.data['user']);
      }
    } catch (_) {
      return null;
    }
    return null;
  }

  Future<void> logout() async {
    try {
      await _dio.post(Endpoints.logout);
    } finally {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('auth_token');
    }
  }
}
