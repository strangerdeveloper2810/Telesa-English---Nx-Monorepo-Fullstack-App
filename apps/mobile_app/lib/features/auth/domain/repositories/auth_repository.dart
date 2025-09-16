import '../../../../shared/models/user.dart';
import '../../../../core/utils/result.dart';

abstract class AuthRepository {
  Future<Result<User>> login(String email, String password);
  Future<Result<bool>> logout();
  Future<Result<User?>> getCurrentUser();
  Future<Result<bool>> isLoggedIn();
}
