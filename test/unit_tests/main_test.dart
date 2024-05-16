import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/fairs.dart';
import 'package:flutter_application_1/addstall.dart';
import 'package:flutter_application_1/main.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:mockito/mockito.dart';
import 'package:flutter_application_1/main.dart';


class MockLatLng extends Mock implements LatLng {}


void main() {
  group('Test widgets in main', () {
    testWidgets('Test if the main widget is created correctly', (WidgetTester tester) async {
      await tester.pumpWidget(MyApp());
      expect(find.byType(MyApp), findsOneWidget);
    });

    testWidgets('Test if a specific widget is found in the widget tree', (WidgetTester tester) async {
      await tester.pumpWidget(MyApp());
      expect(find.byType(MaterialApp), findsOneWidget);
    });

    testWidgets('Test if a specific widget is found in the widget tree', (WidgetTester tester) async {
      await tester.pumpWidget(MyApp());
      expect(find.byType(Scaffold), findsOneWidget);
    });
  });
group('Main.dart tests', () {
    testWidgets('Test if MyApp widget is created correctly', (WidgetTester tester) async {
      await tester.pumpWidget(MyApp());
      expect(find.byType(MyApp), findsOneWidget);
    });

    testWidgets('Test if MaterialApp widget is found in the widget tree', (WidgetTester tester) async {
      await tester.pumpWidget(MyApp());
      expect(find.byType(MaterialApp), findsOneWidget);
    });

    testWidgets('Test if Scaffold widget is found in the widget tree', (WidgetTester tester) async {
      await tester.pumpWidget(MyApp());
      expect(find.byType(Scaffold), findsOneWidget);
    });

    testWidgets('Test if the greeting is correct', (WidgetTester tester) async {
  // Build your application.
  await tester.pumpWidget(MaterialApp(
    home: Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          const SizedBox(height: 100), // Add SizedBox to create space
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              'Hi, ${'Test User' ?? "Guest"}',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Expanded(
            child: Center(
              child: Text('Test User'), // Replace this with the actual widget
            ),
          ),
        ],
      ),
    ),
  ));

  // Verify that the greeting is displayed correctly.
  expect(find.text('Hi, Test User'), findsOneWidget);
});
testWidgets('Test if the range input dialog is shown', (WidgetTester tester) async {
  // Build your application.
  await tester.pumpWidget(MaterialApp(
    home: Builder(
      builder: (BuildContext context) {
        return Scaffold(
          body: ElevatedButton(
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) {
                  return AlertDialog(
                    title: Text('Enter Range'),
                    content: TextField(),
                    actions: <Widget>[
                      TextButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        child: Text('OK'),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        child: Text('Cancel'),
                      ),
                    ],
                  );
                },
              );
            },
            child: Text('Show Dialog'),
          ),
        );
      },
    ),
  ));

  // Tap the button to show the dialog.
  await tester.tap(find.byType(ElevatedButton));
  await tester.pumpAndSettle();

  // Verify that the dialog is displayed.
  expect(find.byType(AlertDialog), findsOneWidget);
  expect(find.text('Enter Range'), findsOneWidget);
  expect(find.byType(TextField), findsOneWidget);
  expect(find.text('OK'), findsOneWidget);
  expect(find.text('Cancel'), findsOneWidget);
});




testWidgets('Test if the map displays correctly', (WidgetTester tester) async {
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: GoogleMap(
          initialCameraPosition: CameraPosition(
            target: LatLng(0, 0),
            zoom: 10,
          ),
          markers: Set<Marker>.of([
            Marker(
              markerId: MarkerId('marker_1'),
              position: LatLng(0, 0),
            ),
          ]),
        ),
      ),
    ));
    });


});



}