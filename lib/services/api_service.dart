import 'package:dio/dio.dart';
import '../models/user_model.dart';

class ApiService {
  // Singleton pattern to ensure single instance
  static final ApiService _instance = ApiService._internal();
  factory ApiService() => _instance;
  ApiService._internal();

  // Dio instance for HTTP requests
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://dummyjson.com',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {
        'Content-Type': 'application/json',
      },
    ),
  );

  /// Login user with username and password
  /// Returns UserModel on success
  /// Throws DioException on failure
  Future<UserModel> login({
    required String username,
    required String password,
  }) async {
    try {
      final response = await _dio.post(
        '/auth/login',
        data: {
          'username': username,
          'password': password,
          'expiresInMins': 30, // Optional: token expiration time
        },
      );

      // Check if the response is successful
      if (response.statusCode == 200 && response.data != null) {
        return UserModel.fromJson(response.data);
      } else {
        throw DioException(
          requestOptions: response.requestOptions,
          response: response,
          error: 'Unexpected response format',
        );
      }
    } on DioException catch (e) {
      // Handle different types of errors
      if (e.response != null) {
        // Server returned an error response
        final statusCode = e.response!.statusCode;
        final message = e.response!.data['message'] ?? 'Login failed';
        
        switch (statusCode) {
          case 400:
            throw Exception('Invalid credentials: $message');
          case 401:
            throw Exception('Unauthorized: Invalid username or password');
          case 404:
            throw Exception('User not found');
          case 500:
            throw Exception('Server error. Please try again later');
          default:
            throw Exception('Login failed: $message');
        }
      } else if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        throw Exception('Connection timeout. Please check your internet connection');
      } else if (e.type == DioExceptionType.connectionError) {
        throw Exception('No internet connection. Please check your network');
      } else {
        throw Exception('An unexpected error occurred: ${e.message}');
      }
    } catch (e) {
      throw Exception('An unexpected error occurred: $e');
    }
  }
}
