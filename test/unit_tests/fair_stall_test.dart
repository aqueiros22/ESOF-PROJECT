import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/fairs.dart';
import 'package:flutter_application_1/addstall.dart';
import 'package:flutter_application_1/main.dart';

void main(){
group('Test Stall and Fair', () { 
  test('Stall is created correctly', () {
    final stall = Stall(
        stallName: 'Stall 1',
        fairName: 'Fair 1',
        category: 'Category 1',
        products: [],
        user: 'user1'
      );
    

    expect(stall.stallName, 'Stall 1');
    expect(stall.fairName, 'Fair 1');
    expect(stall.category, 'Category 1');
    expect(stall.products, isEmpty);    
  });

  test('Fair is created correctly', () {
    final fair = Fairs(
        fairName: 'Fair 1',
        lat: 1.0,
        lng: 1.0,
        duration: '1',
        startHour: '1',
        date: '1',
        location: 'Address 1');


    expect(fair.fairName, 'Fair 1');
    expect(fair.lat, 1.0);
    expect(fair.lng, 1.0);
    expect(fair.duration, '1');
    expect(fair.startHour, '1');
    expect(fair.date, '1');
    expect(fair.location, 'Address 1');
    
  });

  test('Test adding products to a stall', () {
    final product1 = Product(
      productName: 'Product 1',
      price: 1.0
    );
    final product2 = Product(
      productName: 'Product 2',
      price: 2.0
    );
    final stall = Stall(
      stallName: 'Stall 1',
      fairName: 'Fair 1',
      category: 'Category 1',
      products: [product1],
      user: 'user1'
    );

    stall.products.add(product2);

    expect(stall.products.length, 2);
    expect(stall.products[0].productName, 'Product 1');
    expect(stall.products[1].productName, 'Product 2');

  });
  test('AddStallPage is created correctly', () {
      final fair = Fairs(
        fairName: 'Fair 1',
        lat: 1.0,
        lng: 1.0,
        duration: '1',
        startHour: '1',
        date: '1',
        location: 'Address 1');
    final addStallPage = AddStallPage( fair: fair,  username: 'user1');

    expect(addStallPage, isNotNull);
  });

   testWidgets('AddStallPage has a title and four text fields', (WidgetTester tester) async {
     final fair = Fairs(
        fairName: 'Fair 1',
        lat: 1.0,
        lng: 1.0,
        duration: '1',
        startHour: '1',
        date: '1',
        location: 'Address 1');
  
    await tester.pumpWidget(MaterialApp(home: AddStallPage( fair: fair,  username: 'user1')));
    await tester.pumpAndSettle();
   
  expect(find.byType(TextField), findsNWidgets(4));
  expect(find.bySemanticsLabel('Booth Name'), findsOneWidget);
  expect(find.bySemanticsLabel('Category'), findsOneWidget);
  expect(find.bySemanticsLabel('Product Name'), findsOneWidget);
  expect(find.bySemanticsLabel('Product Price'), findsOneWidget);

  // Verify the button
  expect(find.widgetWithText(ElevatedButton, 'Add Product'), findsOneWidget);
});

  testWidgets('Add Product button adds product to list', (WidgetTester tester) async {
  final fair = Fairs(
    fairName: 'Fair 1',
    lat: 1.0,
    lng: 1.0,
    duration: '1',
    startHour: '1',
    date: '1',
    location: 'Address 1');
  
  await tester.pumpWidget(MaterialApp(home: AddStallPage( fair: fair,  username: 'user1')));
  await tester.pumpAndSettle();

  // Enter text in the product name and price text fields
  await tester.enterText(find.bySemanticsLabel('Product Name'), 'Test Product');
  await tester.enterText(find.bySemanticsLabel('Product Price'), '10.0');

  // Tap the add product button
  await tester.tap(find.widgetWithText(ElevatedButton, 'Add Product'));
  await tester.pumpAndSettle();

  // Verify that the product was added to the list
  expect(find.text('Test Product'), findsOneWidget);
});

  test('Product can be correctly created from a map and converted to a map', () {
    // Create a map
    Map<String, dynamic> productMap = {
      'productName': 'Test Product',
      'price': 10.0,
    };

    // Convert the map to a Product object
    Product product = Product.fromMap(productMap);

    // Verify that the Product object has the correct values
    expect(product.productName, 'Test Product');
    expect(product.price, 10.0);

    // Convert the Product object back to a map
    Map<String, dynamic> productMap2 = product.toMap();

    // Verify that the map has the correct values
    expect(productMap2, productMap);
  });
  
}); 
}