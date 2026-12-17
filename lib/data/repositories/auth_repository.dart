import 'package:uas_mobile_lanjut/core/storage/session_storage.dart';
import 'package:uas_mobile_lanjut/data/models/auth_response_model.dart';
import 'package:uas_mobile_lanjut/data/services/auth_service.dart';

class AuthRepository {
  AuthRepository({
    AuthService? authService,
    SessionStorage? storage,
  })  : _authService = authService ?? AuthService(),
        _storage = storage ?? SessionStorage();

  final AuthService _authService;
  final SessionStorage _storage;

  Future<bool> hasSession() async {
    final token = await _storage.getToken();
    return token != null && token.trim().isNotEmpty;
  }

  Future<bool> isAdmin() async {
    final role = await _storage.getRole();

    return role == 'admin';
  }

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