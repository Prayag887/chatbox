import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import 'message_model.dart';

class IsarService {
  late Future<Isar> db;

  IsarService() {
    db = _initDb();
  }

  Future<Isar> _initDb() async {
    final dir = await getApplicationDocumentsDirectory();
    if (Isar.instanceNames.isEmpty) {
      return await Isar.open(
        [MessageModelSchema],
        directory: dir.path,
        inspector: true,
      );
    }
    return Future.value(Isar.getInstance());
  }

  Future<void> saveMessage(MessageModel message) async {
    final isar = await db;
    await isar.writeTxn(() async {
      await isar.messageModels.put(message);
    });
  }

  Future<List<MessageModel>> getMessagesForChat(
    String otherUserId,
    String currentUserId,
  ) async {
    final isar = await db;
    return await isar.messageModels
        .filter()
        .group(
          (q) => q
              .senderIdEqualTo(currentUserId)
              .and()
              .receiverIdEqualTo(otherUserId),
        )
        .or()
        .group(
          (q) => q
              .senderIdEqualTo(otherUserId)
              .and()
              .receiverIdEqualTo(currentUserId),
        )
        .sortByTimestampDesc()
        .findAll();
  }

  Future<List<MessageModel>> getFailedMessages() async {
    final isar = await db;
    return await isar.messageModels
        .filter()
        .statusEqualTo(MessageStatusIndex.failed)
        .findAll();
  }

  Stream<List<MessageModel>> watchMessages(
    String otherUserId,
    String currentUserId,
  ) async* {
    final isar = await db;
    yield* isar.messageModels
        .filter()
        .group(
          (q) => q
              .senderIdEqualTo(currentUserId)
              .and()
              .receiverIdEqualTo(otherUserId),
        )
        .or()
        .group(
          (q) => q
              .senderIdEqualTo(otherUserId)
              .and()
              .receiverIdEqualTo(currentUserId),
        )
        .sortByTimestampDesc()
        .watch(fireImmediately: true);
  }

  Future<void> clearAll() async {
    final isar = await db;
    await isar.writeTxn(() async {
      await isar.clear();
    });
  }
}
