import 'package:flutter/foundation.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/usecases/get_all_users_usecase.dart';

class ChatListViewModel extends ChangeNotifier {
  final GetAllUsersUseCase _getAllUsersUseCase;

  List<UserEntity> _users = [];
  List<UserEntity> get users => _users;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  ChatListViewModel(this._getAllUsersUseCase);

  Future<void> loadUsers() async {
    _isLoading = true;
    notifyListeners();
    try {
      final allUsers = await _getAllUsersUseCase.execute();
      _users = allUsers; // In real app, filter out current user
    } catch (e) {
      debugPrint('Error loading users: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
