part of '../cubits/profile_cubit.dart';

abstract class ProfileState extends Equatable {
  const ProfileState();

  @override
  List<Object?> get props => [];
}

class ProfileInitial extends ProfileState {}

class ProfileLoading extends ProfileState {}

class ProfileLoaded extends ProfileState {
  final UserDetails user;
  final File? localProfileImage;

  const ProfileLoaded({required this.user, this.localProfileImage});

  @override
  List<Object?> get props => [user, localProfileImage];
}

class ProfileError extends ProfileState {
  final String message;

  const ProfileError(this.message);

  @override
  List<Object?> get props => [message];
}
