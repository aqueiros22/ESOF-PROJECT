import 'dart:convert';
import 'dart:math';

import 'package:flutter_application_1/geoloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:flutter_application_1/addstall.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class Stall {
  String stallName;
  String fairName;
  String category;
  final String user;
  List<Product> products;

  Stall({
    required this.stallName,
    required this.fairName,
    required this.category,
    required this.user,
    this.products = const [],
  });

  factory Stall.fromMap(Map<String, dynamic> json) {
    List<dynamic> productsJson = jsonDecode(json["products"]);
    List<Product> products = productsJson
        .map((productJson) => Product.fromMap(productJson))
        .toList();

    return Stall(
      stallName: json["stallname"],
      fairName: json["fairname"],
      category: json["category"],
      user: json["user"],
      products: products,
    );
  }

  Map<String, dynamic> toMap() => {
        "stallname": stallName,
        "fairname": fairName,
        "category": category,
        "user": user,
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
  final String location;
  final String imgurl;
  List<Stall> stalls;

  Fairs({
    required this.fairName,
    required this.lat,
    required this.lng,
    required this.duration,
    required this.startHour,
    required this.date,
    required this.location,
    this.imgurl = '',
    List<Stall>? stalls,
  }) : this.stalls = stalls ?? [];

  factory Fairs.fromMap(Map<String, dynamic> json) => Fairs(
        fairName: json["fairname"],
        lat: json["lat"],
        lng: json["long"],
        duration: json["duration"],
        startHour: json["starthour"],
        date: json["date"],
        location: json["location"],
        imgurl: json["imgurl"],

        // The stalls field will be populated later from the Stalls table
      );

  Map<String, dynamic> toMap() => {
        "fairname": fairName,
        "lat": lat,
        "long": lng,
        "duration": duration,
        "starthour": startHour,
        "date": date,
        "location": location,
        "imgurl": imgurl,
        // The stalls field is not included because it will be stored in the Stalls table
      };
  void addStall(Stall stall) {
    stalls.add(stall);
  }
}

class Review {
  final String stallName;
  final int value;
  final String message;

  Review({
    required this.stallName,
    required this.value,
    required this.message,
  });

  factory Review.fromMap(Map<String, dynamic> json) => Review(
        stallName: json["stallname"],
        value: json["value"],
        message: json["message"],
      );

  Map<String, dynamic> toMap() => {
        "stallname": stallName,
        "value": value,
        "message": message,
      };
}

class FairsDatabaseHelper {
  final supabase = Supabase.instance.client;

  Future<int> addFair(Fairs fair) async {
    // ignore: unused_local_variable
    var response = await supabase.from('fairs').insert(fair.toMap());

    return 1;
  }

  Future<List<Fairs>> getFairs() async {
    var response = await supabase.from('fairs').select();
    List<Fairs> fairs =
        (response as List).map((e) => Fairs.fromMap(e)).toList();

    for (Fairs fair in fairs) {
      var stallsResponse =
          await supabase.from('stalls').select().eq('fairname', fair.fairName);
      List<Stall> stalls =
          (stallsResponse as List).map((e) => Stall.fromMap(e)).toList();
      fair.stalls = stalls;
    }

    return fairs;
  }

  Future<List<Fairs>> getInRangeFairs(double rangeInKm) async {
    var response = await supabase.from('fairs').select();

    List<Fairs> fairs =
        (response as List).map((e) => Fairs.fromMap(e)).toList();
    LatLng currentLocation = await _getCurrentLocation();
    double myLatitude = currentLocation.latitude;
    double myLongitude = currentLocation.longitude;

    // Create a list of fairs with their distances
    List<Map<String, dynamic>> fairsWithDistances = fairs.map((fair) {
      double fairLatitude = fair.lat;
      double fairLongitude = fair.lng;

      // Calculate the distance using the Haversine formula
      double distance = calculateDistance(
          myLatitude, myLongitude, fairLatitude, fairLongitude);

      return {
        'fair': fair,
        'distance': distance,
      };
    }).toList();

    fairsWithDistances = fairsWithDistances
        .where((fairWithDistance) => fairWithDistance['distance'] <= rangeInKm)
        .toList()
      ..sort((a, b) => a['distance'].compareTo(b['distance']));

    fairs = fairs = fairsWithDistances
        .map((fairWithDistance) => fairWithDistance['fair'] as Fairs)
        .toList();

    for (Fairs fair in fairs) {
      var stallsResponse =
          await supabase.from('stalls').select().eq('fairname', fair.fairName);

      fair.stalls =
          (stallsResponse as List).map((e) => Stall.fromMap(e)).toList();
    }

    return fairs;
  }

