import '../repositories/chat_repository.dart';
import '../entities/message_entity.dart';

class GetMessagesUseCase {
  final ChatRepository repository;

  GetMessagesUseCase(this.repository);

  Stream<List<MessageEntity>> execute(
    String otherUserId,
    String currentUserId,
  ) {
    return repository.getMessages(otherUserId, currentUserId);
  }
}
