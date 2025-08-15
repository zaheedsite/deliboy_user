import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class NominatimService {
  static const String _baseUrl = 'https://nominatim.openstreetmap.org';

  /// Reverse geocoding: mendapatkan alamat dari koordinat lat/lng
  static Future<String?> getAddressFromCoordinates(
    double latitude,
    double longitude,
  ) async {
    try {
      final url = Uri.parse(
        '$_baseUrl/reverse?format=json&lat=$latitude&lon=$longitude&zoom=18&addressdetails=1',
      );

      final response = await http.get(
        url,
        headers: {
          'User-Agent': 'Deliboy-User-App/1.0.0', // Required by Nominatim
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        if (data['display_name'] != null) {
          return data['display_name'] as String;
        }

        // Fallback: build address from components
        final address = data['address'];
        if (address != null) {
          final components = <String>[];

          // Add house number and road
          if (address['house_number'] != null) {
            components.add(address['house_number']);
          }
          if (address['road'] != null) {
            components.add(address['road']);
          }

          // Add neighbourhood or suburb
          if (address['neighbourhood'] != null) {
            components.add(address['neighbourhood']);
          } else if (address['suburb'] != null) {
            components.add(address['suburb']);
          }

          // Add city/town/village
          if (address['city'] != null) {
            components.add(address['city']);
          } else if (address['town'] != null) {
            components.add(address['town']);
          } else if (address['village'] != null) {
            components.add(address['village']);
          }

          // Add state/province
          if (address['state'] != null) {
            components.add(address['state']);
          }

          // Add country
          if (address['country'] != null) {
            components.add(address['country']);
          }

          return components.join(', ');
        }
      }

      return null;
    } catch (e) {
      debugPrint('Error in reverse geocoding: $e');
      return null;
    }
  }

  /// Forward geocoding: mencari koordinat dari alamat
  static Future<List<SearchResult>> searchAddress(String query) async {
    try {
      final url = Uri.parse(
        '$_baseUrl/search?format=json&q=${Uri.encodeComponent(query)}&limit=5&addressdetails=1',
      );

      final response = await http.get(
        url,
        headers: {'User-Agent': 'Deliboy-User-App/1.0.0'},
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);

        return data
            .map(
              (item) => SearchResult(
                displayName: item['display_name'] ?? '',
                latitude: double.tryParse(item['lat'] ?? '0') ?? 0.0,
                longitude: double.tryParse(item['lon'] ?? '0') ?? 0.0,
              ),
            )
            .toList();
      }

      return [];
    } catch (e) {
      debugPrint('Error in forward geocoding: $e');
      return [];
    }
  }
}

class SearchResult {
  final String displayName;
  final double latitude;
  final double longitude;

  SearchResult({
    required this.displayName,
    required this.latitude,
    required this.longitude,
  });
}
