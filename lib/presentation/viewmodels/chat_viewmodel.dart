import 'package:flutter/foundation.dart';
import '../../domain/entities/message_entity.dart';
import '../../domain/usecases/get_messages_usecase.dart';
import '../../domain/usecases/send_message_usecase.dart';
import '../../domain/usecases/receive_message_usecase.dart';
import '../../data/datasources/remote/fcm_service.dart';
import 'package:uuid/uuid.dart';

class ChatViewModel extends ChangeNotifier {
  final GetMessagesUseCase _getMessagesUseCase;
  final SendMessageUseCase _sendMessageUseCase;
  final ReceiveMessageUseCase _receiveMessageUseCase;
  final FCMService _fcmService;

  final String _currentUserId;
  final String _otherUserId;
  final String _otherUserToken; // We need this to send messages

  List<MessageEntity> _messages = [];
  List<MessageEntity> get messages => _messages;

  ChatViewModel({
    required GetMessagesUseCase getMessagesUseCase,
    required SendMessageUseCase sendMessageUseCase,
    required ReceiveMessageUseCase receiveMessageUseCase,
    required FCMService fcmService,
    required String currentUserId,
    required String otherUserId,
    required String otherUserToken,
  }) : _getMessagesUseCase = getMessagesUseCase,
       _sendMessageUseCase = sendMessageUseCase,
       _receiveMessageUseCase = receiveMessageUseCase,
       _fcmService = fcmService,
       _currentUserId = currentUserId,
       _otherUserId = otherUserId,
       _otherUserToken = otherUserToken {
    _init();
  }

  void _init() {
    // 1. Listen to local DB changes
    _getMessagesUseCase.execute(_otherUserId, _currentUserId).listen((msgs) {
      _messages = msgs;
      notifyListeners();
    });

    // 2. Listen to incoming FCM messages while screen is active
    // Note: The global handler (if any) might also catch this, but having it here ensures UI updates
    // In a real app, you'd likely have a global service handling this and the DB stream would suffice.
    // However, since we defined "Notifies UI via local state", relying on the DB stream is sufficient!
    // The FCMService -> ReceiveUseCase -> DB -> UI buffer is the correct flow.
    // So we just need to ensure the FCM listener is active globally or somewhere.

    // For this testing app, we'll assume the global main.dart sets up the background handler,
    // but the foreground handler needs to be active.
    _fcmService.onMessage.listen((message) {
      // Only processing if it belongs to this chat or handling globally?
      // Best practice: Global handler saves to DB. DB Stream updates UI.
      // So we don't need to listen here directly for UI updates, just for logging or ensuring save.
      if ((message.senderId == _otherUserId &&
              message.receiverId == _currentUserId) ||
          (message.senderId == _currentUserId &&
              message.receiverId == _otherUserId)) {
        _receiveMessageUseCase.execute(message);
      }
    });
  }

  Future<void> sendMessage(String content) async {
    if (content.trim().isEmpty) return;

    final message = MessageEntity(
      id: const Uuid().v4(),
      senderId: _currentUserId,
      receiverId: _otherUserId,
      content: content,
      timestamp: DateTime.now(),
      type: MessageType.text,
      status: MessageStatus.sending,
    );

    try {
      await _sendMessageUseCase.execute(message, _otherUserToken);
    } catch (e) {
      debugPrint('Failed to send message: $e');
    }
  }
}
