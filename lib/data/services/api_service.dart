import 'dart:io';
import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/auth_response.dart';
import '../models/user_model.dart';
import '../../core/constants/api_constants.dart';
import 'package:first_app/core/utils/navigator_key.dart';
import '../../features/auth/screens/login_screen.dart';

class ApiService {
  final Dio _dio = Dio();

  ApiService() {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final prefs = await SharedPreferences.getInstance();
          final token = prefs.getString('auth_token');
          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          return handler.next(options);
        },
        onError: (DioException e, handler) async {
          final isAuthRoute = e.requestOptions.path.contains('login') || e.requestOptions.path.contains('register');
          
          if (!isAuthRoute && (e.response?.statusCode == 401 || e.response?.statusCode == 403)) {
            final prefs = await SharedPreferences.getInstance();
            await prefs.clear();
            
            final context = navigatorKey.currentContext;
            if (context != null) {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
                (route) => false,
              );
            }
          }
          return handler.next(e);
        },
      ),
    );
  }

  Future<AuthResponse> login(String email, String password) async {
    try {
      final response = await _dio.post(
        ApiConstants.loginUrl,
        data: {
          'email': email,
          'password': password,
        },
      );

      if (response.statusCode == 200) {
        return AuthResponse.fromJson(response.data);
      } else {
        throw Exception('Failed to login: ${response.statusMessage}');
      }
    } catch (e) {
      throw Exception('Error during login: $e');
    }
  }

  Future<AuthResponse> register(String name, String email, String password) async {
    try {
      print("REGISTER URL: ${ApiConstants.registerUrl}");
      final response = await _dio.post(
        ApiConstants.registerUrl,
        data: {
          'name': name.trim(),
        'email': email.trim(),
        'password': password.trim(),
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return AuthResponse.fromJson(response.data);
      } else {
        throw Exception('Failed to register: ${response.statusMessage}');
      }
    } catch (e) {
      throw Exception('Error during registration: $e');
    }
  }

  Future<UserModel> updateProfile(Map<String, dynamic> profileData, {File? imageFile}) async {
    try {
      final formData = FormData();

      formData.files.add(MapEntry(
        'data',
        MultipartFile.fromString(
          jsonEncode(profileData),
          contentType: DioMediaType('application', 'json'),
        ),
      ));

      if (imageFile != null) {
        formData.files.add(MapEntry(
          'image',
          await MultipartFile.fromFile(imageFile.path, filename: 'profile.jpg'),
        ));
      }

      final response = await _dio.post(
        ApiConstants.profileUrl,
        data: formData,
        options: Options(
          validateStatus: (status) => true,
        ),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return UserModel.fromJson(response.data);
      } else if (response.statusCode == 403) {
        throw Exception('Session expired. Please login again.');
      } else {
        throw Exception('Server error: ${response.statusCode}');
      }
    } catch (e) {
      rethrow;
    }
  }
}
