import '../../../../shared/models/user.dart';
import '../../../../core/utils/result.dart';
import '../repositories/auth_repository.dart';

class LoginUseCase {
  final AuthRepository _repository;

  LoginUseCase(this._repository);

  Future<Result<User>> call(String email, String password) async {
    if (email.isEmpty || password.isEmpty) {
      return const Error('Email and password are required');
    }

    if (!email.contains('@')) {
      return const Error('Please enter a valid email address');
    }

    return await _repository.login(email, password);
  }
}
