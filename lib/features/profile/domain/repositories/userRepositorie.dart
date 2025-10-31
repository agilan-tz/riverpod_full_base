import 'package:riverpod_mvvm/features/profile/data/models/userModel.dart';
import '../../../../core/network/http_repository.dart';

class userRepositories {
  //get user data
  Future<List<userModel>> getUserProfile() async {
    const url = 'https://crudcrud.com/api/d1f59ec7d6b54207b5102fe47a8095e8/users';

    final response = await HttpRepository.apiRequest(RequestType.get, url);

    if (response.success && response.data != null) {
      final List<dynamic> list = response.data;
      final users = list.map((e) => userModel.fromJson(e)).toList();
      return users;
    } else {
      print("Failed to fetch user profile: ${response.message}");
      return [];
    }
  }

  Future<bool> updateUserProfile(userModel user) async {
    final url = 'https://crudcrud.com/api/d1f59ec7d6b54207b5102fe47a8095e8/users/${user.sId}';

    // Remove ID from request body because CrudCrud does not accept `_id`
    final Map<String, dynamic> data = user.toJson()
      ..remove('_id')
      ..remove('sId'); // just in case your model uses sId instead

    final response = await HttpRepository.apiRequest(
      RequestType.put,
      url,
      request: data,
    );

    if (response.success) {
      return true;
    } else {
      print("❌ Failed to update user profile: ${response.message}");
      return false;
    }
  }


  Future<bool> deleteUserProfile(String userId) async {
    final url = 'https://crudcrud.com/api/d1f59ec7d6b54207b5102fe47a8095e8/users/$userId';

    final response = await HttpRepository.apiRequest(
      RequestType.delete,
      url,
    );

    if (response.success) {
      return true;
    } else {
      print("Failed to delete user profile: ${response.message}");
      return false;
    }
  }

Future<bool> createUserProfile(userModel user) async {
    const url = 'https://crudcrud.com/api/d1f59ec7d6b54207b5102fe47a8095e8/users';

    final response = await HttpRepository.apiRequest(
      RequestType.post,
      url,
      request: user.toJson(),
    );

    if (response.success) {
      return true;
    } else {
      print("Failed to create user profile: ${response.message}");
      return false;
    }
  }
}
