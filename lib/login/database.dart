import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class Users {
  final String usrName;
  final String name;
  final String usrPassword;
  final String usrEmail;

  Users({
    required this.usrName,
    required this.usrPassword,
    this.usrEmail = '',
    this.name = '',
  });

  factory Users.fromMap(Map<String, dynamic> json) =>
      Users(
        usrName: json["usrName"],
        name: json["name"],
        usrPassword: json["usrPassword"],
        usrEmail: json["usrEmail"],
      );

  Map<String, dynamic> toMap() =>
      {
        "usrName": usrName,
        "name": name,
        "usrPassword": usrPassword,
        "usrEmail": usrEmail,
      };

  isValid() {
    if (usrName.isNotEmpty && usrPassword.isNotEmpty) {
      return true;
    } else {
      return false;
    }
  }
}
class DatabaseHelper {
  final databaseName = "fairs.db";

  String usersTable =
      "CREATE TABLE users (usrName TEXT PRIMARY KEY UNIQUE, name TEXT, usrPassword TEXT, usrEmail TEXT)";

  Future<Database> initDB() async {
    final databasePath = await getDatabasesPath();
    final path = join(databasePath, databaseName);

    return openDatabase(path, version: 1, onCreate: (db, version) async {
      await db.execute(usersTable);
    });
  }

  Future<bool> login(Users user) async {
    final Database db = await initDB();
    
    var result = await db.rawQuery(
        "SELECT * FROM users WHERE usrName = ? AND usrPassword = ?",
        [user.usrName, user.usrPassword]);      

    return result.isNotEmpty;
  }

  Future<int> signup(Users user) async {
    final Database db = await initDB();

    return db.insert('users', user.toMap());
  }

  Future<List<Users>> searchUsers(String keyword) async {
    final Database db = await initDB();

    List<Map<String, Object?>> searchResult = await db.rawQuery(
        "SELECT * FROM users WHERE usrName LIKE ? OR usrEmail LIKE ?",
        ["%$keyword%", "%$keyword%"]);

    return searchResult.map((e) => Users.fromMap(e)).toList();
  }

  Future<List<Users>> getUsers() async {
    final Database db = await initDB();
    List<Map<String, Object?>> result = await db.query('users');
    return result.map((e) => Users.fromMap(e)).toList();
  }

  Future<int> deleteUser(String? username) async {
    if (username == null) {
      print('Não foi possível remover');
      return 0;
    } else {
      final Database db = await initDB();
      return db.delete('users', where: 'usrName = ?', whereArgs: [username]);
    }
  }
  Future<int> updateUser(Users user) async {
    final Database db = await initDB();
    return db.update('users', user.toMap(),
        where: 'usrName = ?', whereArgs: [user.usrName]);
  }

  Future<Users> fetchUser(String? username) async {
    final db = await initDB();
    final List<Map<String, dynamic>> maps = await db.query(
      'users',
      where: 'usrName = ?',
      whereArgs: [username],
    );

    if (maps.length > 0) {
      return Users.fromMap(maps.first);
    } else {
      throw Exception('Usuário $username não encontrado');
    }
  }
}