import 'package:riverpod_mvvm/core/usecase/usecase.dart';
import 'package:riverpod_mvvm/features/users/domain/entities/user.dart';
import 'package:riverpod_mvvm/features/users/domain/repositories/users_repository.dart';

class GetUsers implements UseCase<List<User>, NoParams> {
  final UsersRepository repository;

  GetUsers(this.repository);

  @override
  Future<List<User>> call(NoParams params) {
    return repository.getUsers();
  }
}
