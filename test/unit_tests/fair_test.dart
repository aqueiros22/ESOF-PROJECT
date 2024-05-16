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
          price: 1.0
          );
      
      final stall = Stall(
          stallName: 'Stall 1',
          fairName: 'Fair 1',
          category: 'Category 1',
          products: [product],
          user: 'user1'
          );
      final fair = Fairs(
          fairName: 'Fair 1',
          lat: 1.0,
          lng: 1.0,
          duration: '1 hour',
          startHour: '10:00',
          date: '2021-10-10',
          stalls: [stall],
          location: 'location1'
          );

      expect(stall.stallName, 'Stall 1');
      expect(stall.fairName, 'Fair 1');
      expect(stall.category, 'Category 1');
      expect(stall.products, [product]);
      expect(stall.user, 'user1');
      expect(fair.fairName, 'Fair 1');
      expect(fair.lat, 1.0);
      expect(fair.lng, 1.0);
      expect(fair.duration, '1 hour');
      expect(fair.startHour, '10:00');
      expect(fair.stalls, [stall]);
      expect(fair.location, 'location1');
    });

    test('Fairs.fromMap should return a Fairs object', () {
      final stall = Stall(
          stallName: 'Stall 1',
          fairName: 'Fair 1',
          category: 'Category 1',
          products: [],
          user: 'user1');
      final fair = Fairs(
          fairName: 'Fair 1',
          lat: 1.0,
          lng: 1.0,
          duration: '1 hour',
          startHour: '10:00',
          date: '2021-10-10',
          stalls: [stall],
          location: 'location1');
      final result = Fairs.fromMap(fair.toMap());

      expect(result.fairName, 'Fair 1');
      expect(result.lat, 1.0);
      expect(result.lng, 1.0);
      expect(result.duration, '1 hour');
    });

    test('Stall.toMap should return a Map object', () {
  final product = Product(
      productName: 'Product 1',
      price: 1.0
      );
  final stall = Stall(
      stallName: 'Stall 1',
      fairName: 'Fair 1',
      category: 'Category 1',
      products: [product],
      user: 'user1');

  final result = Stall.fromMap(stall.toMap());

  expect(result.stallName, 'Stall 1');
  expect(result.fairName, 'Fair 1');
  expect(result.category, 'Category 1');
  expect(result.products[0].productName, 'Product 1');
  expect(result.products[0].price, 1.0);
  expect(result.user, 'user1');
});
    test('Fairs.toMap should return a Map object', () {
      final stall = Stall(
          stallName: 'Stall 1',
          fairName: 'Fair 1',
          category: 'Category 1',
          products: [],
          user: 'user1');
      final fair = Fairs(
          fairName: 'Fair 1',
          lat: 1.0,
          lng: 1.0,
          duration: '1 hour',
          startHour: '10:00',
          date: '2021-10-10',
          stalls: [stall],
          location: 'location1');

      final result = Fairs.fromMap(fair.toMap());

      expect(result.fairName, 'Fair 1');
      expect(result.lat, 1.0);
      expect(result.lng, 1.0);
      expect(result.duration, '1 hour');
      
    });
  });


}