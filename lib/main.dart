import 'package:flutter/material.dart';
import 'package:flutter_application_1/addstall.dart';
import 'package:flutter_application_1/createfair.dart';
import 'package:flutter_application_1/listfairs.dart';
import 'package:flutter_application_1/login/signup.dart';
import 'package:flutter_application_1/profile.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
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
                        MaterialPageRoute(builder: (context) => SecondPage()),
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

class SecondPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Mapa'),
      ),
      body: FutureBuilder<Position>(
        future: _getCurrentLocation(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Erro: ${snapshot.error}'));
          } else {
            return content(snapshot.data!.latitude, snapshot.data!.longitude);
          }
        },
      ),
    );
  }

  Widget content(double latitude, double longitude) {
    return FlutterMap(
      options: MapOptions(
        initialCenter: LatLng(latitude, longitude),
        initialZoom: 8,
        interactionOptions:
        const InteractionOptions(flags: ~InteractiveFlag.doubleTapZoom),
      ),
      children: [openStreetMapTileLayer],
    );
  }
  TileLayer get openStreetMapTileLayer => TileLayer(
    urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
    userAgentPackageName: 'dev.fleaflet.flutter_map.example',
  );
}

Future<Position> _getCurrentLocation() async {
  bool serviceEnabled;
  LocationPermission permission;

  serviceEnabled = await Geolocator.isLocationServiceEnabled();
  if (!serviceEnabled) {
    throw 'Serviço de localização desativado';
  }

  permission = await Geolocator.checkPermission();
  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied) {
      throw 'Permissão de localização negada';
    }
  }

  if (permission == LocationPermission.deniedForever) {
    throw 'Permissão de localização negada permanentemente';
  }

  return await Geolocator.getCurrentPosition();
}


class ThirdPage extends StatelessWidget {
  final double latitude;
  final double longitude;

  const ThirdPage(
      {Key? key, required this.latitude, required this.longitude}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mapa'),
      ),
      body: content(latitude, longitude),
    );
  }

  Widget content(double latitude, double longitude) {
    return FlutterMap(
      options: MapOptions(
        initialCenter: LatLng(latitude, longitude),
        initialZoom: 8,
        interactionOptions:
        const InteractionOptions(flags: ~InteractiveFlag.doubleTapZoom),
      ),
      children: [openStreetMapTileLayer],
    );
  }

  TileLayer get openStreetMapTileLayer => TileLayer(
    urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
    userAgentPackageName: 'dev.fleaflet.flutter_map.example',
  );
}