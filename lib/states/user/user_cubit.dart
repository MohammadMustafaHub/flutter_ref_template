import 'package:flutter_bloc/flutter_bloc.dart';

class UserCubit extends Cubit<UserState> {
  UserCubit(super.initialState);

  Future<void> fetchUser() async {
    emit(Loading());
    try {
      await Future.delayed(const Duration(seconds: 1));
      emit(Unauthenticated());
    } catch (e) {
      emit(FailedToLoad());
    }
  }

  Future<void> login() async {
    emit(Loading());
    try {
      await Future.delayed(const Duration(seconds: 1));
      emit(Authenticated());
    } catch (e) {
      emit(FailedToLoad());
    }
  }

  Future<void> confirm(String code) async {
    emit(Loading());
    try {
      await Future.delayed(const Duration(seconds: 1));
      emit(Authenticated());
    } catch (e) {
      emit(FailedToLoad());
    }
  }
}

abstract class UserState {}

class Initial extends UserState {}

class Loading extends UserState {}

class Authenticated extends UserState {}

class Unauthenticated extends UserState {}

class RequireConfirmation extends UserState {}

class FailedToLoad extends UserState {}

class LoginError extends UserState {}
