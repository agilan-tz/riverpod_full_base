import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_mvvm/core/network/network_providers.dart';
import 'package:riverpod_mvvm/features/users/data/datasources/users_remote_data_source.dart';
import 'package:riverpod_mvvm/features/users/data/repositories/users_repository_impl.dart';
import 'package:riverpod_mvvm/features/users/domain/repositories/users_repository.dart';
import 'package:riverpod_mvvm/features/users/domain/usecases/get_users.dart';

// Data layer provider
final usersRemoteDataSourceProvider = Provider<UsersRemoteDataSource>((ref) {
  final dio = ref.watch(dioProvider);
  return UsersRemoteDataSourceImpl(dio);
});

// Repository provider (Domain contract implemented by Data layer)
final usersRepositoryProvider = Provider<UsersRepository>((ref) {
  final remoteDataSource = ref.watch(usersRemoteDataSourceProvider);
  return UsersRepositoryImpl(remoteDataSource);
});

// UseCase provider
final getUsersUseCaseProvider = Provider<GetUsers>((ref) {
  final repository = ref.watch(usersRepositoryProvider);
  return GetUsers(repository);
});
