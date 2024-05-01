import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/fairs.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:flutter_application_1/addstall.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/login/login.dart';
import 'package:mockito/mockito.dart';
import 'package:flutter_application_1/fairs_inrange.dart';
import 'package:sqflite/sqflite.dart';


void main() { 
  // O resto do seu código vai aqui
  group('Fairs and Stall classes', () {
    test('Fairs and Stall should be created correctly', () {
      final product = Product(
          productName: 'Product 1',
          );
      
      final stall = Stall(
          stallName: 'Stall 1',
          fairName: 'Fair 1',
          category: 'Category 1',
          products: [product]);
      final fair = Fairs(
          fairName: 'Fair 1',
          lat: 1.0,
          lng: 1.0,
          duration: '1 hour',
          startHour: '10:00',
          date: '2021-10-10',
          stalls: [stall]
          );

      expect(stall.stallName, 'Stall 1');
      expect(stall.fairName, 'Fair 1');
      expect(stall.category, 'Category 1');
      expect(stall.products, [product]);

      expect(fair.fairName, 'Fair 1');
      expect(fair.lat, 1.0);
      expect(fair.lng, 1.0);
      expect(fair.duration, '1 hour');
      expect(fair.startHour, '10:00');
      expect(fair.stalls, [stall]);
    });

    test('Fairs.fromMap should return a Fairs object', () {
      final fair = Fairs.fromMap({
        "fairName": "Fair 1",
        "lat": 1.0,
        "lng": 1.0,
        "duration": "1 hour",
        "startHour": "10:00",
        "date": "2021-10-10",
      });

      expect(fair.fairName, 'Fair 1');
      expect(fair.lat, 1.0);
      expect(fair.lng, 1.0);
      expect(fair.duration, '1 hour');
      expect(fair.startHour, '10:00');
      expect(fair.date, '2021-10-10');
    });

    test('Stall.toMap should return a Map object', () {
      final stall = Stall(
          stallName: 'Stall 1',
          fairName: 'Fair 1',
          category: 'Category 1',
          products: []);
      final result = stall.toMap();

      expect(result['stallName'], 'Stall 1');
      expect(result['fairName'], 'Fair 1');
      expect(result['category'], 'Category 1');
      expect(result['products'], '[]');
    });
    test('Fairs.toMap should return a Map object', () {
      final stall = Stall(
          stallName: 'Stall 1',
          fairName: 'Fair 1',
          category: 'Category 1',
          products: []);
      final fair = Fairs(
          fairName: 'Fair 1',
          lat: 1.0,
          lng: 1.0,
          duration: '1 hour',
          startHour: '10:00',
          date: '2021-10-10',
          stalls: [stall]);
      final result = fair.toMap();

      expect(result['fairName'], 'Fair 1');
      expect(result['lat'], 1.0);
      expect(result['lng'], 1.0);
      expect(result['duration'], '1 hour');
      expect(result['startHour'], '10:00');
    });
  });


}