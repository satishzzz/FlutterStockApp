import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:image_picker/image_picker.dart';
import 'package:my_shopping_app/data/models/user_details.dart';

import '../../data/repositories/product_repository.dart';

part '../states/profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final ProductRepository repository;
  final ImagePicker _picker = ImagePicker();

  ProfileCubit(this.repository) : super(ProfileInitial());
  Future<void> getUserDetails(int userId, {File? localProfileImage}) async {
    emit(ProfileLoading());
    try {
      final userDetails = await repository.getUserData(userId);
      emit(ProfileLoaded(user: userDetails, localProfileImage: localProfileImage));
    } catch (e) {
      emit(ProfileError('Failed to load profile'));
    }
  }

  void updateProfileImage(File image) {
    if (state is ProfileLoaded) {
      emit(ProfileLoaded(
        user: (state as ProfileLoaded).user,
        localProfileImage: image,
      ));
    }
  }
}
