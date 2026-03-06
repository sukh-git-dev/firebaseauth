import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task/core/auth_repo.dart';
import 'package:task/models/user_model.dart';

part 'otp_state.dart';

class OtpCubit extends Cubit<OtpState> {
  final AuthRepository repository;

  OtpCubit(this.repository) : super(OtpInitial());

  Future<void> verifyOtp({
    required String otp,
    UserModel? pendingUser,
  }) async {
    final enteredOtp = otp.trim();
    if (enteredOtp.isEmpty) {
      emit(OtpError('Please enter OTP.'));
      return;
    }

    emit(OtpLoading());
    try {
      final isVerified = await repository.verifyOtp(enterOtp: enteredOtp);
      if (!isVerified) {
        emit(OtpError('Invalid OTP.'));
        return;
      }

      if (pendingUser != null) {
        await repository.createUser(pendingUser);
      }
      emit(OtpSuccess());
    } catch (e) {
      emit(OtpError(e.toString()));
    }
  }
}
