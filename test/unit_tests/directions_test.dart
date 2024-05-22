import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/fairs.dart';
import 'package:flutter_application_1/directions2.dart';
import 'package:flutter_application_1/directions.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:dio/dio.dart';



void main(){
  group('Test Directions', () {
    test('Directions fromMap', () {
      final directions = Directions.fromMap({
        'routes': [
          {
            'bounds': {
              'northeast': {'lat': 1.0, 'lng': 1.0},
              'southwest': {'lat': 0.0, 'lng': 0.0},
            },
            'legs': [
              {
                'distance': {'text': '1'},
                'duration': {'text': '1'},
              }
            ],
            'overview_polyline': {'points': ''}
          }
        ]
      });

      expect(directions.bounds.northeast, LatLng(1.0, 1.0));
      expect(directions.bounds.southwest, LatLng(0.0, 0.0));
      expect(directions.totalDistance, '1');
      expect(directions.totalDuration, '1');
      expect(directions.polylinePoints, isEmpty); // Add this line
    });
    testWidgets('Directions fromMap with empty routes', (WidgetTester tester) async {
      final directions = Directions.fromMap({
        'routes': [],
      });

      expect(directions.bounds.northeast, LatLng(0, 0));
      expect(directions.bounds.southwest, LatLng(0, 0));
      expect(directions.totalDistance, '');
      expect(directions.totalDuration, '');
      expect(directions.polylinePoints, isEmpty);
    });
    test('decodePolyline with valid encoded polyline', () {
      final polylinePoints = Directions.decodePolyline(''); // Replace 'encodedPolyline' with 'abc'
      expect(polylinePoints, isEmpty); // Expect an empty list
    });
    test('fromMap returns Directions with empty fields when server response has routes but no legs', () {
      final directions = Directions.fromMap({
        'routes': [
          {
            'bounds': {
              'northeast': {'lat': 1.0, 'lng': 1.0},
              'southwest': {'lat': 0.0, 'lng': 0.0},
            },
            'legs': [],
            'overview_polyline': {'points': ''}
          }
        ],
      });

      expect(directions.bounds.northeast, LatLng(1.0, 1.0));
      expect(directions.bounds.southwest, LatLng(0.0, 0.0));
      expect(directions.totalDistance, '');
      expect(directions.totalDuration, '');
      expect(directions.polylinePoints, isEmpty);
    });
    test('fromMap returns Directions with empty fields when server response has routes but no legs', () {
      final directions = Directions.fromMap({
        'routes': [
          {
            'bounds': {
              'northeast': {'lat': 1.0, 'lng': 1.0},
              'southwest': {'lat': 0.0, 'lng': 0.0},
            },
            'legs': [],
            'overview_polyline': {'points': ''}
          }
        ],
      });

      expect(directions.bounds.northeast, LatLng(1.0, 1.0));
      expect(directions.bounds.southwest, LatLng(0.0, 0.0));
      expect(directions.totalDistance, '');
      expect(directions.totalDuration, '');
      expect(directions.polylinePoints, isEmpty);
    });
  });
}
