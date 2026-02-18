import '../../domain/entities/message_entity.dart';
import '../../domain/repositories/chat_repository.dart';
import '../datasources/local/isar_service.dart';
import '../datasources/remote/fcm_service.dart';
import '../models/local/message_model.dart';
import '../models/generated/chat.pb.dart' as proto;
import 'package:uuid/uuid.dart';

class ChatRepositoryImpl implements ChatRepository {
  final IsarService _isarService;
  final FCMService _fcmService;

  ChatRepositoryImpl(this._isarService, this._fcmService);

  @override
  Stream<List<MessageEntity>> getMessages(
    String otherUserId,
    String currentUserId,
  ) {
    return _isarService.watchMessages(otherUserId, currentUserId).map((models) {
      return models
          .map(
            (m) => MessageEntity(
              id: m.messageId,
              senderId: m.senderId,
              receiverId: m.receiverId,
              content: m.content,
              timestamp: m.timestamp,
              type: MessageType.values[m.type.index],
              status: MessageStatus.values[m.status.index],
            ),
          )
          .toList();
    });
  }

  @override
  Future<void> sendMessage(MessageEntity message, String receiverToken) async {
    // 1. Save locally as sending
    final model = MessageModel()
      ..messageId = message.id
      ..senderId = message.senderId
      ..receiverId = message.receiverId
      ..content = message.content
      ..timestamp = message.timestamp
      ..type = MessageTypeIndex.values[message.type.index]
      ..status = MessageStatusIndex.sending;

    await _isarService.saveMessage(model);

    // 2. Convert to Protobuf
    final protoMsg = proto.ChatMessage()
      ..id = message.id
      ..senderId = message.senderId
      ..receiverId = message.receiverId
      ..content = message.content
      ..timestamp = fixnum.Int64(message.timestamp.millisecondsSinceEpoch)
      ..type = proto.ChatMessage_Type.valueOf(message.type.index)!;

    // 3. Send via FCM
    try {
      await _fcmService.sendMessage(
        targetToken: receiverToken,
        message: protoMsg,
      );

      // 4. Update status to sent
      model.status = MessageStatusIndex.sent;
      await _isarService.saveMessage(model);
    } catch (e) {
      model.status = MessageStatusIndex.failed;
      await _isarService.saveMessage(model);
      rethrow;
    }
  }

  @override
  Future<void> retryFailedMessages() async {
    // Find all failed messages or sending messages that are stuck
    // For simplicity, let's retry 'sending' ones that are old, or 'failed' ones.
    // In this repo, we marked them as 'failed' on catch.

    // access isar via service (need to expose query or add method in service)
    // For now, let's add a method in IsarService to get failed messages.
    final failedMessages = await _isarService.getFailedMessages();

    for (final msgModel in failedMessages) {
      // Convert model to entity to reuse logic or just direct send?
      // Direct send logic is embedded in sendMessage.
      // We should construct entity and call sendMessage, but sendMessage creates NEW ID usually?
      // No, sendMessage takes entity.

      final entity = MessageEntity(
        id: msgModel.messageId,
        senderId: msgModel.senderId,
        receiverId: msgModel.receiverId,
        content: msgModel.content,
        timestamp: msgModel.timestamp,
        type: MessageType.values[msgModel.type.index],
        status: MessageStatus.sending, // Reset to sending
      );

      // We need to pass receiver token.
      // In a real app we'd look this up from UserRepo.
      // For this testing app, we assumed Token = UserID or stored in Model?
      // We didn't store receiverToken in MessageModel.
      // We'll use receiverId as token for this mock/testing setup as per ChatScreen logic.

      await sendMessage(entity, msgModel.receiverId);
    }
  }

  @override
  Future<void> saveIncomingMessage(MessageEntity message) async {
    final model = MessageModel()
      ..messageId = message.id
      ..senderId = message.senderId
      ..receiverId = message.receiverId
      ..content = message.content
      ..timestamp = message.timestamp
      ..type = MessageTypeIndex.values[message.type.index]
      ..status = MessageStatusIndex.delivered; // Incoming is delivered

    await _isarService.saveMessage(model);
  }
}
