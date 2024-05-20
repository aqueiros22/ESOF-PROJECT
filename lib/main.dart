import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_application_1/createfair.dart';
import 'package:flutter_application_1/fairs.dart';
import 'package:flutter_application_1/fairs_inrange.dart';
import 'package:flutter_application_1/listfairs.dart';
import 'package:flutter_application_1/login/login.dart';
import 'package:flutter_application_1/login/signup.dart';
import 'package:flutter_application_1/profile.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:flutter_application_1/geoloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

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
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginScreen(),
    );
  }
}

class HomePage extends StatefulWidget {
  final String username;

  const HomePage({Key? key, required this.username}) : super(key: key);

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late ValueNotifier<String> usernameNotifier;

  @override
  void initState() {
    super.initState();
    usernameNotifier = ValueNotifier<String>(widget.username);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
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
           Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(height: 10),
                  _buildCreateFairButton(context),
                  const SizedBox(height: 20),
                  _buildViewFairsButton(context),
                  const SizedBox(height: 20),
                  _buildViewInRangeFairsButton(context),
                ],
              ),
            ),

          const SizedBox(height: 40), 
          const Opacity(
            opacity: 1,
            child: Image(
              image: AssetImage('lib/assets/LogoFeira.png'),
            ),
          ),
        ],
        ),
      ),
    bottomNavigationBar: Container(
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
                Opacity(
                  opacity: 1,
                  child: IconButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => MapScreen(
                            username: widget.username,
                          ),
                        ),
                      );
                    },
                    icon: Icon(Icons.map, color: Colors.white),
                  ),
                ),
                Opacity(
                  opacity: 1,
                  child: IconButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ProfilePage(
                            username: widget.username,
                          ),
                        ),
                      );
                    },
                    icon: Icon(Icons.person, color: Colors.white),
                  ),
                ),
              ],
            ),
          )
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
                    FairsListPage(username: usernameNotifier.value)),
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
                        username: usernameNotifier.value,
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
          ),),
          actions: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                TextButton(
                  child: Text('OK'),
                  onPressed: () {
                    if (rangeController.text.isEmpty) {
                      // Show a message if the range was not entered
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Please enter a range')),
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
                  child: Text('Cancel'),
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
  GoogleMapController? _googleMapController;
  Set<Marker> _fairMarkers = {};
  final FairsDatabaseHelper _databaseHelper = FairsDatabaseHelper();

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
      body: FutureBuilder(
        future: _getCurrentLocation(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: SpinKitFadingCircle(
                  color: Colors.black,
                  size: 50.0,));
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
              },
            );
          }
        },
      ),
      bottomNavigationBar: Container(
        color: Colors.black,
        height: 50,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Opacity(
              opacity: 1,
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
            Opacity(
              opacity: 0.5,
              child: IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => MapScreen(
                              username: widget.username,
                            )),
                  );
                },
                icon: Icon(Icons.map, color: Colors.white),
              ),
            ),
            Opacity(
              opacity: 1,
              child: IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => ProfilePage(
                              username: widget.username,
                            )),
                  );
                },
                icon: Icon(Icons.person, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<LatLng> _getCurrentLocation() async {
    final Geoloc geoloc = Geoloc();
    await geoloc.getPosicao();
    return LatLng(geoloc.latitude, geoloc.longitude);
  }
}