  Future<int> updateFair(Fairs fair, Stall stall) async {
    var response = await supabase
        .from('fairs')
        .update(fair.toMap())
        .eq('fairname', fair.fairName);

    var insertResponse = await supabase.from('stalls').insert(stall.toMap());

    return 1;
  }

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

 Future<int> updateStall(Stall stall) async {

  var stallMap = Map<String, dynamic>.from(stall.toMap());

  stallMap.remove('stallname');

  var updateResponse = await supabase
      .from('stalls')
      .update(stallMap)
      .eq('fairname', stall.fairName);

  return 1;
}

  Future<int> addReview(Review review) async {
    // ignore: unused_local_variable
    var response = await supabase.from('reviews').insert(review.toMap());
    return 1;
  }

  Future<List<Review>> getReviews(String stallName) async {
    var response =
        await supabase.from('reviews').select().eq('stallname', stallName);
    List<Review> reviews =
        (response as List).map((e) => Review.fromMap(e)).toList();
    return reviews;
  }

  Future<double> getAverageReview(String stallName) async {
    var response =
        await supabase.from('reviews').select().eq('stallname', stallName);
    List<Review> reviews =
        (response as List).map((e) => Review.fromMap(e)).toList();

    if (reviews.isEmpty) {
      return 0.0;
    }

    double sum =
        reviews.fold(0, (previous, current) => previous + current.value);
    double average = sum / reviews.length;

    return double.parse((average).toStringAsFixed(1));
  }

  Future<Map<String, List<Review>>> getUserReviewsByStall(
      String username) async {
    var stallsResponse =
        await supabase.from('stalls').select().eq('user', username);
    List<Stall> userStalls =
        (stallsResponse as List).map((e) => Stall.fromMap(e)).toList();

    Map<String, List<Review>> stallReviewsMap = {};

    for (Stall stall in userStalls) {
      var reviewsResponse = await supabase
          .from('reviews')
          .select()
          .eq('stallname', stall.stallName);
      List<Review> stallReviews =
          (reviewsResponse as List).map((e) => Review.fromMap(e)).toList();
      stallReviewsMap[stall.stallName] = stallReviews;
    }

    return stallReviewsMap;
  }

  Future<List<Review>> getUserStallReviews(String username) async {
    var stallsResponse =
        await supabase.from('stalls').select().eq('user', username);
    List<Stall> userStalls =
        (stallsResponse as List).map((e) => Stall.fromMap(e)).toList();

    List<Review> allReviews = [];

    for (Stall stall in userStalls) {
      var reviewsResponse = await supabase
          .from('reviews')
          .select()
          .eq('stallname', stall.stallName);
      List<Review> stallReviews =
          (reviewsResponse as List).map((e) => Review.fromMap(e)).toList();
      allReviews.addAll(stallReviews);
    }

    return allReviews;
  }

  Future<double> getAverageUserReview(String username) async {
    List<Review> reviews = await getUserStallReviews(username);

    if (reviews.isEmpty) {
      return 0.0;
    }

    double sum = 0.0;

    for (Review review in reviews) {
      sum += review.value;
    }

    return sum / reviews.length;
  }

  Future<List<Stall>> getUserStall(String username) async {
    var stallsResponse =
        await supabase.from('stalls').select().eq('user', username);
    List<Stall> userStalls =
        (stallsResponse as List).map((e) => Stall.fromMap(e)).toList();
    return userStalls;
  }

  Future<void> deleteUserStalls(String username) async {
    var response = await supabase.from('stalls').delete().eq('user', username);
  }
}
