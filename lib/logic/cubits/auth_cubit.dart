import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../data/prefs/SharedPrefsHelper.dart';
import '../../data/repositories/auth_repository.dart';
import '../../data/models/user.dart';

part '../states/auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepository authRepository;
  AuthCubit(this.authRepository) : super(AuthInitial());

  Future<void> login(String email, String password) async {
    emit(AuthLoading());
    try {
      final user = await authRepository.login(email, password);
      emit(AuthSuccess(user));
    } catch (e) {
      emit(AuthFailure('Login failed'));
    }
  }

  Future<void> setRememberMe(bool status) async{
    await SharedPrefsHelper.setRememberMe(status);
  }
  Future<void> clearData() async{
    await SharedPrefsHelper.clearAll();
  }

  Future<void> signup(String name, String email, String password) async {
    emit(AuthLoading());
    try {
      final user = await authRepository.signup(name, email, password);
      emit(AuthSuccess(user));
    } catch (e) {
      emit(AuthFailure('Signup failed'));
    }
  }
} 