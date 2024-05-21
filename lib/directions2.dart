import 'package:dio/dio.dart';
import 'package:flutter_application_1/directions.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class DirectionsRepository {
  static const String _apiUrl =
      'https://maps.googleapis.com/maps/api/directions/json?';

  final Dio _httpService;

  DirectionsRepository({required Dio dio}) : _httpService = dio;

  Future<Directions?> fetchRoute({
    required LatLng startPoint,
    required LatLng endPoint,
  }) async {
    final response = await _httpService.get(
      _apiUrl,
      queryParameters: {
        'origin': '${startPoint.latitude},${startPoint.longitude}',
        'destination': '${endPoint.latitude},${endPoint.longitude}',
        'key': 'AIzaSyC_obF8dUIF9CeZDb1Vew4g1uC8Ki3TVO8',
      },
    );

    if (response.statusCode == 200) {
      return Directions.fromMap(response.data);
    }
    return null;
  }
}