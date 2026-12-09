import 'package:flutter/foundation.dart';
import 'package:uas_mobile_lanjut/core/network/api_exception.dart';
import 'package:uas_mobile_lanjut/core/state/view_state.dart';
import 'package:uas_mobile_lanjut/core/storage/session_storage.dart';
import 'package:uas_mobile_lanjut/data/models/auth_response_model.dart';
import 'package:uas_mobile_lanjut/data/repositories/auth_repository.dart';

class LoginViewmodel extends ChangeNotifier {
  LoginViewmodel({AuthRepository? repository})
    : _repository = repository ?? AuthRepository()
    , _storage = SessionStorage();

  final AuthRepository _repository;
  final SessionStorage _storage;

  ViewState _state = ViewState.initial;
  String? _errorMessage;
  LoginResponseModel? _result;
  bool _isObscure = true;
  bool _isChecked = false;

  ViewState get state => _state;
  String? get errorMessage => _errorMessage;
  LoginResponseModel? get result => _result;
  bool get isObscure => _isObscure;
  bool get isLoading => _state == ViewState.loading;
  bool get isChecked => _isChecked;

  Future<bool> login({
    required String email,
    required String password,  
  }) async {
    if (isLoading) return false;

    if (email.isEmpty || password.isEmpty) {
      _errorMessage = 'Email dan Password wajib diisi';
      _state = ViewState.error;
      notifyListeners();

      return false;
    }

    _state = ViewState.loading;
    _errorMessage = null;
    _result = null;
    notifyListeners();

    try {
      _result = await _repository.login(
        email: email,
        password: password
      );

      await _storage.saveToken(_result!.token);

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

  void toggleObscure() {
    _isObscure = !_isObscure;
    notifyListeners();
  }

  void toggleChecked() {
    _isChecked = !_isChecked;
    notifyListeners();
  }
  
}