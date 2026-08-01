import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../data/repositories/auth_repository.dart';

part '../states/splash_state.dart';

class SplashCubit extends Cubit<SplashState> {
  final AuthRepository authRepository;

  SplashCubit(this.authRepository) : super(SplashInitial());

  Future<void> checkAuth() async {
    emit(SplashLoading());
    await Future.delayed(const Duration(seconds: 2));
    final loggedIn = await authRepository.isLoggedIn();
    if (loggedIn) {
      emit(SplashAuthenticated());
    } else {
      emit(SplashUnauthenticated());
    }
  }
}
