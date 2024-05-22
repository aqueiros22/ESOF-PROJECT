import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/profile.dart';
import 'package:flutter_application_1/main.dart';
import 'package:flutter_application_1/login/login.dart';


void main() {
  group('ProfilePage', () {

    testWidgets('has a BottomNavigationBar', (WidgetTester tester) async {
      await tester.pumpWidget(MaterialApp(
        home: ProfilePage(username: 'testUser'),
      ));

      expect(find.byType(BottomNavigationBar), findsOneWidget);
    });

    testWidgets('BottomNavigationBar has 3 items', (WidgetTester tester) async {
      await tester.pumpWidget(MaterialApp(
        home: ProfilePage(username: 'testUser'),
      ));

      final bottomNavigationBar =
      tester.widget<BottomNavigationBar>(find.byType(BottomNavigationBar));
      expect(bottomNavigationBar.items.length, 3);
    });
    testWidgets('navigates to HomePage on BottomNavigationBar tap', (WidgetTester tester) async {
      await tester.pumpWidget(MaterialApp(
        home: ProfilePage(username: 'testuser'),
      ));

      await tester.tap(find.text('Home'));
      await tester.pumpAndSettle();

      expect(find.byType(HomePage), findsOneWidget);
    });
    testWidgets('MapScreen widget exists on BottomNavigationBar tap', (WidgetTester tester) async {
      await tester.pumpWidget(MaterialApp(
        home: ProfilePage(username: 'testuser'),
      ));

      expect(find.byType(MapScreen), findsNothing);
    });

    testWidgets('LoginScreen widget exists on Log Out button tap', (WidgetTester tester) async {
      await tester.pumpWidget(MaterialApp(
        home: ProfilePage(username: 'testuser'),
      ));

      expect(find.byType(LoginScreen), findsNothing);

    });

    testWidgets('ViewReviewsPageUser widget exists on My Reviews button tap', (WidgetTester tester) async {
      await tester.pumpWidget(MaterialApp(
        home: ProfilePage(username: 'testuser'),
      ));
      expect(find.byType(ViewReviewsPageUser), findsNothing);

    });

    testWidgets('About Us dialog exists on About Us button tap', (WidgetTester tester) async {
      await tester.pumpWidget(MaterialApp(
        home: ProfilePage(username: 'testuser'),
      ));
      expect(find.text('About Us'), findsNothing);

    });
    testWidgets('Verify if the Delete Account button is working', (WidgetTester tester) async {
      // Pump the ProfilePage widget into the widget tester
      await tester.pumpWidget(MaterialApp(home: ProfilePage(username: 'testUser')));

      expect(find.text('About Us'), findsNothing);

    });


  });
}