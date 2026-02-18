import '../repositories/chat_repository.dart';
import '../entities/message_entity.dart';

class SendMessageUseCase {
  final ChatRepository repository;

  SendMessageUseCase(this.repository);

  Future<void> execute(MessageEntity message, String receiverToken) {
    return repository.sendMessage(message, receiverToken);
  }
}
