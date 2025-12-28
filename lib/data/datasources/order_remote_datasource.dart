import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;

import '../../core/constants/variables.dart';
import 'auth_local_datasource.dart';
import '../models/request/order_request_model.dart';
import '../models/response/order_response_model.dart';
import '../models/response/order_history_response_model.dart';

class OrderRemoteDatasource {
  Future<Either<String, OrderResponseModel>> order(OrderRequestModel data) async {
    final authData = await AuthLocalDatasource().getAuthData();

    final headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer ${authData.data!.token}',
    };

    final url = Uri.parse('${Variables.baseUrl}/api/order');

    try {
      final response = await http.post(
        url,
        headers: headers,
        body: jsonEncode(data.toMap()), // ✅ encode dari Map, bukan .toJson()
      );

      if (response.statusCode == 201) {
        final decoded = jsonDecode(response.body);
        return Right(OrderResponseModel.fromMap(decoded)); // ✅ fromMap bukan fromJson
      } else {
        final decoded = jsonDecode(response.body);
        return Left(decoded['message'] ?? 'Gagal melakukan order');
      }
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, OrderHistoryResponseModel>> getOrderHistory() async {
    final authData = await AuthLocalDatasource().getAuthData();
    final Map<String, String> headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer ${authData.data!.token}',
    };

    final url = Uri.parse('${Variables.baseUrl}/api/order/user');
    final response = await http.get(
      url,
      headers: headers,
    );

    if (response.statusCode == 200) {
      return Right(OrderHistoryResponseModel.fromJson(response.body));
    } else {
      return Left(response.body);
    }
  }
}
