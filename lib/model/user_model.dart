class UserModel {
  bool? success;
  String? token;
  User? user;

  UserModel({this.success, this.token, this.user});

  UserModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    token = json['token'];
    user = json['user'] != null ? new User.fromJson(json['user']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['token'] = this.token;
    if (this.user != null) {
      data['user'] = this.user!.toJson();
    }
    return data;
  }
}

class User {
  int? id;
  String? name;
  String? email;
  String? password;
  String? address;
  String? role;
  bool? googleLogin;
  String? image;
  String? fcmToken;
  String? phone;

  User(
      {this.id,
      this.name,
      this.email,
      this.password,
      this.address,
      this.role,
      this.googleLogin,
      this.image,
      this.fcmToken,
      this.phone});

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    email = json['email'];
    password = json['password'];
    address = json['address'];
    role = json['role'];
    googleLogin = json['googleLogin'];
    image = json['image'];
    fcmToken = json['fcmToken'];
    phone = json['phone'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['email'] = this.email;
    data['password'] = this.password;
    data['address'] = this.address;
    data['role'] = this.role;
    data['googleLogin'] = this.googleLogin;
    data['image'] = this.image;
    data['fcmToken'] = this.fcmToken;
    data['phone'] = this.phone;
    return data;
  }
}
