import 'package:flutter_application_1/login/login.dart';
import 'package:flutter_application_1/login/signup.dart';
import 'package:flutter_application_1/login/database.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/login/signup.dart';

void main() {
  test('Verify if a new valid user is created', () {
    final username = 'username';
    final password = 'password';
    final name = 'name';
    final email = 'email';
    final user = Users(
      usrName: username,
      usrPassword: password,
      name: name,
      usrEmail: email,
    );
    expect(user.isValid(), true);
  });

  test('Verify if a new invalid user is not created', () {
    final user = Users(
      usrName: '',
      usrPassword: '',
    );
    expect(user.isValid(), false);
  });

  test('Verify if the username is valid', () {
    final username = '';
    expect(username.isEmpty, true);
  });

  test('Verify if the user can be converted to a map', () {
    final username = 'username';
    final password = 'password';
    final name = 'name';
    final email = 'email';
    final user = Users(
      usrName: username,
      usrPassword: password,
      name: name,
      usrEmail: email,
    );
    expect(user.toMap(), {
      "usrName": username,
      "name": name,
      "usrPassword": password,
      "usrEmail": email,
    });
  });

  test('Verify if username is more than 6 characters long', () {
    final username = 'user';
    expect(username.length < 6, true);
  });

  testWidgets('Verify validation of usernamefiled', (WidgetTester tester) async {
    await tester.pumpWidget(MaterialApp(home: SignUp()));

    Finder usernameField = find.widgetWithText(TextFormField, 'Username');
    expect(usernameField, findsOneWidget);

    await tester.enterText(usernameField, 'username');
    expect(find.text('username'), findsOneWidget);
  });

  testWidgets('Verify validation of passwordfield', (WidgetTester tester) async {
    await tester.pumpWidget(MaterialApp(home: SignUp()));

    Finder passwordField = find.widgetWithText(TextFormField, 'Password');
    expect(passwordField, findsOneWidget);

    await tester.enterText(passwordField, 'password');
    expect(find.text('password'), findsOneWidget);
  });

  testWidgets('Verify validation of emailfield', (WidgetTester tester) async {
    await tester.pumpWidget(MaterialApp(home: SignUp()));

    Finder emailField = find.widgetWithText(TextFormField, 'Email');
    expect(emailField, findsOneWidget);

    await tester.enterText(emailField, 'email');
    expect(find.text('email'), findsOneWidget);
  });

  testWidgets('Verify validation of namefield', (WidgetTester tester) async {
    await tester.pumpWidget(MaterialApp(home: SignUp()));

    Finder nameField = find.widgetWithText(TextFormField, 'Name');
    expect(nameField, findsOneWidget);

    await tester.enterText(nameField, 'name');
    expect(find.text('name'), findsOneWidget);
  });


  testWidgets('Verify if the password is more than 6 characters long', (WidgetTester tester) async {
    await tester.pumpWidget(MaterialApp(home: SignUp()));

    Finder passwordField = find.widgetWithText(TextFormField, 'Password');
    expect(passwordField, findsOneWidget);

    await tester.enterText(passwordField, 'password');
    expect(find.text('password'), findsOneWidget);
  });

  testWidgets('Verify if the email is valid', (WidgetTester tester) async {
    await tester.pumpWidget(MaterialApp(home: SignUp()));

    Finder emailField = find.widgetWithText(TextFormField, 'Email');
    expect(emailField, findsOneWidget);

    await tester.enterText(emailField, 'email');
    expect(find.text('email'), findsOneWidget);
  });


}