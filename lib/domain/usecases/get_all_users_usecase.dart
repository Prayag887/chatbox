import '../repositories/user_repository.dart';
import '../entities/user_entity.dart';

class GetAllUsersUseCase {
  final UserRepository repository;

  GetAllUsersUseCase(this.repository);

  Future<List<UserEntity>> execute() {
    return repository.getAllUsers();
  }
}
