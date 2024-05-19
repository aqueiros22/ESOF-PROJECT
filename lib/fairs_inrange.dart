import 'dart:math';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/addstall.dart';
import 'package:flutter_application_1/fairs.dart';
import 'package:flutter_application_1/geoloc.dart';
import 'package:flutter_application_1/listfairs.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FairsInRangeListPage extends StatefulWidget {
  final double range;
  final String username;

  FairsInRangeListPage({required this.range, required this.username});

  @override
  _FairsInRangeListPageState createState() => _FairsInRangeListPageState();
}

class _FairsInRangeListPageState extends State<FairsInRangeListPage> {
  late Future<List<Fairs>> futureFairs;
  List<Fairs> favoriteFairs = [];
  late ValueNotifier<String> usernameNotifier;

  @override
  void initState() {
    super.initState();
    futureFairs = FairsDatabaseHelper().getInRangeFairs(widget.range);
    usernameNotifier = ValueNotifier<String>(widget.username);
    loadFavorites(usernameNotifier.value);
  }

  void loadFavorites(String? userId) async {
    if (userId == null) return;
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> favoriteFairIds =
        prefs.getStringList('favoriteFairs_$userId') ?? [];
    List<Fairs> fairs = await futureFairs;
    favoriteFairs =
        fairs.where((fair) => favoriteFairIds.contains(fair.fairName)).toList();
  }

  void saveFavorites(String? userId) async {
    if (userId == null) return;
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> favoriteFairIds =
        favoriteFairs.map((fair) => fair.fairName).toList();
    await prefs.setStringList('favoriteFairs_$userId', favoriteFairIds);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<LatLng>(
      future: _getCurrentLocation(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Container(
                color: Colors.white,
                child: Center(
                  child: SpinKitFadingCircle(
                    color: Colors.black,
                    size: 50.0,
                  ),
                ),
              );
        } else if (snapshot.hasError) {
          return Text('Error: ${snapshot.error}');
        } else {
          LatLng currentLocation = snapshot.data!;
          return Scaffold(
              appBar: AppBar(
                title: Text('Fairs in Range', style: TextStyle(fontSize: 24)),
              ),
              body: Column(children: [
                _buildViewFavouritrFairsButton(context),
                Expanded(
                  child: FutureBuilder<List<Fairs>>(
                    future: futureFairs,
                    builder: (context, snapshot) {
                      if (snapshot.hasData) {
                        return ListView.builder(
                          itemCount: snapshot.data!.length,
                          itemBuilder: (context, index) {
                            Fairs fair = snapshot.data![index];
                            double myLatitude = currentLocation.latitude;
                            double myLongitude = currentLocation.longitude;
                            double distance = calculateDistance(
                                myLatitude, myLongitude, fair.lat, fair.lng);
                            bool isFavorite = favoriteFairs.contains(fair);
                            return Card(
                              margin: EdgeInsets.all(8),
                              child: ListTile(
                                title: Text(fair.fairName,
                                    style: TextStyle(fontSize: 20)),
                                subtitle: Text(
                                    'Distance: ${distance.toStringAsFixed(2)} km',
                                    style: TextStyle(fontSize: 16)),
                                trailing: IconButton(
                                  icon: Icon(
                                    isFavorite
                                        ? Icons.favorite
                                        : Icons.favorite_border,
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      if (isFavorite) {
                                        favoriteFairs.remove(fair);
                                      } else {
                                        favoriteFairs.add(fair);
                                      }
                                      saveFavorites(usernameNotifier.value);
                                    });
                                  },
                                ),
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => FairDetailsPage(
                                          fair: fair,
                                          username: usernameNotifier.value),
                                    ),
                                  );
                                },
                              ),
                            );
                          },
                        );
                      } else if (snapshot.hasError) {
                        return Text('${snapshot.error}',
                            style: TextStyle(fontSize: 18));
                      }

                      return Container();
                    },
                  ),
                )
              ]));
        }
      },
    );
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

  Widget _buildViewFavouritrFairsButton(BuildContext context) {
    return Container(
      height: 55,
      width: MediaQuery.of(context).size.width * .9,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Colors.black, // Updated color
      ),
      child: TextButton(
        onPressed: () {
          Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => FavoriteFairsPage(
                    favoriteFairs: favoriteFairs,
                    username: usernameNotifier.value),
              ));
        },
        child: const Text(
          "View Favourite Fairs",
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}

class FairDetailsPage extends StatelessWidget {
  final Fairs fair;
  final String username;

  FairDetailsPage({required this.fair, required this.username});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(fair.fairName, style: TextStyle(fontSize: 24)),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(8),
          child: ListView(
            children: [
              Card(
                elevation: 4,
                margin: EdgeInsets.symmetric(vertical: 10),
                child: Padding(
                  padding: EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('${fair.location}', style: TextStyle(fontSize: 18)),
                      SizedBox(height: 5),
                      Text('${fair.date}', style: TextStyle(fontSize: 18)),
                      SizedBox(height: 5),
                      Text('${fair.duration}', style: TextStyle(fontSize: 18)),
                      SizedBox(height: 5),
                      Text('${fair.startHour}', style: TextStyle(fontSize: 18)),
                    ],
                  ),
                ),
              ),
              Divider(),
              _buildAddBoothButton(context),
              Divider(),
              ...fair.stalls.map((stall) {
                return Card(
                  elevation: 2,
                  margin: EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    title: Text(stall.stallName,
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold)),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(stall.category,
                            style: TextStyle(fontSize: 18, color: Colors.grey)),
                        ListView.builder(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemCount: stall.products.length,
                          itemBuilder: (context, index) {
                            return Text(
                                '- ${stall.products[index].productName} | ${stall.products[index].price} €',
                                style: TextStyle(fontSize: 16));
                          },
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAddBoothButton(BuildContext context) {
    return Container(
      height: 55,
      width: MediaQuery.of(context).size.width * .9,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Colors.black, // Updated color
      ),
      child: TextButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) =>
                    AddStallPage(fair: fair, username: username)),
          );
        },
        child: const Text(
          "Add Booth",
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}
