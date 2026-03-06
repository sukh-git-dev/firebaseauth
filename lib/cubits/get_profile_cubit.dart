import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task/core/auth_repo.dart';
import 'package:task/models/user_model.dart';

part 'get_profile_state.dart';

class GetProfileCubit extends Cubit<GetProfileState> {
  final AuthRepository repository;

  GetProfileCubit(this.repository) : super(GetProfileInitial());

  Future<void> fetchProfile() async {
    emit(GetProfileLoading());
    try {
      final user = await repository.getUser();
      if (user == null) {
        emit(GetProfileError('Profile not found.'));
        return;
      }
      emit(GetProfileLoaded(user));
    } catch (e) {
      emit(GetProfileError(e.toString()));
    }
  }
}
