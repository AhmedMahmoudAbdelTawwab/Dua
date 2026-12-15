import 'package:chat_app/core/shared/entitty/user_entitty.dart';

class UserDto {
  UserDto({this.email, this.name, required this.id});
  late String? email;
  late String? name;
  String? id;
  factory UserDto.fromJson(Map<String, dynamic> json) {
    return UserDto(
      email: json["email"] as String,
      name: json["name"] as String,
      id: json["uid"] as String,
    );
  }
  Map<String, dynamic> toJson() {
    return {"email": email, "name": name, "uid": id};
  }

  UserEntitty toEntitty() {
    return UserEntitty(email: email ?? '', name: name ?? '');
  }
}
