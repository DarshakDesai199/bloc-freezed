import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:bloc_freezed/features/users/data/datasource/users_repository.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'users_event.dart';

part 'users_state.dart';

part 'users_bloc.freezed.dart';

class UsersBloc extends Bloc<UsersEvent, UsersState> {
  final UsersRepository repository;
  StreamSubscription? _usersSubscription;

  UsersBloc(this.repository) : super(const UsersState.initial()) {
    on<_SubscribeUsers>(_onSubscribeUsers);
    on<_UsersUpdated>(_onUsersUpdated);
  }

  Future<void> _onSubscribeUsers(_SubscribeUsers event, Emitter<UsersState> emit) async {
    emit(const UsersState.loading());

    await _usersSubscription?.cancel();

    _usersSubscription = repository.getUsersStream().listen(
      (users) {
        add(UsersEvent.usersUpdated(users));
      },
      onError: (e) {
        emit(UsersState.error(e.toString()));
      },
    );
  }

  void _onUsersUpdated(_UsersUpdated event, Emitter<UsersState> emit) {
    emit(UsersState.loaded(event.users));
  }

  @override
  Future<void> close() {
    _usersSubscription?.cancel();
    return super.close();
  }
}
