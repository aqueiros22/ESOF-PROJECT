import 'package:flutter/cupertino.dart';
import 'package:flutter_application_1/user.dart';

class UserProvider extends InheritedWidget {
  final Widget child;
  List<User> users = [];
  User? userSelected;
  int? indexSelected;

  UserProvider({required this.child}) : super(child: child);

  static UserProvider? of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<UserProvider>();
  }

  bool updateShouldNotify(UserProvider widget) {
    return true;
  }
  bool isUsernameExists(String username) {
  return users.any((user) => user.username == username);
}
}
