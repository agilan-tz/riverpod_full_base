import 'package:riverpod_mvvm/core/errors/exceptions.dart';
import 'package:riverpod_mvvm/core/errors/failures.dart';
import 'package:riverpod_mvvm/features/users/data/datasources/users_remote_data_source.dart';
import 'package:riverpod_mvvm/features/users/domain/entities/user.dart';
import 'package:riverpod_mvvm/features/users/domain/repositories/users_repository.dart';

class UsersRepositoryImpl implements UsersRepository {
  final UsersRemoteDataSource remoteDataSource;

  UsersRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<User>> getUsers() async {
    try {
      final userModels = await remoteDataSource.getUsers();
      return userModels.map((model) => model.toEntity()).toList();
    } on ServerException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw UnknownFailure(e.toString());
    }
  }

  @override
  Future<User> getUserById(int id) async {
    try {
      final userModel = await remoteDataSource.getUserById(id);
      return userModel.toEntity();
    } on ServerException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw UnknownFailure(e.toString());
    }
  }
}
