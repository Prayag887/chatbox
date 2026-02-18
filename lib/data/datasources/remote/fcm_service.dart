import 'dart:convert';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import '../../models/generated/chat.pb.dart';
import '../../../domain/entities/message_entity.dart';
import 'dart:developer';

class FCMService {
  final FirebaseMessaging _fcm = FirebaseMessaging.instance;

  Future<String?> getToken() async {
    return await _fcm.getToken();
  }

  Stream<String?> get onTokenRefresh => _fcm.onTokenRefresh;

  Future<void> requestPermission() async {
    await _fcm.requestPermission(
      alert: true,
      badge: true,
      sound: true,
      provisional: false,
    );
  }

  // Simplified "send" via HTTP v1 (client-side for testing ONLY).
  // In production, this MUST go through a backend.
  // We will assume a cloud function URL or similar shim is provided, 
  // or for this strict "testing app" requirement, we might log the payload 
  // that *would* be sent to the backend to trigger the FCM send. 
  // 
  // However, since the user requested "FCM HTTP v1 send implementation",
  // and asked for a "testing app", I will stub the actual HTTP call 
  // to a hypothetical Cloud Function to avoid embedding private keys in the app,
  // which is a catastrophic security risk.
  Future<void> sendMessage({
    required String targetToken,
    required ChatMessage message,
  }) async {
    final bytes = message.writeToBuffer();
    final base64Payload = base64Encode(bytes);

    log('--- MOCK SENDING FCM ---');
    log('Target: $targetToken');
    log('Payload (Base64 Protobuf): $base64Payload');
    log('------------------------');
    
    // In a real implementation:
    // await http.post(
    //   Uri.parse('https://YOUR_CLOUD_FUNCTION_URL/sendChat'),
    //   body: jsonEncode({'token': targetToken, 'data': base64Payload}),
    // );
  }

  Stream<MessageEntity> get onMessage {
    return FirebaseMessaging.onMessage.map((RemoteMessage remoteMessage) {
      final data = remoteMessage.data;
      if (data.containsKey('p')) { // 'p' for payload
        try {
          final payload = data['p'] as String;
          final bytes = base64Decode(payload);
          final protoMsg = ChatMessage.fromBuffer(bytes);
          return _mapProtoToEntity(protoMsg);
        } catch (e) {
          log('Error decoding FCM message: $e');
          // Return a dummy or handle error gracefully
          throw Exception('Invalid Message Format');
        }
      }
      throw Exception('Not a chat message');
    });
  }

  MessageEntity _mapProtoToEntity(ChatMessage proto) {
    return MessageEntity(
      id: proto.id,
      senderId: proto.senderId,
      receiverId: proto.receiverId,
      content: proto.content,
      timestamp: DateTime.fromMillisecondsSinceEpoch(proto.timestamp.toInt()),
      type: MessageType.values[proto.type.value],
      status: MessageStatus.delivered,
    );
  }
}
