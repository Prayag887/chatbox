import '../entities/message_entity.dart';

abstract class ChatRepository {
  Stream<List<MessageEntity>> getMessages(
    String otherUserId,
    String currentUserId,
  );
  Future<void> sendMessage(MessageEntity message, String receiverToken);
  Future<void> retryFailedMessages();
  Future<void> saveIncomingMessage(MessageEntity message);
}
