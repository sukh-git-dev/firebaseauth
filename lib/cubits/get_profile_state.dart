part of 'get_profile_cubit.dart';

@immutable
sealed class GetProfileState {}

final class GetProfileInitial extends GetProfileState {}

final class GetProfileLoading extends GetProfileState {}

final class GetProfileLoaded extends GetProfileState {
  final UserModel user;
  GetProfileLoaded(this.user);
}

final class GetProfileError extends GetProfileState {
  final String message;
  GetProfileError(this.message);
}
