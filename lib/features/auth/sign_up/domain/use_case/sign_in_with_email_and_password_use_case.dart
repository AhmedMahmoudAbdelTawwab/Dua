import 'package:chat_app/core/network/fire_base_result.dart';
import 'package:chat_app/core/shared/entitty/user_entitty.dart';
import 'package:chat_app/features/auth/sign_up/domain/repo/repo/sign_in_with_email_and_password_repo.dart';

class SignInWithEmailAndPasswordUseCase {
  SignInWithEmailAndPasswordUseCase(this._inWithEmailAndPasswordRepo);
  SignInWithEmailAndPasswordRepo _inWithEmailAndPasswordRepo;
  Future<FireBaseResult<UserEntitty>> call() =>
      _inWithEmailAndPasswordRepo.signInWithEmailAndPassword();
}
