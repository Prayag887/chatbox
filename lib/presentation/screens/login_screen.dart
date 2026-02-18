import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../viewmodels/user_viewmodel.dart';
import '../../core/di/service_locator.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<UserViewModel>(
      create: (_) => UserViewModel(
        ServiceLocator().get(), // LoginUseCase
        ServiceLocator().get(), // UpdateFcmTokenUseCase
        ServiceLocator().get(), // FCMService
      ),
      child: Scaffold(
        body: Center(
          child: Consumer<UserViewModel>(
            builder: (context, vm, child) {
              if (vm.isLoading) {
                return const CircularProgressIndicator();
              }

              if (vm.currentUser != null) {
                // Navigate to home if logged in
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  context.go('/');
                });
              }

              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'ChatBox',
                    style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  const SizedBox(height: 32),
                  ElevatedButton.icon(
                    onPressed: vm.signInAnonymously,
                    icon: const Icon(Icons.login),
                    label: const Text('Enter as Guest'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 32,
                        vertical: 16,
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
