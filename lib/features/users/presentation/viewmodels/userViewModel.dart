import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/userModel.dart';
import '../../domain/repositories/userRepositorie.dart';


class UserViewModel extends AsyncNotifier<List<userModel>> {
  final userRepositories _repo = userRepositories();

  @override
  Future<List<userModel>> build() async {
    // Called automatically when provider is first watched
    return await fetchUserProfile();
  }

  Future<List<userModel>> fetchUserProfile() async {
    state = const AsyncLoading();
    //same way but using guard
    state = await AsyncValue.guard(() async {
      final users = await _repo.getUserProfile();
      return users.isNotEmpty ? users : <userModel>[];
    });


    // try {
    //   state = const AsyncLoading();
    //
    //   final users = await _repo.getUserProfile(); // returns List<userModel>
    //
    //   if (users.isNotEmpty) {
    //     state = AsyncData(users);
    //   } else {
    //     // keep an empty list instead of error so UI can show "create" affordance
    //     state = const AsyncData(<userModel>[]);
    //   }
    //   return users;
    // } catch (e, st) {
    //   state = AsyncError(e, st);
    //   return <userModel>[];
    // }
    return state.asData?.value ?? [];
  }

  Future<bool> updateUserProfile(userModel user) async {
    try {
      final success = await _repo.updateUserProfile(user);
      if (success) {
        // update local state list by replacing the matching id
        final current = state.asData?.value ?? [];
        final updated = current.map((u) => (u.sId == user.sId) ? user : u).toList();
        state = AsyncData(updated);
      }
      return success;
    } catch (e) {
      return false;
    }
  }

  Future<bool> deleteUserProfile(String userId) async {
    try {
      final success = await _repo.deleteUserProfile(userId);
      if (success) {
        final current = state.asData?.value ?? [];
        final updated = current.where((u) => u.sId != userId).toList();
        state = AsyncData(updated);
      }
      return success;
    } catch (e) {
      return false;
    }
  }

  Future<bool> createUserProfile(userModel user) async {
    try {

      final success = await _repo.createUserProfile(user);
      if (success) {
        // refresh from server to get any server-assigned ids
        await fetchUserProfile();
      }
      return success;
    } catch (e) {
      return false;
    }
  }
}