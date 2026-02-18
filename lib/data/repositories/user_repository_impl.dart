import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/user_repository.dart';
import '../datasources/remote/firebase_auth_service.dart';
import '../datasources/remote/firestore_service.dart';

class UserRepositoryImpl implements UserRepository {
  final FirebaseAuthService _authService;
  final FirestoreService _firestoreService;

  UserRepositoryImpl(this._authService, this._firestoreService);

  @override
  Stream<UserEntity?> get currentUser async* {
    yield* _authService.authStateChanges.map((user) {
      if (user == null) return null;
      // In a real app we'd fetch full profile here, for now just basic auth info
      return UserEntity(
        id: user.uid,
        email: user.email,
        displayName: user.displayName,
        photoUrl: user.photoURL,
        lastSeen: DateTime.now(),
      );
    });
  }

  @override
  Future<void> signInAnonymously() async {
    final user = await _authService.signInAnonymously();
    if (user != null) {
      await _firestoreService.saveUser(UserEntity(
        id: user.uid,
        lastSeen: DateTime.now(),
      ));
    }
  }

  @override
  Future<void> signOut() async {
    await _authService.signOut();
  }

  @override
  Future<void> updateFcmToken(String token) async {
    final user = _authService.currentUser;
    if (user != null) {
      await _firestoreService.updateToken(user.uid, token);
    }
  }

  @override
  Future<List<UserEntity>> getAllUsers() async {
    return await _firestoreService.getAllUsers();
  }
}
