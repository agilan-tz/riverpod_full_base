import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_mvvm/core/shared/widgets/corewidget.dart';
import '../../providers/userProvider.dart';
import '../../data/models/userModel.dart';
import '../viewmodels/userViewModel.dart';

class UserView extends ConsumerWidget {
  const UserView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final usersAsync = ref.watch(userProvider);
    final viewModel = ref.read(userProvider.notifier);

    return CoreWidget(
      loadingStatus: usersAsync.isLoading,
      appBar: AppBar(
        title: const Text('Users'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => viewModel.fetchUserProfile(),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.blueAccent,
        icon: const Icon(Icons.add),
        label: const Text("Add User"),
        onPressed: () {
          _showUserDialog(context, viewModel, null);
        },
      ),
      child: usersAsync.when(
        skipLoadingOnReload: false,
        loading: () => const SizedBox(),
        error: (err, _) {
          debugPrint('Error fetching users: $err');
          return Center(
            child: Text('Error: $err', style: const TextStyle(color: Colors.red)),
          );
        },
        data: (users) {
          if (users.isEmpty) {
            return Center(
              child: ElevatedButton.icon(
                icon: const Icon(Icons.add),
                label: const Text("Create User"),
                onPressed: () {
                  _showUserDialog(context, viewModel, null);
                },
              ),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(12),
            itemCount: users.length,
            separatorBuilder: (_, __) => const Divider(),
            itemBuilder: (context, index) {
              final user = users[index];
              return ListTile(
                leading: CircleAvatar(
                  child: Text((user.name ?? 'U').substring(0, 1).toUpperCase()),
                ),
                title: Text(user.name ?? 'No name'),
                subtitle: Text(user.email ?? 'No email'),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit),
                      onPressed: () {
                        _showUserDialog(context, viewModel, user);
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () async {
                        final confirmed = await showDialog<bool>(
                          context: context,
                          builder: (_) => AlertDialog(
                            title: const Text('Delete user'),
                            content: const Text('Are you sure you want to delete this user?'),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context, false),
                                child: const Text('Cancel'),
                              ),
                              TextButton(
                                onPressed: () => Navigator.pop(context, true),
                                child: const Text('Delete'),
                              ),
                            ],
                          ),
                        );

                        if (confirmed == true) {
                          final success = await viewModel.deleteUserProfile(user.sId ?? '');
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(success ? 'User deleted' : 'Delete failed'),
                            ),
                          );
                        }
                      },
                    ),
                  ],
                ),
                onTap: () => _showUserDialog(context, viewModel, user),
              );
            },
          );
        },
      ),
    );
  }

  void _showUserDialog(
      BuildContext context,
      UserViewModel viewModel,
      userModel? user,
      ) {
    final nameController = TextEditingController(text: user?.name ?? '');
    final emailController = TextEditingController(text: user?.email ?? '');

    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: Text(user == null ? 'Create User' : 'Edit User'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(labelText: 'Name'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: emailController,
                decoration: const InputDecoration(labelText: 'Email'),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () async {
                final newUser = userModel(
                  sId: user?.sId,
                  name: nameController.text,
                  email: emailController.text,
                );

                bool success = false;
                if (user == null) {
                  // Create
                  success = await viewModel.createUserProfile(newUser);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(success ? 'User created' : 'Create failed')),
                  );
                } else {
                  // Update
                  success = await viewModel.updateUserProfile(newUser);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(success ? 'User updated' : 'Update failed')),
                  );
                }

                if (success) Navigator.pop(context);
              },
              child: Text(user == null ? 'Create' : 'Save'),
            ),
          ],
        );
      },
    );
  }
}
