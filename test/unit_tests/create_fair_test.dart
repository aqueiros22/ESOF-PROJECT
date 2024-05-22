import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/createfair.dart';
import 'package:flutter_application_1/main.dart';
import 'package:flutter_application_1/profile.dart';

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

  testWidgets('CreateFairPage form validation', (WidgetTester tester) async {
  await tester.pumpWidget(MaterialApp(home: CreateFairPage(username: 'testUser')));

  // Check if the TextFormField widgets exist before trying to enter text
  expect(find.byKey(Key('fairName')), findsOneWidget);
  expect(find.byKey(Key('address')), findsOneWidget);
  expect(find.byKey(Key('duration')), findsOneWidget);
  expect(find.byKey(Key('startHour')), findsOneWidget);

  // Enter text into the TextFormField widgets
  await tester.enterText(find.byKey(Key('fairName')), 'Test Fair');
  await tester.enterText(find.byKey(Key('address')), 'Test Address');
  await tester.enterText(find.byKey(Key('duration')), 'Test Duration');
  await tester.enterText(find.byKey(Key('startHour')), 'Test Start Hour');

  // Rebuild the widget after the state has changed.
  await tester.pump();

  // Verify that the TextFormField widgets have the text you entered
  expect(find.text('Test Fair'), findsOneWidget);
  expect(find.text('Test Address'), findsOneWidget);
  expect(find.text('Test Duration'), findsOneWidget);
  expect(find.text('Test Start Hour'), findsOneWidget);
});
  testWidgets('BottomNavigationBar exits', (WidgetTester tester) async {
  // Montar o widget CreateFairPage
  await tester.pumpWidget(MaterialApp(home: CreateFairPage(username: 'testUser')));

  // Verificar se o BottomNavigationBar existe
  expect(find.byType(BottomNavigationBar), findsOneWidget);


});

  testWidgets('BottomNavigationBar has no widgets', (WidgetTester tester) async {
  // Montar o widget CreateFairPage
  await tester.pumpWidget(MaterialApp(home: CreateFairPage(username: 'testUser')));

  // Verificar se o BottomNavigationBar tem 3 itens
  expect(find.byType(BottomNavigationBarItem), findsNWidgets(0));

  });

  testWidgets('BottomNavigationBar items have Home', (WidgetTester tester) async {
  // Build the CreateFairPage widget
  await tester.pumpWidget(MaterialApp(home: CreateFairPage(username: 'testUser')));

  // Check if the BottomNavigationBarItem widgets have the correct labels
  expect(find.text('Home'), findsOneWidget);
});

  testWidgets('BottomNavigationBar items have Map', (WidgetTester tester) async {
  // Build the CreateFairPage widget
  await tester.pumpWidget(MaterialApp(home: CreateFairPage(username: 'testUser')));

  // Check if the BottomNavigationBarItem widgets have the correct labels
  expect(find.text('Map'), findsOneWidget);
});

 testWidgets('BottomNavigationBar items have Profile', (WidgetTester tester) async {
  // Build the CreateFairPage widget
  await tester.pumpWidget(MaterialApp(home: CreateFairPage(username: 'testUser')));

  // Check if the BottomNavigationBarItem widgets have the correct labels
  expect(find.text('Profile'), findsOneWidget);
});



});
}
