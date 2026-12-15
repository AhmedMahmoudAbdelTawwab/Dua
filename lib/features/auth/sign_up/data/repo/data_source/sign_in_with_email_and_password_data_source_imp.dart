import 'package:chat_app/core/network/fire_base_result.dart';
import 'package:chat_app/core/shared/entitty/user_entitty.dart';
import 'package:chat_app/core/shared/model/user_dto.dart';
import 'package:chat_app/features/auth/sign_up/data/firebase/firebase_sign_up_with_email_and_password.dart';
import 'package:chat_app/features/auth/sign_up/domain/repo/data_source/sign_in_with_email_and_password_data_source.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: SignInWithEmailAndPasswordDataSource)
class SignInWithEmailAndPasswordDataSourceImp
    implements SignInWithEmailAndPasswordDataSource {
  SignInWithEmailAndPasswordDataSourceImp(
    this._firebaseSignUpWithEmailAndPassword,
  );
  FirebaseSignUpWithEmailAndPassword _firebaseSignUpWithEmailAndPassword;
  @override
  Future<FireBaseResult<UserEntitty>> signInWithEmailAndPassword({
    required String email,
    required String password,
    required String name,
  }) async {
    final result = await _firebaseSignUpWithEmailAndPassword
        .siginWithEnailAndPassword(
          email: email,
          password: password,
          name: name,
        );
    switch (result) {
      case FireBaseSuccess<UserDto>():
        return FireBaseSuccess<UserEntitty>(result.data.toEntitty());
      case FireBaseError<UserDto>():
        return FireBaseError<UserEntitty>(result.message);
    }
  }
}
