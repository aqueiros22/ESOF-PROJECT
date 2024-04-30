import 'dart:convert';
import 'dart:math';

import 'package:flutter_application_1/geoloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:flutter_application_1/addstall.dart';

class Stall {
  final String stallName;
  final String fairName;
  final String category;
  final List<Product> products;

  Stall({
    required this.stallName,
    required this.fairName,
    required this.category,
    this.products = const [],
  });

  factory Stall.fromMap(Map<String, dynamic> json) {
    List<dynamic> productsJson = jsonDecode(json["products"]);
    List<Product> products = productsJson
        .map((productJson) => Product.fromMap(productJson))
        .toList();

    return Stall(
      stallName: json["stallName"],
      fairName: json["fairName"],
      category: json["category"],
      products: products,
    );
  }

  Map<String, dynamic> toMap() => {
        "stallName": stallName,
        "fairName": fairName,
        "category": category,
        "products":
            jsonEncode(products.map((product) => product.toMap()).toList()),
      };
}

class Fairs {
  final String fairName;
  final double lat;
  final double lng;
  final String duration;
  final String startHour;
  final String date;
  final String address;
  List<Stall> stalls;

  Fairs({
    required this.fairName,
    required this.lat,
    required this.lng,
    required this.duration,
    required this.startHour,
    required this.date,
    this.address = "",
    this.stalls = const [],
  });

  factory Fairs.fromMap(Map<String, dynamic> json) => Fairs(
        fairName: json["fairName"],
        lat: json["lat"],
        lng: json["lng"],
        duration: json["duration"],
        startHour: json["startHour"],
        date: json["date"],

        // The stalls field will be populated later from the Stalls table
      );

  Map<String, dynamic> toMap() => {
        "fairName": fairName,
        "lat": lat,
        "lng": lng,
        "duration": duration,
        "startHour": startHour,
        "date": date,
        // The stalls field is not included because it will be stored in the Stalls table
      };

  void addStall(Stall stall) {
    stalls.add(stall);
  }
}

class FairsDatabaseHelper {
  final databaseName = "fairs3.db";

  String fairsTable =
      "CREATE TABLE fairs (fairName TEXT PRIMARY KEY UNIQUE, lat REAL, lng REAL, duration TEXT, startHour TEXT, date TEXT)";

  String stallsTable =
      "CREATE TABLE stalls (stallName TEXT PRIMARY KEY UNIQUE, fairName TEXT, category TEXT, products TEXT, FOREIGN KEY(fairName) REFERENCES fairs(fairName))";

  Future<Database> initDB() async {
    final databasePath = await getDatabasesPath();
    final path = join(databasePath, databaseName);

    return openDatabase(path, version: 1, onCreate: (db, version) async {
      await db.execute(fairsTable);
      await db.execute(stallsTable);
    });
  }

  Future<int> addFair(Fairs fair) async {
    final Database db = await initDB();

    int result = await db.insert('fairs', fair.toMap());

    for (Stall stall in fair.stalls) {
      await db.insert('stalls', stall.toMap());
    }

    return result;
  }

  Future<List<Fairs>> getFairs() async {
    final Database db = await initDB();
    List<Map<String, Object?>> result = await db.query('fairs');

    List<Fairs> fairs = result.map((e) => Fairs.fromMap(e)).toList();

    for (Fairs fair in fairs) {
      List<Map<String, Object?>> stallsResult = await db
          .query('stalls', where: 'fairName = ?', whereArgs: [fair.fairName]);
      fair.stalls = stallsResult.map((e) => Stall.fromMap(e)).toList();
    }

    return fairs;
  }

  Future<int> updateFair(Fairs fair) async {
    final Database db = await initDB();

    int result = await db.update('fairs', fair.toMap(),
        where: 'fairName = ?', whereArgs: [fair.fairName]);

    await db
        .delete('stalls', where: 'fairName = ?', whereArgs: [fair.fairName]);

    for (Stall stall in fair.stalls) {
      await db.insert('stalls', stall.toMap());
    }

    return result;
  }

  Future<List<Fairs>> getInRangeFairs(double rangeInKm) async {
    final Database db = await initDB();
    List<Map<String, Object?>> result = await db.query('fairs');

    List<Fairs> fairs = result.map((e) => Fairs.fromMap(e)).toList();
    LatLng currentLocation = await _getCurrentLocation();
    double myLatitude = currentLocation.latitude;
    double myLongitude = currentLocation.longitude;
    // Filter the fairs based on the distance
    fairs = fairs.where((fair) {
      double fairLatitude = fair.lat;
      double fairLongitude = fair.lng;


      // Calculate the distance using the Haversine formula
      double distance = calculateDistance(
          myLatitude, myLongitude, fairLatitude, fairLongitude);

      // Check if the distance is within the specified range
      return distance <= rangeInKm;
    }).toList();

    for (Fairs fair in fairs) {
      List<Map<String, Object?>> stallsResult = await db
          .query('stalls', where: 'fairName = ?', whereArgs: [fair.fairName]);
      fair.stalls = stallsResult.map((e) => Stall.fromMap(e)).toList();
    }

    return fairs;
  }

// Function to calculate the distance between two points using the Haversine formula
  double calculateDistance(double lat1, double lon1, double lat2, double lon2) {
    var p = 0.017453292519943295;
    var c = cos;
    var a = 0.5 -
        c((lat2 - lat1) * p) / 2 +
        c(lat1 * p) * c(lat2 * p) * (1 - c((lon2 - lon1) * p)) / 2;

    return 12742 * asin(sqrt(a));
  }

  Future<LatLng> _getCurrentLocation() async {
    final Geoloc geoloc = Geoloc();
    await geoloc.getPosicao();
    return LatLng(geoloc.latitude, geoloc.longitude);
  }
}
