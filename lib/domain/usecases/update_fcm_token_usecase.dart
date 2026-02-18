import '../repositories/user_repository.dart';

class UpdateFcmTokenUseCase {
  final UserRepository repository;

  UpdateFcmTokenUseCase(this.repository);

  Future<void> execute(String token) {
    return repository.updateFcmToken(token);
  }
}
