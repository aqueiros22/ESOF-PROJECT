import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/createfair.dart';

void main() {
  group('test create fair page', () {
    testWidgets('CreateFairPage displays form correctly', (WidgetTester tester) async {
      await tester.pumpWidget(MaterialApp(home: CreateFairPage(username: 'testUser')));

      expect(find.text('Create Fair'), findsOneWidget); // Verifica se o título está presente
      expect(find.byType(TextFormField), findsNWidgets(6)); // Verifica se há 5 campos de formulário
    });

  

    testWidgets('CreateFairPage has a title and six text fields', (WidgetTester tester) async {
      // Build our app and trigger a frame.
      await tester.pumpWidget(MaterialApp(
        home: CreateFairPage(
          username: 'User 1',
        ),
      ));
    });


  });


}
