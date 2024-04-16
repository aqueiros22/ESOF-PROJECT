import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/fairs.dart';

void main() {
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
    test('insertFair should insert a fair into the database', () async {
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
      final db = FairsDatabaseHelper();
      await db.addFair(fair);
    });
  });
}
