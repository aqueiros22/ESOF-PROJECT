import 'package:flutter/material.dart';
import 'package:flutter_application_1/addstall.dart';
import 'package:flutter_application_1/createfair.dart';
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
    return  MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SignUpHomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  final String? username; // Define username como um parâmetro opcional

  // Construtor da HomePage que aceita username como um parâmetro opcional
  const HomePage({Key? key, this.username}) : super(key: key);

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late ValueNotifier<String?> usernameNotifier; // Define usernameNotifier como um ValueNotifier opcional

  @override
  void initState() {
    super.initState();
    // Inicializa o usernameNotifier com o valor inicial do username, se fornecido
    usernameNotifier = ValueNotifier<String?>(widget.username);
  }

  @override
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: Row(
          children: <Widget>[
            CircleAvatar(
              radius: 15,
              backgroundColor: Colors.white,
              child: Container(
                padding: EdgeInsets.all(2),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.black, width: 3),
                ),
                child: ClipOval(
                  child: Image.asset('lib/assets/FeiraIcon.png', height: 24),
                ),
              ),
            ),
            SizedBox(width: 8),
            Container(
              padding: EdgeInsets.all(8),
              child: ValueListenableBuilder<String?>(
                valueListenable: usernameNotifier,
                builder: (context, username, child) {
                  return Text(
                    username != null ? 'Bem-vindo, $username' : 'Bem-vindo',
                    style: TextStyle(color: Colors.white),
                  );
                },
              ),
            ),
          ],
        ),
      ),
            body: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => MapScreen(),
                        ),
                      );
                    },
                    child: Text('Abrir Mapa'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.greenAccent, // Define a cor de fundo do botão
                    )
                ),
                SizedBox(height: 20), // Add some space between the buttons
                ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => CreateFairPage()),
                      );
                    },
                    child: Text('Criar Feira'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.greenAccent, // Define a cor de fundo do botão
                    )
                ),
                SizedBox(height: 20), // Add some space between the buttons
                ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => FairsListPage()),
                      );
                    },
                    child: Text('Ver Feiras'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.greenAccent, // Define a cor de fundo do botão
                    )
                ),
                SizedBox(height: 20), // Add some space between the buttons
                ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => AddStallPage()),
                      );
                    },
                    child: Text('Adicionar Barracas'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.greenAccent, // Define a cor de fundo do botão
                    )
                ),
                SizedBox(height: 20),
                Opacity(
                  opacity: 0.5,
                  child: Image(
                    image: AssetImage('lib/assets/LogoFeira.png'),
                    height: 400,
                  ),
                )
              ],
            ),
            floatingActionButton: FloatingActionButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ProfilePage(username: widget.username)),
                );
              },
              child: Icon(Icons.person, color: Colors.white),
              backgroundColor: Colors.greenAccent, // Define a cor de fundo do botão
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
  Marker? _origin;
  Marker? _destination;

  @override
  void dispose() {
    _googleMapController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: const Text("Map"),
        actions: [
          if (_origin != null)
            TextButton(
              onPressed: () => _googleMapController?.animateCamera(
                CameraUpdate.newCameraPosition(
                  CameraPosition(
                    target: _origin!.position,
                    zoom: 14.5,
                    tilt: 50.0,
                  ),
                ),
              ),
              child: const Text('Origin'),
            ),
          if (_destination != null)
            TextButton(
              onPressed: () => _googleMapController?.animateCamera(
                CameraUpdate.newCameraPosition(
                  CameraPosition(
                    target: _destination!.position,
                    zoom: 14.5,
                    tilt: 50.0,
                  ),
                ),
              ),
              child: const Text('Destination'),
            ),
        ],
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
              myLocationButtonEnabled: false,
              zoomControlsEnabled: false,
              initialCameraPosition: CameraPosition(
                target: currentLocation,
                zoom: 11.5,
              ),
              onMapCreated: (controller) {
                _googleMapController = controller;
              },
              markers: {
                if (_origin != null) _origin!,
                if (_destination != null) _destination!,
              },
              onLongPress: _addMarker,
            );
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final LatLng currentLocation = await _getCurrentLocation();
          _googleMapController?.animateCamera(
            CameraUpdate.newCameraPosition(
              CameraPosition(
                target: currentLocation,
                zoom: 11.5,
              ),
            ),
          );
        },
        child: const Icon(Icons.center_focus_strong),
      ),
    );
  }

  Future<LatLng> _getCurrentLocation() async {
    final Geoloc geoloc = Geoloc();
    await geoloc.getPosicao();
    return LatLng(geoloc.latitude, geoloc.longitude);
  }

  void _addMarker(LatLng argument) {
    if (_origin == null || (_origin != null && _destination != null)) {
      setState(() {
        _origin = Marker(
          markerId: const MarkerId('origin'),
          infoWindow: const InfoWindow(title: 'Origin'),
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueGreen),
          position: argument,
        );
        _destination = null;
      });
    } else {
      setState(() {
        _destination = Marker(
          markerId: const MarkerId('destination'),
          infoWindow: const InfoWindow(title: 'Destination'),
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
          position: argument,
        );
      });
    }
  }
}
