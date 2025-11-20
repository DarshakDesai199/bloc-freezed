part of 'users_bloc.dart';

@freezed
class UsersEvent with _$UsersEvent {
  const factory UsersEvent.subscribeUsers() = _SubscribeUsers;
  const factory UsersEvent.usersUpdated(List<Map<String, dynamic>> users) = _UsersUpdated;
}
