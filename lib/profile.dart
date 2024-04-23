import 'package:flutter/material.dart';
import 'package:flutter_application_1/login/signup.dart';
import 'package:flutter_application_1/login/sqlite.dart';
import 'package:flutter_application_1/login/users.dart';

class ProfilePage extends StatelessWidget {
  final String? username;

  ProfilePage({Key? key, required this.username}) : super(key: key);

  final DatabaseHelper db = DatabaseHelper();

  @override
  Widget build(BuildContext context) {
    // Cria um ValueNotifier para armazenar o username
    ValueNotifier<String?> usernameNotifier = ValueNotifier<String?>(username);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: Row(
          children: <Widget>[
            CircleAvatar(
              radius: 15,
              backgroundColor: Colors.white,
              child: Container(
                padding: EdgeInsets.all(2),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.black, width: 3),
                ),
                child: ClipOval(
                  child: Image.asset('lib/assets/FeiraIcon.png', height: 24),
                ),
              ),
            ),
            SizedBox(width: 8),
            Container(
              padding: EdgeInsets.all(8),
              child: ValueListenableBuilder<String?>(
                valueListenable: usernameNotifier,
                builder: (context, username, child) {
                  return Text(
                    "Profile $username",
                    style: TextStyle(color: Colors.white),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          FutureBuilder<Users>(
            future: db.fetchUser(username),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return CircularProgressIndicator();
              } else if (snapshot.hasError) {
                return Text('Erro: ${snapshot.error}');
              } else {
                Users user = snapshot.data!;
                return ElevatedButton(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          title: Text('Informações da conta'),
                          content: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Text('Nome: ${user.name}'),
                              Text('Nome de usuário: ${user.usrName}'),
                              Text('Email: ${user.usrEmail}'),
                              Text('Senha: ${user.usrPassword}'),
                            ],
                          ),
                          actions: <Widget>[
                            TextButton(
                              child: Text('Fechar'),
                              onPressed: () {
                                Navigator.of(context).pop();
                              },
                            ),
                          ],
                        );
                      },
                    );
                  },
                  child: Text('Informações da conta'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.greenAccent,
                  ),
                );
              }
            },
          ),
        ElevatedButton(
          onPressed: () async {
            try {
              await db.deleteUser(username);
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => SignUp()),
              );
            } catch (e) {
              print('Erro ao excluir conta: $e');
            }
          },
          child: Text('Delete Account'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.greenAccent, // Define a cor de fundo do botão
            )
        ),
        SizedBox(height: 20), // Add some space between the buttons
          Opacity(
            opacity: 0.5,
            child: Image(
              image: AssetImage('lib/assets/LogoFeira.png'),
              height: 400,
            ),
          )
        ],
      ),
    );
  }
}

