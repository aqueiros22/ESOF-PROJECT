import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/fairs.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:flutter/material.dart';
import 'package:flutter_application_1/login/login.dart';
void main() { 
  
  // O resto do seu código vai aqui
  group('Fairs and Stall classes', () {
    test('Fairs and Stall should be created correctly', () {
      final stall = Stall(
          stallName: 'Stall 1',
          fairName: 'Fair 1',
          category: 'Category 1',
          products: ['Product 1', 'Product 2']);
      final fair = Fairs(
          fairName: 'Fair 1',
          lat: 1.0,
          lng: 1.0,
          duration: '1 hour',
          startHour: '10:00',
          stalls: [stall]);

      expect(stall.stallName, 'Stall 1');
      expect(stall.fairName, 'Fair 1');
      expect(stall.category, 'Category 1');
      expect(stall.products, ['Product 1', 'Product 2']);

      expect(fair.fairName, 'Fair 1');
      expect(fair.lat, 1.0);
      expect(fair.lng, 1.0);
      expect(fair.duration, '1 hour');
      expect(fair.startHour, '10:00');
      expect(fair.stalls, [stall]);
    });
    test('Stall.fromMap should return a Stall object', () {
      final stall = Stall.fromMap({
        "stallName": "Stall 1",
        "fairName": "Fair 1",
        "category": "Category 1",
        "products": '["Product 1", "Product 2"]',
      });

      expect(stall.stallName, 'Stall 1');
      expect(stall.fairName, 'Fair 1');
      expect(stall.category, 'Category 1');
      expect(stall.products, ['Product 1', 'Product 2']);
    });

    test('Fairs.fromMap should return a Fairs object', () {
      final fair = Fairs.fromMap({
        "fairName": "Fair 1",
        "lat": 1.0,
        "lng": 1.0,
        "duration": "1 hour",
        "startHour": "10:00",
      });

      expect(fair.fairName, 'Fair 1');
      expect(fair.lat, 1.0);
      expect(fair.lng, 1.0);
      expect(fair.duration, '1 hour');
      expect(fair.startHour, '10:00');
    });

    test('Stall.toMap should return a Map object', () {
      final stall = Stall(
          stallName: 'Stall 1',
          fairName: 'Fair 1',
          category: 'Category 1',
          products: ['Product 1', 'Product 2']);
      final result = stall.toMap();

      expect(result['stallName'], 'Stall 1');
      expect(result['fairName'], 'Fair 1');
      expect(result['category'], 'Category 1');
      expect(result['products'], '["Product 1","Product 2"]');
    });
    test('Fairs.toMap should return a Map object', () {
      final stall = Stall(
          stallName: 'Stall 1',
          fairName: 'Fair 1',
          category: 'Category 1',
          products: ['Product 1', 'Product 2']);
      final fair = Fairs(
          fairName: 'Fair 1',
          lat: 1.0,
          lng: 1.0,
          duration: '1 hour',
          startHour: '10:00',
          stalls: [stall]);
      final result = fair.toMap();

      expect(result['fairName'], 'Fair 1');
      expect(result['lat'], 1.0);
      expect(result['lng'], 1.0);
      expect(result['duration'], '1 hour');
      expect(result['startHour'], '10:00');
    });
  });
  group("fair database helper", () {
    sqfliteFfiInit();

    late FairsDatabaseHelper db;
    late Database database;

    setUp(() async {
     sqfliteFfiInit();
     databaseFactory = databaseFactoryFfi;
     database = await databaseFactory.openDatabase(inMemoryDatabasePath);
     db = FairsDatabaseHelper();
    });

    tearDown(() async {
      await database.close();
    });

test('insertFair should insert a fair into the database', () async {
  final uniqueSuffix = DateTime.now().millisecondsSinceEpoch;

  final stall = Stall(
    stallName: 'Stall $uniqueSuffix',
    fairName: 'Fair $uniqueSuffix',
    category: 'Category $uniqueSuffix',
    products: ['Product ${uniqueSuffix}1', 'Product ${uniqueSuffix}2']
  );
  final fair = Fairs(
    fairName: 'Fair $uniqueSuffix',
    lat: 1.0,
    lng: 1.0,
    duration: '1 hour',
    startHour: '10:00',
    stalls: [stall]
  );

  final result = await db.addFair(fair);

  expect(result, greaterThan(0));
});
  });



}