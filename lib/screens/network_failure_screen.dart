import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tmp/states/user/user_cubit.dart';

@RoutePage()
class NetworkFailureScreen extends StatelessWidget {
  const NetworkFailureScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.wifi_off_rounded,
                  size: 96,
                  color: Colors.redAccent,
                ),
                const SizedBox(height: 24),
                Text(
                  'Connection lost',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 8),
                const Text(
                  "We couldn't reach the server. Check your internet "
                  'connection and try again.',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                BlocBuilder<UserCubit, UserState>(
                  builder: (context, state) {
                    final isLoading = state is Loading;
                    return ElevatedButton.icon(
                      onPressed: isLoading
                          ? null
                          : () => context.read<UserCubit>().fetchUser(),
                      icon: isLoading
                          ? const SizedBox(
                              height: 18,
                              width: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.refresh),
                      label: const Text('Retry'),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
