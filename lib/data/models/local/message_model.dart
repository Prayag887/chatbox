import 'package:isar/isar.dart';

part 'message_model.g.dart';

@collection
class MessageModel {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String messageId;

  @Index()
  late String senderId;

  @Index()
  late String receiverId;

  late String content;

  @Index()
  late DateTime timestamp;

  @Enumerated(EnumType.ordinal)
  late MessageTypeIndex type;

  @Enumerated(EnumType.ordinal)
  late MessageStatusIndex status;
}

enum MessageTypeIndex { text, image, system }

enum MessageStatusIndex { sending, sent, delivered, read, failed }
