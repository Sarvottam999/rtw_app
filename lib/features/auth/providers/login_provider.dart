import 'package:flutter/foundation.dart';

class LoginProvider extends ChangeNotifier {
  String _email = '';
  String _password = '';
  bool _obscure = true;
  bool _remember = true;
  bool _submitted = false;

  bool get obscure => _obscure;
  bool get remember => _remember;

  String? get emailError {
    if (!_submitted) return null;
    return RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(_email.trim())
        ? null
        : 'Enter a valid email address';
  }

  String? get passwordError {
    if (!_submitted) return null;
    return _password.isEmpty ? 'Enter your password' : null;
  }

  void setEmail(String v) {
    _email = v;
    if (_submitted) notifyListeners();
  }

  void setPassword(String v) {
    _password = v;
    if (_submitted) notifyListeners();
  }

  void toggleObscure() {
    _obscure = !_obscure;
    notifyListeners();
  }

  void toggleRemember() {
    _remember = !_remember;
    notifyListeners();
  }

  /// Returns true when the form is valid.
  bool submit() {
    _submitted = true;
    notifyListeners();
    return emailError == null && passwordError == null;
  }
}
