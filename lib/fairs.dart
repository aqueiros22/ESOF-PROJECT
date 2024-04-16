import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';


class Fairs {
  final String fairName;
  final double lat;
  final double lng;
  final String duration;
  final String startHour;

  Fairs({
    required this.fairName,
    required this.lat,
    required this.lng,
    required this.duration,
    required this.startHour,
  });

  factory Fairs.fromMap(Map<String, dynamic> json) => Fairs(
        fairName: json["fairName"],
        lat: json["lat"],
        lng: json["lng"],
        duration: json["duration"],
        startHour: json["startHour"],
      );

  Map<String, dynamic> toMap() => {
        "fairName": fairName,
        "lat": lat,
        "lng": lng,
        "duration": duration,
        "startHour": startHour,
      };
}

class FairsDatabaseHelper {
  final databaseName = "fairs1.db";

  String fairsTable =
      "CREATE TABLE fairs (fairName TEXT PRIMARY KEY UNIQUE, lat REAL, lng REAL, duration TEXT, startHour TEXT)";

  Future<Database> initDB() async {
    final databasePath = await getDatabasesPath();
    final path = join(databasePath, databaseName);

    return openDatabase(path, version: 1, onCreate: (db, version) async {
      await db.execute(fairsTable);
    });
  }

  Future<int> addFair(Fairs fair) async {
    final Database db = await initDB();

    return db.insert('fairs', fair.toMap());
  }

  Future<List<Fairs>> searchFairs(String keyword) async {
    final Database db = await initDB();

    List<Map<String, Object?>> searchResult = await db.rawQuery(
        "SELECT * FROM fairs WHERE fairName LIKE ?",
        ["%$keyword%"]);

    return searchResult.map((e) => Fairs.fromMap(e)).toList();
  }

  Future<List<Fairs>> getFairs() async {
    final Database db = await initDB();
    List<Map<String, Object?>> result = await db.query('fairs');
    return result.map((e) => Fairs.fromMap(e)).toList();
  }

  Future<int> deleteFair(String fairName) async {
    final Database db = await initDB();
    return db.delete('fairs', where: 'fairName = ?', whereArgs: [fairName]);
  }

  Future<int> updateFair(Fairs fair) async {
    final Database db = await initDB();
    return db.update('fairs', fair.toMap(),
        where: 'fairName = ?', whereArgs: [fair.fairName]);
  }
}