import 'package:riverpod_mvvm/features/users/domain/entities/user.dart';

abstract class UsersRepository {
  Future<List<User>> getUsers();
  Future<User> getUserById(int id);
}
