import 'package:bloc/bloc.dart';
import 'package:deliboy_user/data/datasources/order_remote_datasource.dart';
import 'package:deliboy_user/data/models/response/order_history_response_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'get_history_event.dart';
part 'get_history_state.dart';
part 'get_history_bloc.freezed.dart';

class GetHistoryBloc extends Bloc<GetHistoryEvent, GetHistoryState> {
  final OrderRemoteDatasource remoteDatasource;
  GetHistoryBloc(this.remoteDatasource) : super(const _Initial()) {
    on<GetHistoryEvent>((event, emit) async {
      emit(const _Loading());
      final response = await remoteDatasource.getOrderHistory();
      response.fold(
        (l) => emit(_Error(l)),
        (r) => emit(_Loaded(r.data ?? [])),
      );
      
    });
  }
}
