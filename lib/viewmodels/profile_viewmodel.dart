import 'package:flutter/foundation.dart';
import 'package:uas_mobile_lanjut/core/network/api_exception.dart';
import 'package:uas_mobile_lanjut/core/state/view_state.dart';
import 'package:uas_mobile_lanjut/data/models/profile_model.dart';
import 'package:uas_mobile_lanjut/data/models/user_model.dart';
import 'package:uas_mobile_lanjut/data/repositories/profile_repository.dart';

// final AuthRepository _authRepository == AuthRepository();
// final SessionStorage _storage == SessionStorage();



class ProfileViewmodel extends ChangeNotifier{
  ProfileViewmodel({ProfileRepository? repository}) : _repository = repository ?? ProfileRepository();

  bool _isAvatarLoading = false;
  bool get isAvatarLoading => _isAvatarLoading;

  final ProfileRepository _repository;
  
  ViewState _state = ViewState.initial;
  String? _errorMessage;
  ProfileResponseModel? _result;

  ViewState get state => _state;
  String? get errorMessage => _errorMessage;
  ProfileResponseModel? get result => _result;
  UserModel? get user => _result?.user;
  ProfileModel? get profile => _result?.profile;
  bool get isLoading => _state == ViewState.loading;

  Future<void> getProfile() async {
    if(isLoading) return;

    _state = ViewState.loading;
    _errorMessage = null;
    notifyListeners();

  try{
    _result = await _repository.getProfile();
    _state = ViewState.success;
  } on ApiException catch(e){
    _errorMessage = e.message;
    _state = ViewState.error;
  }catch(e){
    _errorMessage = 'Terjadi kesalahan tak terduga. Silahkan coba lagi.';
    _state = ViewState.error;
  } finally {
    notifyListeners();
  }

  }
    
Future<bool> updateProfile({
  required String fullName,
  required String email,
  required String phone,
  required String gender,
  required String birthDate,
  required String address,
  required String city,
  required String province,
  required String postalCode,
}) async {
  if (isLoading) return false;

  _state = ViewState.loading;
  _errorMessage = null;
  notifyListeners();

  try {
    _result = await _repository.updateProfile(
      fullName: fullName,
      email: email,
      phone: phone,
      gender: gender,
      birthDate: birthDate,
      address: address,
      city: city,
      province: province,
      postalCode: postalCode,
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
    _errorMessage = 'Terjadi kesalahan tak terduga. Silakan coba lagi.';
    _state = ViewState.error;
    notifyListeners();
    return false;
  }
}

Future<bool> uploadAvatar({ required List<int> fileBytes, required String fileName, }) async {
  if (_isAvatarLoading) return false;

  _isAvatarLoading = true;
  _errorMessage = null;
  notifyListeners();

  try{
    await _repository.uploadAvatar(
      fileBytes: fileBytes,
      fileName: fileName
    );

    _result = await _repository.getProfile();
    _state = ViewState.success;
    return true;
  } on ApiException catch(e){
    _errorMessage = e.message;
    return false;
  } catch (e){
    _errorMessage = "Gagal mengunggah foto profile";
    return false;
  } finally {
    _isAvatarLoading = false;
    notifyListeners();
  }
 }

 Future<bool> deleteAvatar() async {
  if(_isAvatarLoading) return false;

  _isAvatarLoading = true;
  _errorMessage = null;
  notifyListeners();

  try{
    await _repository.deleteAvatar();
    
    _result = await _repository.getProfile();
    _state = ViewState.success;
    return true;
  }on ApiException catch (e){
    _errorMessage = e.message;
    return false;
  } catch (e){
    _errorMessage = "Gagal menghapus foto profile";
    return false;
  } finally {
    _isAvatarLoading = false;
    notifyListeners();
  }
 }

}

