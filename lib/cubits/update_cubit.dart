import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task/core/auth_repo.dart';
import 'package:task/models/user_model.dart';

part 'update_state.dart';

class UpdateCubit extends Cubit<UpdateState> {
  final AuthRepository repository;

  UpdateCubit(this.repository) : super(UpdateInitial());

  Future<void> updateProfile(UserModel user) async {
    emit(UpdateLoading());
    try {
      final updatedUser = await repository.updateUser(user);
      emit(UpdateSuccess(updatedUser));
    } catch (e) {
      emit(UpdateError(e.toString()));
    }
  }
}
