import 'dart:convert';

class AllRestaurantResponseModel {
    final String? status;
    final String? message;
    final List<Restaurant>? data;

    AllRestaurantResponseModel({
        this.status,
        this.message,
        this.data,
    });

    factory AllRestaurantResponseModel.fromJson(String str) => AllRestaurantResponseModel.fromMap(json.decode(str));

    String toJson() => json.encode(toMap());

    factory AllRestaurantResponseModel.fromMap(Map<String, dynamic> json) => AllRestaurantResponseModel(
        status: json["status"],
        message: json["message"],
        data: json["data"] == null ? [] : List<Restaurant>.from(json["data"]!.map((x) => Restaurant.fromMap(x))),
    );

    Map<String, dynamic> toMap() => {
        "status": status,
        "message": message,
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toMap())),
    };
}

class Restaurant {
    final int? id;
    final String? name;
    final String? email;
    final dynamic emailVerifiedAt;
    final DateTime? createdAt;
    final DateTime? updatedAt;
    final String? phone;
    final dynamic address;
    final String? roles;
    final dynamic licensePlate;
    final String? restaurantName;
    final String? restaurantAddress;
    final String? photo;
    final String? latlong;

    Restaurant({
        this.id,
        this.name,
        this.email,
        this.emailVerifiedAt,
        this.createdAt,
        this.updatedAt,
        this.phone,
        this.address,
        this.roles,
        this.licensePlate,
        this.restaurantName,
        this.restaurantAddress,
        this.photo,
        this.latlong,
    });

    factory Restaurant.fromJson(String str) => Restaurant.fromMap(json.decode(str));

    String toJson() => json.encode(toMap());

    factory Restaurant.fromMap(Map<String, dynamic> json) => Restaurant(
        id: json["id"],
        name: json["name"],
        email: json["email"],
        emailVerifiedAt: json["email_verified_at"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
        phone: json["phone"],
        address: json["address"],
        roles: json["roles"],
        licensePlate: json["license_plate"],
        restaurantName: json["restaurant_name"],
        restaurantAddress: json["restaurant_address"],
        photo: json["photo"],
        latlong: json["latlong"],
    );

    Map<String, dynamic> toMap() => {
        "id": id,
        "name": name,
        "email": email,
        "email_verified_at": emailVerifiedAt,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "phone": phone,
        "address": address,
        "roles": roles,
        "license_plate": licensePlate,
        "restaurant_name": restaurantName,
        "restaurant_address": restaurantAddress,
        "photo": photo,
        "latlong": latlong,
    };
}
