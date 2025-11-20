import 'package:bloc_freezed/features/users/presentation/bloc/users_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UsersPage extends StatelessWidget {
  const UsersPage({super.key});

  @override
  Widget build(BuildContext context) {
    /*
    return BlocProvider(
        create: (_) => UsersBloc(UsersRepository())..add(const UsersEvent.subscribeUsers()),
        child: Scaffold(
*/
    return Scaffold(
      appBar: AppBar(title: const Text("Real-time Users")),
      body: BlocBuilder<UsersBloc, UsersState>(
        builder: (context, state) {
          return state.when(
            initial: () => const Center(child: Text("Initializing...")),
            loading: () => const Center(child: CircularProgressIndicator()),
            loaded: (users) => ListView.builder(
              itemCount: users.length,
              itemBuilder: (_, index) {
                final u = users[index];
                return ListTile(title: Text(u["name"] ?? "No Name"), subtitle: Text(u["email"] ?? ""));
              },
            ),
            error: (msg) => Center(child: Text("Error: $msg")),
          );
        },
      ),
    );
  }
}
