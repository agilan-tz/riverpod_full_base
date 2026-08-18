import 'package:dio/dio.dart';
import 'package:riverpod_mvvm/core/errors/exceptions.dart';
import 'package:riverpod_mvvm/features/users/data/models/user_model.dart';

abstract class UsersRemoteDataSource {
  Future<List<UserModel>> getUsers();
  Future<UserModel> getUserById(int id);
}

class UsersRemoteDataSourceImpl implements UsersRemoteDataSource {
  final Dio dio;

  UsersRemoteDataSourceImpl(this.dio);

  @override
  Future<List<UserModel>> getUsers() async {
    try {
      final response = await dio.get('users');
      if (response.statusCode == 200) {
        final List<dynamic> data = response.data as List<dynamic>;
        return data.map((json) => UserModel.fromJson(json as Map<String, dynamic>)).toList();
      } else {
        throw ServerException('Failed to load users from API');
      }
    } on DioException catch (e) {
      throw ServerException(e.message ?? 'Dio network error');
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<UserModel> getUserById(int id) async {
    try {
      final response = await dio.get('users/$id');
      if (response.statusCode == 200) {
        return UserModel.fromJson(response.data as Map<String, dynamic>);
      } else {
        throw ServerException('User not found');
      }
    } on DioException catch (e) {
      throw ServerException(e.message ?? 'Dio network error');
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}
