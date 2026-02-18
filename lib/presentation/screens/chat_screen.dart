import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/chat_viewmodel.dart';
import '../../core/di/service_locator.dart';
import '../../domain/entities/message_entity.dart';
import '../../domain/entities/user_entity.dart'; // To assume user object is passed via GoRouter extra if needed
import '../../domain/usecases/login_usecase.dart'; // Added import
import 'package:intl/intl.dart';

class ChatScreen extends StatefulWidget {
  final String chatId;
  
  const ChatScreen({super.key, required this.chatId});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _textController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _textController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        _scrollController.position.minScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // In a real app, you'd fetch the user's token or details earlier.
    // For this testing app, we assume we can resolve the token OR we just use ID as token
    // (since we are stubbing the send anyway in FCMService).
    // Let's assume the ID *is* the token for this testing phase mock.
    
    // We also need the CURRENT user ID.
    // We access the LoginUseCase which exposes the authState stream.
    
    return StreamBuilder(
      stream: ServiceLocator().get<LoginUseCase>().authState,
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        }
        
        final currentUser = snapshot.data!;
        
        return ChangeNotifierProvider(
          create: (_) => ChatViewModel(
            getMessagesUseCase: ServiceLocator().get(),
            sendMessageUseCase: ServiceLocator().get(),
            receiveMessageUseCase: ServiceLocator().get(),
            fcmService: ServiceLocator().get(),
            currentUserId: currentUser.id,
            otherUserId: widget.chatId, 
            otherUserToken: widget.chatId, // MOCK: Using ID as token for testing
          ),
          child: Scaffold(
            appBar: AppBar(
              title: Text('Chat with ${widget.chatId.substring(0, 4)}...'),
            ),
            body: Column(
              children: [
                Expanded(
                  child: Consumer<ChatViewModel>(
                    builder: (context, vm, child) {
                      return ListView.builder(
                        reverse: true, // Start from bottom
                        controller: _scrollController,
                        itemCount: vm.messages.length,
                        itemBuilder: (context, index) {
                          final msg = vm.messages[index];
                          final isMe = msg.senderId == currentUser.id;
                          return _MessageBubble(message: msg, isMe: isMe);
                        },
                      );
                    },
                  ),
                ),
                _buildMessageInput(context),
              ],
            ),
          ),
        );
      }
    );
  }

  Widget _buildMessageInput(BuildContext context) {
    // We need access to the VM here.
    // Since Consumer is inside Scaffold body, we can't access it easily outside without another Consumer/Builder
    // So we'll use a Builder.
    return Container(
      padding: const EdgeInsets.all(8.0),
      color: Theme.of(context).cardColor,
      child: Builder(
        builder: (context) {
          return Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _textController,
                  decoration: const InputDecoration(
                    hintText: 'Type a message...',
                    border: InputBorder.none,
                  ),
                  onSubmitted: (_) => _sendMessage(context),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.send),
                onPressed: () => _sendMessage(context),
              ),
            ],
          );
        }
      ),
    );
  }

  void _sendMessage(BuildContext context) {
    final text = _textController.text;
    if (text.isNotEmpty) {
      context.read<ChatViewModel>().sendMessage(text);
      _textController.clear();
      _scrollToBottom();
    }
  }
}

class _MessageBubble extends StatelessWidget {
  final MessageEntity message;
  final bool isMe;

  const _MessageBubble({required this.message, required this.isMe});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = isMe ? theme.colorScheme.primaryContainer : theme.colorScheme.surfaceContainerHighest;
    final align = isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start;
    final radius = BorderRadius.only(
      topLeft: const Radius.circular(16),
      topRight: const Radius.circular(16),
      bottomLeft: isMe ? const Radius.circular(16) : Radius.zero,
      bottomRight: isMe ? Radius.zero : const Radius.circular(16),
    );

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Column(
        crossAxisAlignment: align,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color,
              borderRadius: radius,
            ),
            child: Text(
              message.content,
              style: theme.textTheme.bodyLarge,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Text(
              DateFormat('HH:mm').format(message.timestamp),
              style: theme.textTheme.labelSmall,
            ),
          ),
        ],
      ),
    );
  }


