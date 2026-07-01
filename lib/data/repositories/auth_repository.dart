import 'package:dio/dio.dart';
import '../../core/constants/api_endpoints.dart';
import '../../core/network/api_client.dart';
import '../../core/network/api_exception.dart';
import '../../core/storage/secure_storage_service.dart';
import '../models/auth_response_model.dart';
import '../models/user_model.dart';

class AuthRepository {
  final ApiClient _apiClient;
  final SecureStorageService _storage;

  AuthRepository({ApiClient? apiClient, SecureStorageService? storage})
      : _apiClient = apiClient ?? ApiClient(),
        _storage = storage ?? SecureStorageService();

  Future<AuthResponseModel> login({
    required String username,
    required String password,
  }) async {
    try {
      final response = await _apiClient.post(
        ApiEndpoints.login,
        data: {
          'username': username,
          'password': password,
        },
      );

      final data = response.data is Map<String, dynamic>
          ? response.data as Map<String, dynamic>
          : <String, dynamic>{};
      final auth = AuthResponseModel.fromJson(data);

      if (auth.token.isNotEmpty) {
        await _storage.saveToken(auth.token);
      }
      if (auth.refreshToken != null) {
        await _storage.saveRefreshToken(auth.refreshToken!);
      }
      if (auth.user != null) {
        await _storage.saveUserData(auth.user!.toJsonString());
      }

      return auth;
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  Future<UserModel?> fetchCurrentUser() async {
    try {
      final response = await _apiClient.get(ApiEndpoints.me);
      final data = response.data;
      if (data is Map<String, dynamic>) {
        final user = UserModel.fromJson(data);
        await _storage.saveUserData(user.toJsonString());
        return user;
      }
      return null;
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  Future<void> logout() async {
    try {
      await _apiClient.post(ApiEndpoints.logout);
    } on DioException catch (_) {
      // Ignore server logout errors; we clear local state regardless.
    } finally {
      await _storage.clearAll();
    }
  }

  Future<UserModel?> getCachedUser() async {
    final raw = await _storage.getUserData();
    if (raw == null || raw.isEmpty) return null;
    try {
      return UserModel.fromJsonString(raw);
    } catch (_) {
      return null;
    }
  }

  Future<bool> hasValidSession() async {
    final token = await _storage.getToken();
    return token != null && token.isNotEmpty;
  }
}
