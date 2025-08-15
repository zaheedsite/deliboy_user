import 'dart:convert';

class RegisterResponseModel {
    final String? status;
    final String? message;
    final Data? data;

    RegisterResponseModel({
        this.status,
        this.message,
        this.data,
    });

    factory RegisterResponseModel.fromJson(String str) => RegisterResponseModel.fromMap(json.decode(str));

    String toJson() => json.encode(toMap());

    factory RegisterResponseModel.fromMap(Map<String, dynamic> json) => RegisterResponseModel(
        status: json["status"],
        message: json["message"],
        data: json["data"] == null ? null : Data.fromMap(json["data"]),
    );

    Map<String, dynamic> toMap() => {
        "status": status,
        "message": message,
        "data": data?.toMap(),
    };
}

class Data {
    final String? name;
    final String? email;
    final String? phone;
    final String? restaurantName;
    final String? restaurantAddress;
    final String? latlong;
    final String? photo;
    final String? roles;
    final DateTime? updatedAt;
    final DateTime? createdAt;
    final int? id;

    Data({
        this.name,
        this.email,
        this.phone,
        this.restaurantName,
        this.restaurantAddress,
        this.latlong,
        this.photo,
        this.roles,
        this.updatedAt,
        this.createdAt,
        this.id,
    });

    factory Data.fromJson(String str) => Data.fromMap(json.decode(str));

    String toJson() => json.encode(toMap());

    factory Data.fromMap(Map<String, dynamic> json) => Data(
        name: json["name"],
        email: json["email"],
        phone: json["phone"],
        restaurantName: json["restaurant_name"],
        restaurantAddress: json["restaurant_address"],
        latlong: json["latlong"],
        photo: json["photo"],
        roles: json["roles"],
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        id: json["id"],
    );

    Map<String, dynamic> toMap() => {
        "name": name,
        "email": email,
        "phone": phone,
        "restaurant_name": restaurantName,
        "restaurant_address": restaurantAddress,
        "latlong": latlong,
        "photo": photo,
        "roles": roles,
        "updated_at": updatedAt?.toIso8601String(),
        "created_at": createdAt?.toIso8601String(),
        "id": id,
    };
}
