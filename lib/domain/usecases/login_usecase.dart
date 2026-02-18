import '../repositories/user_repository.dart';
import '../entities/user_entity.dart';

class LoginUseCase {
  final UserRepository repository;

  LoginUseCase(this.repository);

  Future<void> execute() async {
    return repository.signInAnonymously();
  }

  Stream<UserEntity?> get authState => repository.currentUser;
}
