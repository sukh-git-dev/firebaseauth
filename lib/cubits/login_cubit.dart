import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task/core/auth_repo.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  final AuthRepository repository;

  LoginCubit(this.repository) : super(LoginInitial());

  Future<void> sendLoginOtp({required String email}) async {
    final cleanEmail = email.trim();
    if (cleanEmail.isEmpty) {
      emit(LoginError('Please enter email.'));
      return;
    }

    emit(LoginLoading());
    try {
      await repository.sendOtp(email: cleanEmail);
      final user = await repository.getUser();
      if (user == null) {
        emit(LoginError('Account not found. Please register first.'));
        return;
      }
      emit(LoginOtpSent());
    } catch (e) {
      emit(LoginError(e.toString()));
    }
  }
}
