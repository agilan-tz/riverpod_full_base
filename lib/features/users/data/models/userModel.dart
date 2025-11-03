class userModel {
  String? sId;
  String? name;
  String? email;

  userModel({this.sId, this.name, this.email});

  userModel.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    name = json['name'];
    email = json['email'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};

    // Only send _id if it's not null (for update operations)
    if (sId != null) {
      data['_id'] = sId;
    }

    data['name'] = name;
    data['email'] = email;

    return data;
  }
}