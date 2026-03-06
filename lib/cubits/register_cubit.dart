import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task/core/auth_repo.dart';
import 'package:task/models/user_model.dart';

part 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  final AuthRepository repository;

  RegisterCubit(this.repository) : super(RegisterInitial());

  Future<void> register({
    required String name,
    required String lastName,
    required String phone,
    required String email,
    required int isProvider,
  }) async {
    final cleanName = name.trim();
    final cleanLastName = lastName.trim();
    final cleanPhone = phone.trim();
    final cleanEmail = email.trim();

    if (cleanName.isEmpty ||
        cleanLastName.isEmpty ||
        cleanPhone.isEmpty ||
        cleanEmail.isEmpty) {
      emit(RegisterError('Please fill all fields.'));
      return;
    }

    emit(RegisterLoading());
    try {
      await repository.sendOtp(email: cleanEmail);
      final user = UserModel(
        name: cleanName,
        lastName: cleanLastName,
        phone: cleanPhone,
        email: cleanEmail,
        address: '',
        pinCode: '',
        isProvider: isProvider,
      );
      emit(RegisterOtpSent(user));
    } catch (e) {
      emit(RegisterError(e.toString()));
    }
  }
}
