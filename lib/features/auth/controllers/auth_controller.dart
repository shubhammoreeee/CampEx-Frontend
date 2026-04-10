import 'dart:io';
import 'dart:async';
import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../data/models/auth_response.dart';
import '../../../data/models/user_model.dart';
import '../../../data/services/api_service.dart';

final apiServiceProvider = Provider((ref) => ApiService());

final authControllerProvider = AsyncNotifierProvider<AuthController, AuthResponse?>(() {
  return AuthController();
});

class AuthController extends AsyncNotifier<AuthResponse?> {
  static const String _tokenKey = 'auth_token';

  @override
  FutureOr<AuthResponse?> build() async {
    return await _checkAuth();
  }

  Future<AuthResponse?> _checkAuth() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString(_tokenKey);
    final userId = prefs.getString('user_id');
    final userName = prefs.getString('user_name');
    final userEmail = prefs.getString('user_email');

    if (token != null && userId != null && userName != null && userEmail != null) {
      // Check if token is expired by decoding JWT
      if (_isTokenExpired(token)) {
        print('AUTH: Token expired, clearing stored auth');
        await prefs.clear();
        return null;
      }

      return AuthResponse(
        id: userId,
        name: userName,
        email: userEmail,
        token: token,
      );
    }
    return null;
  }

  bool _isTokenExpired(String token) {
    try {
      final parts = token.split('.');
      if (parts.length != 3) return true;

      String payload = parts[1];
      switch (payload.length % 4) {
        case 2: payload += '=='; break;
        case 3: payload += '='; break;
      }
      final decoded = utf8.decode(base64Url.decode(payload));
      final data = jsonDecode(decoded);
      final exp = data['exp'] as int?;
      if (exp == null) return true;

      return DateTime.now().isAfter(
        DateTime.fromMillisecondsSinceEpoch(exp * 1000),
      );
    } catch (e) {
      return true;
    }
  }

  Future<void> login(String email, String password) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final response = await ref.read(apiServiceProvider).login(email, password);
      await _saveAuth(response);
      return response;
    });
  }

  Future<void> register(String name, String email, String password) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final response = await ref.read(apiServiceProvider).register(name, email, password);
      await _saveAuth(response);
      print('AUTH: Registered as ${response.email}, token saved');
      return response;
    });
  }

  Future<void> updateProfile(Map<String, dynamic> profileData, {File? imageFile}) async {
    final currentAuth = state.value;
    if (currentAuth == null) throw Exception("Not authenticated");

    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      try {
        final updatedUser = await ref.read(apiServiceProvider).updateProfile(
              profileData,
              imageFile: imageFile,
            );

        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('user_name', updatedUser.name);

        return currentAuth.copyWith(name: updatedUser.name);
      } catch (e) {
        // If 403 or Session expired, clear stale auth so user can re-register
        if (e.toString().contains('Session expired') || e.toString().contains('403')) {
          print('AUTH: Token rejected by server — Clearing state and prefs');
          final prefs = await SharedPreferences.getInstance();
          await prefs.clear();
          state = const AsyncValue.data(null);
        }
        rethrow;
      }
    });
  }

  Future<void> _saveAuth(AuthResponse response) async {
    final prefs = await SharedPreferences.getInstance();
    // Clear everything first to remove any stale data
    await prefs.clear();
    await prefs.setString(_tokenKey, response.token);
    await prefs.setString('user_id', response.id.toString());
    await prefs.setString('user_name', response.name);
    await prefs.setString('user_email', response.email);
    print('AUTH: Saved token for ${response.email}');
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    state = const AsyncValue.data(null);
    print('AUTH: Logged out, all data cleared');
  }
}
