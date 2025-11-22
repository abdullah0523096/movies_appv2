class UserModel {
  final int? id;
  final String? username;
  final String? email;
  final String? image;
  final String? message;
  UserModel({
    this.id,
    this.username,
    this.email,
    this.image,
    this.message,
  });
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json["id"],
      username: json["username"],
      email: json["email"],
      image: json["image"],
      message: json["message"],
    );
  }
}