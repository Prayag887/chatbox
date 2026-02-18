import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../domain/entities/user_entity.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> saveUser(UserEntity user) async {
    await _firestore.collection('users').doc(user.id).set({
      'email': user.email,
      'displayName': user.displayName,
      'photoUrl': user.photoUrl,
      'fcmToken': user.fcmToken,
      'lastSeen': user.lastSeen.toIso8601String(),
    }, SetOptions(merge: true));
  }
  
  Future<void> updateToken(String userId, String token) async {
     await _firestore.collection('users').doc(userId).update({
      'fcmToken': token,
      'lastSeen': DateTime.now().toIso8601String(),
    });
  }

  Future<UserEntity?> getUser(String userId) async {
    final doc = await _firestore.collection('users').doc(userId).get();
    if (doc.exists && doc.data() != null) {
      final data = doc.data()!;
      return UserEntity(
        id: userId,
        email: data['email'],
        displayName: data['displayName'],
        photoUrl: data['photoUrl'],
        fcmToken: data['fcmToken'],
        lastSeen: DateTime.parse(data['lastSeen']),
      );
    }
    return null;
  }

  Future<List<UserEntity>> getAllUsers() async {
    final snapshot = await _firestore.collection('users').get();
    return snapshot.docs.map((doc) {
      final data = doc.data();
      return UserEntity(
        id: doc.id,
        email: data['email'],
        displayName: data['displayName'],
        photoUrl: data['photoUrl'],
        fcmToken: data['fcmToken'],
        lastSeen: DateTime.parse(data['lastSeen']),
      );
    }).toList();
  }
}
