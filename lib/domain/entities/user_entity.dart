import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final String id;
  final String? email;
  final String? displayName;
  final String? photoUrl;
  final String? fcmToken;
  final DateTime lastSeen;

  const UserEntity({
    required this.id,
    this.email,
    this.displayName,
    this.photoUrl,
    this.fcmToken,
    required this.lastSeen,
  });

  @override
  List<Object?> get props => [
    id,
    email,
    displayName,
    photoUrl,
    fcmToken,
    lastSeen,
  ];
}
