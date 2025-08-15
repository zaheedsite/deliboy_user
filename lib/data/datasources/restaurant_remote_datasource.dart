import 'package:dartz/dartz.dart';
import 'package:deliboy_user/core/constants/variables.dart';
import 'package:deliboy_user/data/datasources/auth_local_datasource.dart';
import 'package:deliboy_user/data/models/response/all_restaurant_response_model.dart';
import 'package:deliboy_user/data/models/response/products_response_model.dart';
import 'package:http/http.dart' as http;

class RestaurantRemoteDatasource {
  Future<Either<String, AllRestaurantResponseModel>> getRestaurants() async {
    final authData = await AuthLocalDatasource().getAuthData();
    final header = {
      'Authorization': 'Bearer ${authData.data!.token}',
      'Accept': 'application/json',
      'Content-Type': 'application/json',
    };
    final response = await http.get(
      Uri.parse('${Variables.baseUrl}/api/restaurant'),
      headers: header,
    );

    if (response.statusCode == 200) {
      return Right(AllRestaurantResponseModel.fromJson(response.body));
    } else {
      return Left(response.body);
    }
  }

  Future<Either<String, ProductsResponseModel>> getProducts(
    int restaurantId,
  ) async {
    final authData = await AuthLocalDatasource().getAuthData();
    final header = {
      'Authorization': 'Bearer ${authData.data!.token}',
      'Accept': 'application/json',
      'Content-Type': 'application/json',
    };

    final response = await http.get(
      Uri.parse('${Variables.baseUrl}/api/restaurant/$restaurantId/products'),
      headers: header,
    );

    if (response.statusCode == 200) {
      return Right(ProductsResponseModel.fromJson(response.body));
    } else {
      return Left(response.body);
    }
  }
}
