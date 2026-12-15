import 'package:chat_app/core/network/fire_base_result.dart';
import 'package:chat_app/core/shared/methods/shared_method.dart';
import 'package:chat_app/core/shared/model/user_dto.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class FirebaseSignUpWithEmailAndPassword {
  Future<FireBaseResult<UserDto>> siginWithEnailAndPassword({
    required String email,
    required String password,
    required String name,
  }) async {
    final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    String userId = credential.user!.uid;
    UserDto user = UserDto(id: userId, name: name, email: email);
    final result = await SharedMethod.addUser(
      credential: credential,
      user: user,
    );
    return result;
  }
}
