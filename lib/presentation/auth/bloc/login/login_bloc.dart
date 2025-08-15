import 'package:bloc/bloc.dart';
import 'package:deliboy_user/data/datasources/auth_local_datasource.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:deliboy_user/data/datasources/auth_remote_datasource.dart';
import 'package:deliboy_user/data/models/response/auth_response_model.dart';

part 'login_bloc.freezed.dart';
part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final AuthRemoteDatasource authRemoteDatasource;
  LoginBloc(
    this.authRemoteDatasource,
  ) : super(const _Initial()) {
    on<_Login>((event, emit) async {
      emit(const _Loading());
      final result = await authRemoteDatasource.login(
        event.email,
        event.password,
      );
      result.fold((error) => emit(_Error(error)), (data) {
        AuthLocalDatasource().saveAuthData(data);
        emit(_Success(data));
      });
    });
  }
}
