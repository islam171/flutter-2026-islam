import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/usecase/usecase.dart';
import '../../domain/entities/user.dart';
import '../../domain/usecases/get_users.dart';

part 'user_list_state.dart';

class UserListCubit extends Cubit<UserListState> {
  UserListCubit(this._getUsers) : super(const UserListInitial());
  final GetUsers _getUsers;

  Future<void> load() async {
    emit(const UserListLoading());
    final result = await _getUsers(const NoParams());
    if (isClosed) return;
    result.when(
      success: (users) => emit(UserListLoaded(users)),
      failure: (failure) => emit(UserListError(failure.message)),
    );
  }
}
