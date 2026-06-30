import 'package:flutter_tmp/utils/result.dart';

class AuthRepository {
  Future<Result<void>> fetchUser() async {
    await Future.delayed(const Duration(seconds: 1));
    return const Success<void>(null);
  }

  Future<Result<void>> login() async {
    await Future.delayed(const Duration(seconds: 1));
    return const Success<void>(null);
  }

  Future<Result<void>> confirm(String code) async {
    await Future.delayed(const Duration(seconds: 1));
    return const Success<void>(null);
  }
}
