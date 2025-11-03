import '../../../../core/network/http_repository.dart';
import '../../data/models/userModel.dart';

class userRepositories {

  var baseUrl = 'https://crudcrud.com/api/08ecc1f522864b3ea3e88f63d2182b66';
  //get user data
  Future<List<userModel>> getUserProfile() async {
    final url = '$baseUrl/users';

    final response = await HttpRepository.apiRequest(RequestType.get, url);

    if (response.success && response.data != null) {
      final List<dynamic> list = response.data;
      final users = list.map((e) => userModel.fromJson(e)).toList();
      return users;
    } else {
      print("Failed to fetch user users: ${response.message}");
      return [];
    }
  }

  Future<bool> updateUserProfile(userModel user) async {
    final url = '$baseUrl/users/${user.sId}';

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
      print("❌ Failed to update user users: ${response.message}");
      return false;
    }
  }


  Future<bool> deleteUserProfile(String userId) async {
    final url = '$baseUrl/users/$userId';

    final response = await HttpRepository.apiRequest(
      RequestType.delete,
      url,
    );

    if (response.success) {
      return true;
    } else {
      print("Failed to delete user users: ${response.message}");
      return false;
    }
  }

Future<bool> createUserProfile(userModel user) async {
    final url = '$baseUrl/users';

    final response = await HttpRepository.apiRequest(
      RequestType.post,
      url,
      request: user.toJson(),
    );

    if (response.success) {
      return true;
    } else {
      print("Failed to create user users: ${response.message}");
      return false;
    }
  }
}
