import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_mvvm/core/usecase/usecase.dart';
import 'package:riverpod_mvvm/features/users/domain/entities/user.dart';
import 'package:riverpod_mvvm/features/users/presentation/providers/users_providers.dart';

class UsersViewModel extends AsyncNotifier<List<User>> {
  @override
  Future<List<User>> build() async {
    return _fetchUsers();
  }

  Future<List<User>> _fetchUsers() async {
    final getUsersUseCase = ref.read(getUsersUseCaseProvider);
    return await getUsersUseCase(const NoParams());
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => _fetchUsers());
  }
}


final usersViewModelProvider =
    AsyncNotifierProvider<UsersViewModel, List<User>>(() {
  return UsersViewModel();
});
