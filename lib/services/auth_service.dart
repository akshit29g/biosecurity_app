import '../models/farm.dart';

class AuthService {
  static User? _currentUser;
  
  static User? get currentUser => _currentUser;
  
  static Future<bool> login(String email, String password) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));
    
    // Simple validation
    if (email.isNotEmpty && password.length >= 6) {
      _currentUser = User(
        id: '1',
        name: _getNameFromEmail(email),
        email: email,
      );
      return true;
    }
    return false;
  }
  
  static Future<bool> signup(String name, String email, String password) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));
    
    // Simple validation
    if (name.isNotEmpty && email.isNotEmpty && password.length >= 6) {
      _currentUser = User(
        id: '1',
        name: name,
        email: email,
      );
      return true;
    }
    return false;
  }
  
  static void logout() {
    _currentUser = null;
  }
  
  static String _getNameFromEmail(String email) {
    String name = email.split('@')[0];
    return name.split('.').map((word) => 
      word.isNotEmpty ? word[0].toUpperCase() + word.substring(1) : ''
    ).join(' ');
  }
}