import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_application_1/addstall.dart';
import 'package:flutter_application_1/createfair.dart';
import 'package:flutter_application_1/fairs.dart';
import 'package:flutter_application_1/listfairs.dart';
import 'package:flutter_application_1/login/signup.dart';
import 'package:flutter_application_1/profile.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:flutter_application_1/geoloc.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SignUpHomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  final String? username;

  const HomePage({Key? key, this.username}) : super(key: key);

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late ValueNotifier<String?> usernameNotifier;

  @override
  void initState() {
    super.initState();
    usernameNotifier = ValueNotifier<String?>(widget.username);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          const SizedBox(height: 100), // Add SizedBox to create space
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              'Hi, ${widget.username ?? "Guest"}',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Expanded(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildOpenMapButton(context),
                  const SizedBox(height: 20),
                  _buildCreateFairButton(context),
                  const SizedBox(height: 20),
                  _buildViewFairsButton(context),
                  const SizedBox(height: 20),
                  _buildAddBoothButton(context),
                ],
              ),
            ),
          ),
          Container(
            color: Colors.black,
            height: 50,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Opacity(
                  opacity: 0.5,
                  child: IconButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) =>
                                HomePage(username: widget.username)),
                      );
                    },
                    icon: Icon(Icons.home, color: Colors.white),
                  ),
                ),
                IconButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) =>
                              ProfilePage(username: widget.username)),
                    );
                  },
                  icon: Icon(Icons.person, color: Colors.white),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOpenMapButton(BuildContext context) {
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
            MaterialPageRoute(builder: (context) => MapScreen()),
          );
        },
        child: const Text(
          "Open Map",
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }

  Widget _buildCreateFairButton(BuildContext context) {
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
            MaterialPageRoute(builder: (context) => CreateFairPage()),
          );
        },
        child: const Text(
          "Create Fair",
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }

  Widget _buildViewFairsButton(BuildContext context) {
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
            MaterialPageRoute(builder: (context) => FairsListPage()),
          );
        },
        child: const Text(
          "View Fairs",
          style: TextStyle(color: Colors.white),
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
            MaterialPageRoute(builder: (context) => AddStallPage()),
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

class MapScreen extends StatefulWidget {
  @override
  _MapScreenState createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  GoogleMapController? _googleMapController;
  Set<Marker> _fairMarkers = {};
  FairsDatabaseHelper _databaseHelper = FairsDatabaseHelper();

  @override
  void initState() {
    super.initState();
    _loadFairsFromDatabase();
  }

  Future<void> _loadFairsFromDatabase() async {
    List<Fairs> fairs = await _databaseHelper.getFairs();
    setState(() {
      _fairMarkers = _getFairMarkers(fairs);
    });
  }

  Set<Marker> _getFairMarkers(List<Fairs> fairs) {
    Set<Marker> markers = {};
    for (Fairs fair in fairs) {
      markers.add(
        Marker(
          markerId: MarkerId(fair.fairName),
          position: LatLng(fair.lat, fair.lng),
          infoWindow: InfoWindow(
            title: fair.fairName,
          ),
        ),
      );
    }
    return markers;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: const Text("Map"),
      ),
      body: FutureBuilder(
        future: _getCurrentLocation(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else {
            final LatLng currentLocation = snapshot.data as LatLng;
            return GoogleMap(
              onMapCreated: (controller) {
                _googleMapController = controller;
              },
              initialCameraPosition: CameraPosition(
                target: currentLocation,
                zoom: 11.5,
              ),
              markers: _fairMarkers,
              onTap: (LatLng latLng) {
                // Você pode adicionar manipuladores de eventos de toque aqui se desejar.
              },
            );
          }
        },
      ),
    );
  }

  Future<LatLng> _getCurrentLocation() async {
    final Geoloc geoloc = Geoloc();
    await geoloc.getPosicao();
    return LatLng(geoloc.latitude, geoloc.longitude);
  }
}
