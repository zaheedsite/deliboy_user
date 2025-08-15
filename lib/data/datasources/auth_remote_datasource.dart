import 'dart:convert';

import 'package:dartz/dartz.dart';

import 'package:http/http.dart' as http;

import '../../core/constants/variables.dart';
import '../models/request/register_request_model.dart';
import '../models/response/auth_response_model.dart';
import '../models/response/register_response_model.dart';
import 'auth_local_datasource.dart';

class AuthRemoteDatasource {
  Future<Either<String, RegisterResponseModel>> register(
      RegisterRequestModel requestModel) async {
    final Map<String, String> headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };

    final url = Uri.parse('${Variables.baseUrl}/api/user/register');
    final response = await http.post(
      url,
      headers: headers,
      body: requestModel.toJson(),
    );

    if (response.statusCode == 201) {
      return Right(RegisterResponseModel.fromJson(response.body));
    } else {
      return Left(response.body);
    }
  }

  Future<Either<String, AuthResponseModel>> login(
    String email,
    String password,
  ) async {
    final header = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };

    final url = Uri.parse('${Variables.baseUrl}/api/login');
    final response = await http.post(
      url,
      body: jsonEncode(
        {'email': email, 'password': password},
      ),
      headers: header,
    );

    if (response.statusCode == 200) {
      return Right(AuthResponseModel.fromJson(response.body));
    } else {
      return Left(response.body);
    }
  }

  Future<Either<String, String>> logout() async {
    final authData = await AuthLocalDatasource().getAuthData();
    final header = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer ${authData.data!.token}',
    };

    final url = Uri.parse('${Variables.baseUrl}/api/logout');
    final response = await http.post(
      url,
      headers: header,
    );

    if (response.statusCode == 200) {
      return const Right('Logout success');
    } else {
      return Left(response.body);
    }


  }

  Future<Either<String, User>> getUser() async {
    final authData = await AuthLocalDatasource().getAuthData();
    final header = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer ${authData.data!.token}',
    };

    final url = Uri.parse('${Variables.baseUrl}/api/user');
    final response = await http.get(
      url,
      headers: header,
    );

    if (response.statusCode == 200) {
      return Right(User.fromJson(response.body));
    } else {
      return Left(response.body);
    }
  } 

  //updateLatLong
  Future<Either<String, User>> updateLatLong(double latitude, double longitude, String address,) async {
    final authData = await AuthLocalDatasource().getAuthData();
    final header = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer ${authData.data!.token}',
    };

    final url = Uri.parse('${Variables.baseUrl}/api/user/update-latlong');
    final response = await http.put(
      url,
      headers: header,
      body: jsonEncode(
        {'latlong': '$latitude,$longitude',
        'address': address},
      ),
    );

    if (response.statusCode == 200) {
      final responseModel = jsonDecode(response.body);
      return Right(User.fromMap(responseModel['data'] as Map<String, dynamic>));
      // return const Right('Update success');
    } else {
      return Left(response.body);
    }
  }
}
