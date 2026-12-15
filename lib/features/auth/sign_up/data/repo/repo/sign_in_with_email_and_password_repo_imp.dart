import 'package:chat_app/core/network/fire_base_result.dart';
import 'package:chat_app/core/shared/entitty/user_entitty.dart';
import 'package:chat_app/features/auth/sign_up/domain/repo/data_source/sign_in_with_email_and_password_data_source.dart';
import 'package:chat_app/features/auth/sign_up/domain/repo/repo/sign_in_with_email_and_password_repo.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: SignInWithEmailAndPasswordRepo)
class SignInWithEmailAndPasswordRepoImp
    implements SignInWithEmailAndPasswordRepo {
  SignInWithEmailAndPasswordRepoImp(this._signInWithEmailAndPasswordDataSource);
  SignInWithEmailAndPasswordDataSource _signInWithEmailAndPasswordDataSource;
  @override
  Future<FireBaseResult<UserEntitty>> signInWithEmailAndPassword({
    required String email,
    required String password,
    required String name,
  }) => _signInWithEmailAndPasswordDataSource.signInWithEmailAndPassword(
    email: email,
    password: password,
    name: name,
  );
}
