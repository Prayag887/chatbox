abstract class UserRepository {
  Stream<UserEntity?> get currentUser;
  Future<void> signInAnonymously();
  Future<void> signOut();
  Future<void> updateFcmToken(String token);
  Future<List<UserEntity>> getAllUsers();
}
