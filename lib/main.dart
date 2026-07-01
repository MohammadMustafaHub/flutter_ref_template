import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tmp/firebase/firebase_initilize.dart';
import 'package:flutter_tmp/notifiers/cubit_notifier.dart';
import 'package:flutter_tmp/router/auth_gaurd.dart';
import 'package:flutter_tmp/services/auth/auth_repository.dart';
import 'package:flutter_tmp/states/user/user_cubit.dart';

import 'router/app_router.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  var userCubit = UserCubit(Initial(), authRepository: AuthRepository())
    ..fetchUser();
  final appRouter = AppRouter(authGuard: AuthGuard(auth: userCubit));

  await initializeFirebase();

  runApp(App(userCubit: userCubit, router: appRouter));
}

class App extends StatelessWidget {
  App({super.key, required this.router, required this.userCubit});
  final AppRouter router;
  final UserCubit userCubit;

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: userCubit,
      child: MaterialApp.router(
        title: 'Flutter Demo',
        theme: ThemeData(primarySwatch: Colors.blue),
        routerConfig: router.config(
          reevaluateListenable: CubitListenable(userCubit.stream),
        ),
      ),
    );
  }
}
