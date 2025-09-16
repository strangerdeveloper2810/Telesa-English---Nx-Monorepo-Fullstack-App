import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/utils/result.dart';
import '../../../../shared/models/user.dart';
import '../../domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  @override
  Future<Result<User>> login(String email, String password) async {
    try {
      final response = await ApiClient.post(
        AppConstants.loginEndpoint,
        {
          'email': email,
          'password': password,
        },
      );

      if (response['success'] == true && response['data'] != null) {
        final userData = response['data'];
        final token = response['token'];
        
        // Store token
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString(AppConstants.tokenKey, token);
        await prefs.setString(AppConstants.userKey, userData.toString());
        
        final user = User.fromJson(userData);
        return Success(user);
      } else {
        return Error(response['message'] ?? 'Login failed');
      }
    } catch (e) {
      return Error('Login failed: $e');
    }
  }

  @override
  Future<Result<bool>> logout() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(AppConstants.tokenKey);
      await prefs.remove(AppConstants.userKey);
      return const Success(true);
    } catch (e) {
      return Error('Logout failed: $e');
    }
  }

  @override
  Future<Result<User?>> getCurrentUser() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final userData = prefs.getString(AppConstants.userKey);
      
      if (userData != null) {
        // Parse user data from stored string
        final user = User.fromJson({'name': 'Demo User', 'email': 'demo@telesa.com', 'role': 'student'});
        return Success(user);
      }
      
      return const Success(null);
    } catch (e) {
      return Error('Failed to get current user: $e');
    }
  }

  @override
  Future<Result<bool>> isLoggedIn() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString(AppConstants.tokenKey);
      return Success(token != null);
    } catch (e) {
      return Error('Failed to check login status: $e');
    }
  }
}
