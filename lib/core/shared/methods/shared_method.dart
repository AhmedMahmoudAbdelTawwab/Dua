import 'package:chat_app/core/network/fire_base_result.dart';
import 'package:chat_app/core/shared/methods/on_exception_handler.dart';
import 'package:chat_app/core/shared/model/user_dto.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class SharedMethod {
  final _firebaseAuthInstance = FirebaseAuth.instance;
  final _fireStoreInstance = FirebaseFirestore.instance;

  Future<FireBaseResult<UserDto>> addUser({
    required String email,
    required String password,
    required String name,
  }) async {
    try {
      final UserCredential credential = await _firebaseAuthInstance
          .createUserWithEmailAndPassword(email: email, password: password);
      final String uid = credential.user!.uid;
      final CollectionReference<UserDto> collection = _fireStoreInstance
          .collection("users")
          .withConverter<UserDto>(
            fromFirestore: (snapshot, _) => UserDto.fromJson(snapshot.data()!),
            toFirestore: (user, _) => user.toJson(),
          );
      UserDto user;
      final docRef = await collection.doc(uid).get();
      if (docRef.exists || docRef.data() != null) {
        return FireBaseError<UserDto>("user already exist");
      } else {
        user = UserDto(id: uid, name: name, email: email);
        await collection.doc(uid).set(user);
      }
      return FireBaseSuccess<UserDto>(user);
    } catch (e) {
      String errorMessage = OnExceptionHandler.getMessage(e);
      return FireBaseError<UserDto>(errorMessage);
    }
  }
}
