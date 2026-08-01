import '../models/user.dart';
import '../prefs/SharedPrefsHelper.dart';

class AuthRepository {
  Future<User> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));
    // Simulate login
    return User(
      id: '1',
      name: 'Test User',
      email: email,
      token: 'mock_token_123',
    );
  }

  Future<User> signup(String name, String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));
    // Simulate signup
    return User(
      id: '2',
      name: name,
      email: email,
      token: 'mock_token_456',
    );
  }

  Future<bool> isLoggedIn() async {
    // Simulate checking for a token
    await Future.delayed(const Duration(milliseconds: 500));
    bool remember = SharedPrefsHelper.getRememberMe();

    return remember;
  }
} 