import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/createfair.dart';
import 'package:flutter_application_1/fairs.dart';
import 'package:flutter_application_1/fairs_inrange.dart';
import 'package:flutter_application_1/listfairs.dart';
import 'package:flutter_application_1/login/login.dart';
import 'package:flutter_application_1/profile.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:flutter_application_1/geoloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_application_1/directions.dart';
import 'package:flutter_application_1/directions2.dart';




void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://lsblemfihplozkchcigy.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImxzYmxlbWZpaHBsb3prY2hjaWd5Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3MTUwODExMDMsImV4cCI6MjAzMDY1NzEwM30.l4E2VDsXXREV_oBgtpshur8bfHwrOg3EUe1uAl4Zduo',
  );
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginScreen(),
    );
  }
}



class HomePage extends StatefulWidget {
  final String username;

  HomePage({required this.username});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          'Welcome ${widget.username}',
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        
        centerTitle: true,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.black, Colors.black],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      backgroundColor: Colors.grey[200],
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(20.0),
            child: Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: Padding(
                padding: EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    const SizedBox(height: 120),

                    const SizedBox(height: 30),
                    _buildCreateFairButton(context),
                    const SizedBox(height: 20),
                    _buildViewFairsButton(context),
                    const SizedBox(height: 20),
                    _buildViewInRangeFairsButton(context),
                    const SizedBox(height: 40),
                    const Opacity(
                      opacity: 1,
                      child: Image(
                        image: AssetImage('lib/assets/LogoFeira.png'),
                        width: 150,
                        height: 150,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.black,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.map),
            label: 'Map',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
        onTap: (index) {
          switch (index) {
            case 0:
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => HomePage(username: widget.username),
                ),
              );
              break;
            case 1:
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => MapScreen(username: widget.username),
                ),
              );
              break;
            case 2:
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      ProfilePage(username: widget.username),
                ),
              );
              break;
          }
        },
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
            MaterialPageRoute(
                builder: (context) =>
                    CreateFairPage(username: widget.username)),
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
            MaterialPageRoute(
                builder: (context) =>
                    FairsListPage(username: widget.username)),
          );
        },
        child: const Text(
          "View Fairs",
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }

  Widget _buildViewInRangeFairsButton(BuildContext context) {
    return Container(
      height: 55,
      width: MediaQuery.of(context).size.width * .9,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Colors.black, // Updated color
      ),
      child: TextButton(
        onPressed: () async {
          final range = await _showRangeInputDialog(context);
          if (range != null) {
            Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => FairsInRangeListPage(
                        range: range,
                        username: widget.username,
                      )),
            );
          }
        },
        child: const Text(
          "View Local Fairs",
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }

  Future<double?> _showRangeInputDialog(BuildContext context) async {
    final rangeController = TextEditingController();
    return showDialog<double>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Enter Range'),
          content: SingleChildScrollView(
            child: TextField(
              controller: rangeController,
              decoration: const InputDecoration(
                labelText: 'Enter range in km',
              ),
              keyboardType: TextInputType.number,
            ),
          ),
          actions: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                TextButton(
                  child: const Text("OK", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),),
                  onPressed: () {
                    if (rangeController.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Please enter a range')),
                      );
                    } else {
                      try {
                        double range = double.parse(rangeController.text);
                        Navigator.of(context).pop(range);
                      } catch (e) {
                        // Show a message if the range is not a valid number
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Please enter a valid range')),
                        );
                        rangeController.clear();
                      }
                    }
                  },
                ),
                TextButton(
                  child: const Text("Cancel", style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),),
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}

class MapScreen extends StatefulWidget {
  final String username;
  const MapScreen({Key? key, required this.username}) : super(key: key);
  @override
  _MapScreenState createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  // ignore: unused_field
  GoogleMapController? _googleMapController;
  Set<Marker> _fairMarkers = {};
  final FairsDatabaseHelper _databaseHelper = FairsDatabaseHelper();

  final DirectionsRepository _directionsRepository = DirectionsRepository(dio: Dio());
  Directions? _directions;
  @override
  void initState() {
    super.initState();
    _loadFairsFromDatabase();
  }

  Future<void> _loadFairsFromDatabase() async {
    List<Fairs> fairs = await _databaseHelper.getFairs();
    Set<Marker> markers = await _getFairMarkers(fairs);
    setState(() {
      _fairMarkers = markers;
    });
  }


  Future<Set<Marker>> _getFairMarkers(List<Fairs> fairs) async {
    Set<Marker> markers = {};
    for (Fairs fair in fairs) {
      markers.add(
        Marker(
          markerId: MarkerId(fair.fairName),
          position: LatLng(fair.lat, fair.lng),
          infoWindow: InfoWindow(
            title: fair.fairName,
          ),
          onTap: () {
            _getDirections(LatLng(fair.lat, fair.lng));
          },
        ),
      );
    }
    return markers;
  }
Future<void> _getDirections(LatLng destination) async {
    final directions = await _directionsRepository.fetchRoute(
      startPoint: await _getCurrentLocation(),
      endPoint: destination,
    );
    setState(() => _directions = directions);
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder(
        future: _getCurrentLocation(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
                child: SpinKitFadingCircle(
              color: Colors.black,
              size: 50.0,
            ));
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
              myLocationEnabled: true,
              polylines: _directions != null
                  ? {
                      Polyline(
                        polylineId: const PolylineId('overview_polyline'),
                        points: _directions!.polylinePoints
                            .map((e) => LatLng(e.latitude, e.longitude))
                            .toList(),
                        color: Colors.blue,
                        width: 5,
                      ),
                    }
                  : {}
            );
          }
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.black,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
        currentIndex: 1,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.map),
            label: 'Map',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
        onTap: (index) {
          switch (index) {
            case 0:
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => HomePage(username: widget.username),
                ),
              );
              break;
            case 1:
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => MapScreen(username: widget.username),
                ),
              );
              break;
            case 2:
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProfilePage(username: widget.username),
                ),
              );
              break;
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
