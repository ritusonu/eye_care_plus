import '../models/user_model.dart';
class AuthService {
  static UserModel? _currentUser;

  static void register(UserModel user) {
    _currentUser = user;
  }

  static UserModel? login(String email, String password) {
    if (_currentUser == null) return null;

    if (_currentUser!.email == email &&
        _currentUser!.password == password) {
      return _currentUser;
    }
    return null;
  }
}
