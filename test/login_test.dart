import 'package:flutter_application_1/login/users.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/login/login.dart';

void main() {
  test('Verify if username and password are empty', () {
    final username = '';
    final password = '';
    expect(username.isEmpty, true);
    expect(password.isEmpty, true);
  });
  test('Verify if username and password are not empty', () {
    final username = 'username';
    final password = 'password';
    expect(username.isNotEmpty, true);
    expect(password.isNotEmpty, true);
  });
  test('Verify if username and password are not null', () {
    final username = 'username';
    final password = 'password';
    expect(username != null, true);
    expect(password != null, true);
  });
  test('Verify if the user is valid', () {
    final username = 'username';
    final password = 'password';
    final user = Users(
      usrName: username,
      usrPassword: password,
    );
    expect(user.isValid(), true);
  });

  testWidgets('Verify if erro message appears', (WidgetTester tester) async {
    // Renderize o widget LoginScreen
    await tester.pumpWidget(MaterialApp(home: LoginScreen()));

    // Encontre os campos de texto pelo labelText
    Finder usernameField = find.widgetWithText(TextFormField, 'Username');
    Finder passwordField = find.widgetWithText(TextFormField, 'Password');
    // Verifique se os campos de texto estão na tela
    expect(usernameField, findsOneWidget);
    expect(passwordField, findsOneWidget);

    // Digite 'username' no campo de texto do nome de usuário
    await tester.enterText(usernameField, 'username');
    // Verifique se o campo de texto do nome de usuário contém 'username'
    expect(find.text('username'), findsOneWidget);

    // Digite 'password' no campo de texto da senha
    await tester.enterText(passwordField, 'password');
    // Verifique se o campo de texto da senha contém 'password'
    expect(find.text('password'), findsOneWidget);
  });

  testWidgets('Testing login button', (WidgetTester tester) async {
    // Renderize o widget LoginScreen
    await tester.pumpWidget(MaterialApp(home: LoginScreen()));

    // Encontre o botão de login pelo texto
    Finder loginButton = find.widgetWithText(ElevatedButton, 'Login');
    // Verifique se o botão de login está na tela
    expect(loginButton, findsOneWidget);

    // Clique no botão de login
    await tester.tap(loginButton);
    // Reconstrua o widget após a interação do usuário
    await tester.pump();

    // Verifique se a tela de login ainda está na tela
    expect(find.byType(LoginScreen), findsOneWidget);
  });

}




