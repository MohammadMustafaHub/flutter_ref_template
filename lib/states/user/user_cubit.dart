import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tmp/services/auth/auth_repository.dart';

class UserCubit extends Cubit<UserState> {
  UserCubit(super.initialState, {required this.authRepository});

  final AuthRepository authRepository;

  Future<void> fetchUser() async {
    emit(Loading());
    final result = await authRepository.fetchUser();
    result.when(
      ok: (_) => emit(Unauthenticated()),
      err: (_) => emit(FailedToLoad()),
    );
  }

  Future<void> login() async {
    emit(Loading());
    final result = await authRepository.login();
    result.when(
      ok: (_) => emit(Authenticated()),
      err: (_) => emit(FailedToLoad()),
    );
  }

  Future<void> confirm(String code) async {
    emit(Loading());
    final result = await authRepository.confirm(code);
    result.when(
      ok: (_) => emit(Authenticated()),
      err: (_) => emit(FailedToLoad()),
    );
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
