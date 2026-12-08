import 'package:flutter/foundation.dart';
import 'package:uas_mobile_lanjut/core/network/api_exception.dart';
import 'package:uas_mobile_lanjut/core/state/view_state.dart';
import 'package:uas_mobile_lanjut/data/models/auth_response_model.dart';
import 'package:uas_mobile_lanjut/data/repositories/auth_repository.dart';

class RegisterViewmodel extends ChangeNotifier {
  RegisterViewmodel({AuthRepository? repository}) : _repository = repository ?? AuthRepository();

  final AuthRepository _repository;

  ViewState _state = ViewState.initial;
  String? _errorMessage;
  RegisterResponseModel? _result;
  bool _isObscurePassword = true;
  bool _isObscurePasswordConfirmation = true;

  ViewState get state => _state;
  String? get errorMessage => _errorMessage;
  RegisterResponseModel? get result => _result;
  bool get isLoading => _state == ViewState.loading;
  bool get isObscurePassword => _isObscurePassword;
  bool get isObscurePasswordConfirmation => _isObscurePasswordConfirmation;
  

  Future<bool> register({
    required String name,
    required String email,
    required String phone,
    required String password,
    required String passwordConfirmation
  }) async {
    if (isLoading) return false;

    if (name.trim().isEmpty ||
        email.trim().isEmpty ||
        phone.trim().isEmpty ||
        password.isEmpty ||
        passwordConfirmation.isEmpty) {
      _errorMessage = 'Semua field wajib diisi';
      _state = ViewState.error;
      notifyListeners();

      return false;
    }

    if (password != passwordConfirmation) {
      _errorMessage = 'Password tidak cocok';
      _state = ViewState.error;
      notifyListeners();
      
      return false;
    }

    _state = ViewState.loading;
    _errorMessage = null;
    _result = null;
    notifyListeners();

    try {
      _result = await _repository.register(
        name: name,
        email: email,
        phone: phone,
        password: password,
        passwordConfirmation: passwordConfirmation,
      );

      _state = ViewState.success;
      notifyListeners();

      return true;
    } on ApiException catch (e) {
      _errorMessage = e.fieldErrors?.values.first ?? e.message;
      _state = ViewState.error;
      notifyListeners();
      
      return false;
    } catch (e) {
      _errorMessage = "Terjadi kesalahan server: ${e.toString()}";
      _state = ViewState.error;
      notifyListeners();
      
      return false;
    }
  }

  void togglePasswordVisibility() {
    _isObscurePassword = !_isObscurePassword;
    notifyListeners();
  }

  void togglePasswordConfirmationVisibility() {
    _isObscurePasswordConfirmation = !_isObscurePasswordConfirmation;
    notifyListeners();
  }
}