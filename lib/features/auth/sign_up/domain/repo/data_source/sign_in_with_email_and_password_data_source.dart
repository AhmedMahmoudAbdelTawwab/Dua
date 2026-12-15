import 'package:chat_app/core/network/fire_base_result.dart';
import 'package:chat_app/core/shared/entitty/user_entitty.dart';

abstract interface class SignInWithEmailAndPasswordDataSource {
  Future<FireBaseResult<UserEntitty>> signInWithEmailAndPassword({
    required String email,
    required String password,
    required String name,
  });
}
