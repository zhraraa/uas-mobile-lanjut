import 'package:flutter/foundation.dart';
import 'package:uas_mobile_lanjut/core/constants/app_route.dart';
import 'package:uas_mobile_lanjut/core/state/view_state.dart';
import 'package:uas_mobile_lanjut/data/repositories/auth_repository.dart';

class SplashViewmodel extends ChangeNotifier {
  SplashViewmodel({AuthRepository? repository})
      : _repository = repository ?? AuthRepository();

  final AuthRepository _repository;

  ViewState _state = ViewState.loading;
  bool _showText = false;
  bool _isLoggedIn = false;
  String? _targetRoute;
  bool _isDisposed = false;

  ViewState get state => _state;
  bool get showText => _showText;
  bool get isLoggedIn => _isLoggedIn;
  String? get targetRoute => _targetRoute;

  Future<void> initialize({
    Duration showTextDelay = const Duration(milliseconds: 3600),
    Duration totalDuration = const Duration(milliseconds: 5200),
  }) async {
    final sessionFuture = _repository.hasSession();

    await Future<void>.delayed(showTextDelay);
    if (_isDisposed) return;

    _showText = true;
    _safeNotify();

    final remaining = totalDuration - showTextDelay;
    if (remaining > Duration.zero) {
      await Future<void>.delayed(remaining);
    }
    if (_isDisposed) return;

    try {
      _isLoggedIn = await sessionFuture;
      _targetRoute = _isLoggedIn ? AppRoutes.home : AppRoutes.login;
    } catch (_) {
      _isLoggedIn = false;
      _targetRoute = AppRoutes.login;
    }

    _state = ViewState.success;
    _safeNotify();
  }

  void _safeNotify() {
    if (!_isDisposed) {
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _isDisposed = true;
    super.dispose();
  }
}
