import 'package:flutter/material.dart';
import 'package:flutter_application_1/edicao.dart';
import 'package:flutter_application_1/form.dart';
import 'package:flutter_application_1/main.dart';
import 'package:flutter_application_1/provider.dart';
import 'package:flutter_application_1/user.dart';

class UserForm extends StatefulWidget {
  const UserForm({super.key});

  @override
  _UserFormState createState() => _UserFormState();
}

class _UserFormState extends State<UserForm> {
  String title = "Registar";
  TextEditingController nameController = TextEditingController();
  TextEditingController passController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    int? index;
    UserProvider userProvider = UserProvider.of(context) as UserProvider;
    if (userProvider.indexSelected != null) {
      index = userProvider.indexSelected;
      nameController.text = userProvider.userSelected!.username;
      passController.text = userProvider.userSelected!.password;

      setState(() {
        this.title = "Editar Utilizador";
      });
    }

    GlobalKey<FormState> _formKey = GlobalKey<FormState>();
    void save() {
  final isValidate = _formKey.currentState!.validate();
  if (!isValidate) {
    return;
  }
  _formKey.currentState!.save();
  
  // Verifica se o username já existe
  if (userProvider.isUsernameExists(nameController.text)) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text('Este username já existe!'),
    ));
    return;
  }
  
  User user = User(
    username: nameController.text,
    password: passController.text,
  );
  if (index != null) {
    userProvider.users[index] = user;
  } else {
    int userCount = userProvider.users.length;
    userProvider.users.insert(userCount, user);

    Navigator.push(
        context, MaterialPageRoute(builder: (context) => MainPage(title: 'Feira Finder',)));
  }
}

    return Scaffold(
      appBar: AppBar(title: Text(this.title), actions: [
        Container(
          decoration: BoxDecoration(
            color: Colors.green[300],
            borderRadius: BorderRadius.circular(5),
          ),
          margin: const EdgeInsets.all(8),
          child: TextButton(
            child: const Text('Lista de Utilizadores'),
            onPressed: () {
              Navigator.popAndPushNamed(context, "/list");
            },
          ),
        )
      ]),
      body: ContainerAll(
        child: Center(
            child: Form(
          key: _formKey,
          child: Column(
            children: [
              FieldForm(
                label: 'Username',
                isPassword: false,
                controller: nameController,
              ),
              FieldForm(
                label: 'Password',
                isPassword: true,
                controller: passController,
              ),
              Divider(),
              TextButton(
                onPressed: () {
                  save();
                },
                style: ButtonStyle(
                  backgroundColor:
                      MaterialStateProperty.all(Theme.of(context).primaryColor),
                  textStyle:
                      MaterialStateProperty.all(TextStyle(color: Colors.white)),
                ),
                child: const Text(
                  'Registar',
                  style: TextStyle(color: Colors.white),
                ),
              )
            ],
          ),
        )),
      ),
    );
  }
}
