import 'package:chat_app/core/network/fire_base_result.dart';
import 'package:chat_app/core/shared/methods/on_exception_handler.dart';
import 'package:chat_app/core/shared/model/user_dto.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

abstract class SharedMethod {
  static final _fireStoreInstance = FirebaseFirestore.instance;

  static CollectionReference<UserDto> get getCollection => _fireStoreInstance
      .collection("users")
      .withConverter<UserDto>(
        fromFirestore: (snapshot, _) => UserDto.fromJson(snapshot.data()!),
        toFirestore: (user, _) => user.toJson(),
      );

  static Future<FireBaseResult<UserDto>> addUser({
    required UserCredential credential,
    required UserDto user,
  }) async {
    try {
      String userId = credential.user!.uid;
      final docRef = await getCollection.doc(userId).get();
      if (docRef.exists || docRef.data() != null) {
        return FireBaseError<UserDto>("user already exist");
      } else {
        await getCollection.doc(userId).set(user);
      }
      return FireBaseSuccess<UserDto>(user);
    } catch (e) {
      String errorMessage = OnExceptionHandler.getMessage(e);
      return FireBaseError<UserDto>(errorMessage);
    }
  }
}
