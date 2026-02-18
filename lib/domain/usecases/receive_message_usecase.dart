import '../repositories/chat_repository.dart';
import '../entities/message_entity.dart';

class ReceiveMessageUseCase {
  final ChatRepository repository;

  ReceiveMessageUseCase(this.repository);

  Future<void> execute(MessageEntity message) {
    return repository.saveIncomingMessage(message);
  }
}
