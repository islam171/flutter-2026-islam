import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/injection.dart';
import '../cubit/user_list_cubit.dart';

class UserListPage extends StatelessWidget {
  const UserListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<UserListCubit>()..load(),
      child: Scaffold(
        appBar: AppBar(title: const Text('Users')),
        body: BlocBuilder<UserListCubit, UserListState>(
          builder: (context, state) => switch (state) {
            UserListInitial() || UserListLoading() =>
              const Center(child: CircularProgressIndicator()),
            UserListError(:final message) => _ErrorView(
                message: message,
                onRetry: () => context.read<UserListCubit>().load(),
              ),
            UserListLoaded(:final users) => RefreshIndicator(
                onRefresh: () => context.read<UserListCubit>().load(),
                child: ListView.separated(
                  itemCount: users.length,
                  separatorBuilder: (_, __) => const Divider(height: 1),
                  itemBuilder: (_, i) => ListTile(
                    leading: CircleAvatar(child: Text(users[i].name[0])),
                    title: Text(users[i].name),
                    subtitle: Text(users[i].email),
                  ),
                ),
              ),
          },
        ),
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.message, required this.onRetry});
  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(message),
            const SizedBox(height: 12),
            FilledButton(onPressed: onRetry, child: const Text('Retry')),
          ],
        ),
      );
}
