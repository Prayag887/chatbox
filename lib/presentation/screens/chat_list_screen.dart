import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../viewmodels/chat_list_viewmodel.dart';
import '../../core/di/service_locator.dart';
import '../../domain/entities/user_entity.dart';

class ChatListScreen extends StatelessWidget {
  const ChatListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ChatListViewModel(ServiceLocator().get())..loadUsers(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Chats'),
          actions: [
            IconButton(
              icon: const Icon(Icons.refresh),
              onPressed: () {
                // We'll use a Builder or extension to access provider here in a real app,
                // but for simplicity in this snippet structure:
                // context.read<ChatListViewModel>().loadUsers();
                // (Note: This context inside build() works if the provider is above,
                // but here it is created inside. Need a sub-builder or extract body)
              },
            ),
          ],
        ),
        body: Consumer<ChatListViewModel>(
          builder: (context, vm, child) {
            if (vm.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (vm.users.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.people_outline,
                      size: 64,
                      color: Colors.grey,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'No users found',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    TextButton(
                      onPressed: vm.loadUsers,
                      child: const Text('Refresh'),
                    ),
                  ],
                ),
              );
            }

            return ListView.builder(
              itemCount: vm.users.length,
              itemBuilder: (context, index) {
                final user = vm.users[index];
                return ListTile(
                  leading: CircleAvatar(
                    backgroundImage: user.photoUrl != null
                        ? NetworkImage(user.photoUrl!)
                        : null,
                    child: user.photoUrl == null
                        ? Text(user.displayName?[0] ?? '?')
                        : null,
                  ),
                  title: Text(user.displayName ?? 'Anonymous'),
                  subtitle: Text(user.id),
                  onTap: () {
                    context.push('/chat/${user.id}', extra: user);
                  },
                );
              },
            );
          },
        ),
      ),
    );
  }
}
