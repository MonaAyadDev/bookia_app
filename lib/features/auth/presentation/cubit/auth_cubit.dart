import 'package:bookia_app/features/auth/data/models/auth_params.dart';
import 'package:bookia_app/features/auth/data/repositories/auth_repo.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final nameController = TextEditingController();
  final passwordConfirmationController = TextEditingController();
  final newPassController = TextEditingController();
  final verifyCodeController = TextEditingController();
    final phoneController = TextEditingController();


  Future<void> login() async {
    emit(AuthLoading());
    final response = await AuthRepo.signin(
      AuthParams(
        email: emailController.text,
        password: passwordController.text,
      ),
    );
    if (response != null) {
      emit(AuthSuccess());
    } else {
      emit(AuthError());
    }
  }

  Future<void> forgotPassword() async {
    emit(AuthLoading());
    final response = await AuthRepo.forgetPassword(
      AuthParams(email: emailController.text),
    );
    if (response != null) {
      emit(AuthSuccess());
    } else {
      emit(AuthError());
    }
  }

  Future<void> otpVeritation() async {
    emit(AuthLoading());
    final response = await AuthRepo.verifyResetCode(
      AuthParams(verifyCode: verifyCodeController.text),
    );
    if (response != null) {
      emit(AuthSuccess());
    } else {
      emit(AuthError());
    }
  }

  Future<void> resetPassword() async {
    emit(AuthLoading());
    final response = await AuthRepo.resetPassword(
      AuthParams(
        email: emailController.text,
        newPassword: newPassController.text,
        newPasswordConfirmation: passwordConfirmationController.text,
      ),
    );
    if (response != null) {
      emit(AuthSuccess());
    } else {
      emit(AuthError());
    }
  }

  Future<void> register() async {
    emit(AuthLoading());
    final response = await AuthRepo.signup(
      AuthParams(
        email: emailController.text,
        name: nameController.text,
        password: passwordController.text,
        newPasswordConfirmation: passwordConfirmationController.text,
        phone: phoneController.text
      ),
    );
    if (response != null) {
      emit(AuthSuccess());
    } else {
      emit(AuthError());
    }
  }
}
