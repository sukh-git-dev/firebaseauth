import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:task/models/user_model.dart';

class AuthRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  String otp = "111111";
  String currentEmail = "";

  Future<void> sendOtp({required String email}) async {
    await Future.delayed(const Duration(seconds: 1));
    currentEmail = email;
  }

  Future<bool> verifyOtp({required String enterOtp}) async {
    await Future.delayed(const Duration(seconds: 1));
    return otp == enterOtp;
  }

  Future<UserModel> createUser(UserModel user) async {
    await _firestore.collection('users').doc(user.email).set(user.toJson());
    return user;
  }

  Future<UserModel?> getUser() async {
    final doc = await _firestore.collection('users').doc(currentEmail).get();
    if (!doc.exists || doc.data() == null) {
      return null;
    }
    return UserModel.fromJson(doc.data()!);
  }

  Future<UserModel> updateUser(UserModel user) async {
    await _firestore.collection('users').doc(currentEmail).update(user.toJson());
    return user;
  }

  void logout() {
    currentEmail = "";
  }
}
