part of 'user_list_cubit.dart';

sealed class UserListState extends Equatable {
  const UserListState();
  @override
  List<Object?> get props => [];
}

final class UserListInitial extends UserListState {
  const UserListInitial();
}

final class UserListLoading extends UserListState {
  const UserListLoading();
}

final class UserListLoaded extends UserListState {
  const UserListLoaded(this.users);
  final List<User> users;
  @override
  List<Object?> get props => [users];
}

final class UserListError extends UserListState {
  const UserListError(this.message);
  final String message;
  @override
  List<Object?> get props => [message];
}
