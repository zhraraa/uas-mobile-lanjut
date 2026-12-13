import 'package:uas_mobile_lanjut/core/constants/api_constants.dart';
import 'package:uas_mobile_lanjut/core/network/api_client.dart';
import 'package:uas_mobile_lanjut/data/models/auth_response_model.dart';

class AuthService {
  AuthService({ApiClient? apiClient}) : _apiClient = apiClient ?? ApiClient();

  final ApiClient _apiClient;

  Future<RegisterResponseModel> register({
    required String name,
    required String phone,
    required String email,
    required String password,
    required String passwordConfirmation,
  }) async {
    final response = await _apiClient.post(
      ApiConstants.register,
      body: {
        'name': name,
        'phone': phone,
        'email': email,
        'password': password,
        'password_confirmation': passwordConfirmation,
      },
    );

    return RegisterResponseModel.fromJson(response);
  }

  Future<void> logout() async {
    await _apiClient.post(ApiConstants.logout);
  }

  Future<LoginResponseModel> login({
    required String email,
    required String password,
  }) async {
    final response = await _apiClient.post(
      ApiConstants.login,
      body: {
        'email': email,
        'password': password
      }
    );
    return LoginResponseModel.fromJson(response);
  }
}