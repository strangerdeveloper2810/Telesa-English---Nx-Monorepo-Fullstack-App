import 'package:flutter/material.dart';
import '../../../../shared/models/user.dart';
import '../../../../core/utils/result.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../data/repositories/auth_repository_impl.dart';

class AuthProvider extends ChangeNotifier {
  final LoginUseCase _loginUseCase;
  User? _currentUser;
  bool _isLoading = false;
  String? _error;

  AuthProvider() : _loginUseCase = LoginUseCase(AuthRepositoryImpl());

  User? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isLoggedIn => _currentUser != null;

  Future<void> login(String email, String password) async {
    _setLoading(true);
    _clearError();

    final result = await _loginUseCase(email, password);
    
    result.when(
      success: (user) {
        _currentUser = user;
        notifyListeners();
      },
      error: (message) {
        _setError(message);
      },
    );

    _setLoading(false);
  }

  Future<void> logout() async {
    _currentUser = null;
    notifyListeners();
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _setError(String error) {
    _error = error;
    notifyListeners();
  }

  void _clearError() {
    _error = null;
    notifyListeners();
  }
}
