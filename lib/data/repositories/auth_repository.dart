import 'package:uas_mobile_lanjut/data/models/auth_response_model.dart';
import 'package:uas_mobile_lanjut/data/services/auth_service.dart';

class AuthRepository {
  AuthRepository({
    AuthService? authService,
  }) : _authService = authService ?? AuthService();

  final AuthService _authService;

  Future<RegisterResponseModel> register({
    required String name,
    required String phone,
    required String email,
    required String password,
    required String passwordConfirmation,
  }) {
    return _authService.register(
      name: name.trim(),
      phone: phone.trim(),
      email: email.trim(),
      password: password,
      passwordConfirmation: passwordConfirmation,
    );
  }

  Future<LoginResponseModel> login({
    required String email,
    required String password,
  }) {
    return _authService.login(
      email: email.trim(),
      password: password
    );
  }

  Future<void> logout() {
    return _authService.logout();
  }

}