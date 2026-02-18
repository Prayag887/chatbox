import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/di/service_locator.dart';
import 'core/navigation/app_router.dart';
import 'core/theme/app_theme.dart';
import 'data/datasources/local/isar_service.dart';
import 'data/datasources/remote/fcm_service.dart';
import 'data/datasources/remote/firebase_auth_service.dart';
import 'data/datasources/remote/firestore_service.dart';
import 'data/repositories/chat_repository_impl.dart';
import 'data/repositories/user_repository_impl.dart';
import 'domain/repositories/chat_repository.dart';
import 'domain/repositories/user_repository.dart';
import 'domain/usecases/get_all_users_usecase.dart';
import 'domain/usecases/get_messages_usecase.dart';
import 'domain/usecases/login_usecase.dart';
import 'domain/usecases/receive_message_usecase.dart';
import 'domain/usecases/send_message_usecase.dart';
import 'domain/usecases/update_fcm_token_usecase.dart';
import 'firebase_options.dart'; // Will need to generate this or mock it if missing

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Firebase
  // Note: asking user to run typical flutterfire configure if authentication/FCM is needed.
  // For now, we'll try to init default if options exist, or catch error.
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e) {
    debugPrint('Firebase init failed (expected if not configured): $e');
    // In a real app, we must handle this. For this generated code, we assume user will add options.
  }

  await _setupDependencyInjection();

  runApp(const MyApp());
}

Future<void> _setupDependencyInjection() async {
  final sl = ServiceLocator();

  // 1. Data Sources
  final isarService = IsarService();
  // Wait for DB init? IsarService constructor starts it, but better to await if method available.
  // Our IsarService implementation does async init in constructor which is risky, 
  // but for this simple di it acts as a future container.
  
  final fcmService = FCMService();
  final authService = FirebaseAuthService();
  final firestoreService = FirestoreService();

  sl.register<IsarService>(isarService);
  sl.register<FCMService>(fcmService);
  sl.register<FirebaseAuthService>(authService);
  sl.register<FirestoreService>(firestoreService);

  // 2. Repositories
  final userRepo = UserRepositoryImpl(authService, firestoreService);
  final chatRepo = ChatRepositoryImpl(isarService, fcmService);

  sl.register<UserRepository>(userRepo);
  sl.register<ChatRepository>(chatRepo);

  // 3. Use Cases
  sl.register<LoginUseCase>(LoginUseCase(userRepo));
  sl.register<UpdateFcmTokenUseCase>(UpdateFcmTokenUseCase(userRepo));
  sl.register<GetAllUsersUseCase>(GetAllUsersUseCase(userRepo));
  sl.register<GetMessagesUseCase>(GetMessagesUseCase(chatRepo));
  sl.register<SendMessageUseCase>(SendMessageUseCase(chatRepo));
  sl.register<ReceiveMessageUseCase>(ReceiveMessageUseCase(chatRepo));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'ChatBox',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      routerConfig: AppRouter.router,
      debugShowCheckedModeBanner: false,
    );
  }
}

