import 'package:injectable/injectable.dart';

@singleton
class AuthService {
  bool _authenticated = false;

  bool get isAuthenticated => _authenticated;

  void setAuthenticated(bool value) {
    _authenticated = value;
  }
}
