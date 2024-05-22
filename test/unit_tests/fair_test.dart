import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/fairs.dart';
import 'package:flutter_application_1/addstall.dart';
import 'package:flutter_test/flutter_test.dart';

void main() { 
  // O resto do seu código vai aqui
  group('Fairs and Stall classes', () {
    test('Fairs and Stall should be created correctly', () {
      final product = Product(
          productName: 'Product 1',
          price: 1.0,
          );
      
      final stall = Stall(
          stallName: 'Stall 1',
          fairName: 'Fair 1',
          category: 'Category 1',
          products: [product],
          user: 'User 1'
          );
      final fair = Fairs(
          fairName: 'Fair 1',
          lat: 1.0,
          lng: 1.0,
          duration: '1 hour',
          startHour: '10:00',
          date: '2021-10-10',
          stalls: [stall],
          imgurl: '',
          location: 'location'
          );

      expect(stall.stallName, 'Stall 1');
      expect(stall.fairName, 'Fair 1');
      expect(stall.category, 'Category 1');
      expect(stall.products, [product]);
      expect(stall.user, 'User 1');

      expect(fair.fairName, 'Fair 1');
      expect(fair.lat, 1.0);
      expect(fair.lng, 1.0);
      expect(fair.duration, '1 hour');
      expect(fair.startHour, '10:00');
      expect(fair.stalls, [stall]);
      expect(fair.date, '2021-10-10');
      expect(fair.imgurl, '');
      expect(fair.location, 'location');
    });

    test('Fairs.fromMap should return a Fairs object', () {
      final map = {
        'fairname': 'Fair 1',
        'lat': 12.34,
        'long': 56.78,
        'duration': '4h',
        'starthour': '10:00',
        'date': '2023-05-21',
        'location': 'Location 1',
        'imgurl': 'http://example.com/img.jpg',
      };

      final fair = Fairs.fromMap(map);

      expect(fair.fairName, 'Fair 1');
      expect(fair.lat, 12.34);
      expect(fair.lng, 56.78);
      expect(fair.duration, '4h');
      expect(fair.startHour, '10:00');
      expect(fair.date, '2023-05-21');
      expect(fair.location, 'Location 1');
      expect(fair.imgurl, 'http://example.com/img.jpg');
    });

    test('Fairs.toMap should return a Map object', () {
      final fair = Fairs(
        fairName: 'Fair 1',
        lat: 12.34,
        lng: 56.78,
        duration: '4h',
        startHour: '10:00',
        date: '2023-05-21',
        location: 'Location 1',
        imgurl: 'http://example.com/img.jpg',
      );

      final result = fair.toMap();

      expect(result['fairname'], 'Fair 1');
      expect(result['lat'], 12.34);
      expect(result['long'], 56.78);
      expect(result['duration'], '4h');
      expect(result['starthour'], '10:00');
      expect(result['date'], '2023-05-21');
      expect(result['location'], 'Location 1');
      expect(result['imgurl'], 'http://example.com/img.jpg');
    });


  });


}