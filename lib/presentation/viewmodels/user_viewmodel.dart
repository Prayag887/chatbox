import 'package:flutter/foundation.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/update_fcm_token_usecase.dart';
import '../../data/datasources/remote/fcm_service.dart';

class UserViewModel extends ChangeNotifier {
  final LoginUseCase _loginUseCase;
  final UpdateFcmTokenUseCase _updateFcmTokenUseCase;
  final FCMService _fcmService;

  UserEntity? _currentUser;
  UserEntity? get currentUser => _currentUser;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  UserViewModel(
    this._loginUseCase,
    this._updateFcmTokenUseCase,
    this._fcmService,
  ) {
    _init();
  }

  void _init() {
    _loginUseCase.authState.listen((user) async {
      _currentUser = user;
      notifyListeners();
      
      if (user != null) {
        await _updateToken();
      }
    });
  }

  Future<void> signInAnonymously() async {
    _isLoading = true;
    notifyListeners();
    try {
      await _loginUseCase.execute();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> _updateToken() async {
    try {
      // 1. Request Permission
      await _fcmService.requestPermission();
      
      // 2. Get Token
      final token = await _fcmService.getToken();
      if (token != null) {
        await _updateFcmTokenUseCase.execute(token);
      }
      
      // 3. Listen for refresh
      _fcmService.onTokenRefresh.listen((newToken) {
         if (newToken != null) {
           _updateFcmTokenUseCase.execute(newToken);
         }
      });
    } catch (e) {
      debugPrint('Error updating FCM token: $e');
    }
  }
}
