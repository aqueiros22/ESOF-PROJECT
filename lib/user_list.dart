import 'package:flutter/material.dart';
import 'package:flutter_application_1/edicao.dart';
import 'package:flutter_application_1/provider.dart';
import 'package:flutter_application_1/user.dart';

class Userlist extends StatelessWidget {
  const Userlist({super.key});

  @override
  Widget build(BuildContext context) {

    UserProvider userProvider = UserProvider.of(context) as UserProvider;

    List<User> users = userProvider.users;
    int userCount = users.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Lista de Utilizadores'),
        leading: BackButton(
          onPressed: () {
            userProvider.userSelected = null;
            Navigator.popAndPushNamed(context, "/create");
          },
        )
      ),
      body: ContainerAll(
        child: ListView.builder(
          itemCount: userCount,
          itemBuilder: (BuildContext context, int index) =>
          Container(
            decoration: const BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: Colors.grey,
                  width: 0.4,
                ),
              ),
            ),
            child: ListTile(
              title: Text(users[index].username),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit),
                    onPressed: () {
                      userProvider.userSelected = users[index];
                      userProvider.indexSelected = index;
                      Navigator.pushNamed(context, "/create", arguments: index);
                    },
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () {
                      userProvider.users.removeAt(index);
                      Navigator.popAndPushNamed(context, "/list");
                    },
                  ),
                ],
              ),
            ),
          )
        ),
      )
    );
  }
}
