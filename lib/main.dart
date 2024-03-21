import 'package:flutter/material.dart';
import 'package:flutter_application_1/edicao.dart';
import 'package:flutter_application_1/provider.dart';
import 'package:flutter_application_1/user_form.dart';
import 'package:flutter_application_1/user_list.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:provider/provider.dart';
import 'geoloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return UserProvider(
      child: MaterialApp(
        title: 'Feira Finder',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
          useMaterial3: true,
        ),
        home: const MyHomePage(title: 'Feira Finder'),
      ),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return UserProvider(
      child: MaterialApp(
        title: 'Feira Finder',
        home: UserForm(),
        routes: {
          "/create": (_) => UserForm(),
          "/list": (_) => Userlist(),
        },
      ),
    );
  }
}

class MainPage extends StatefulWidget {
  const MainPage({super.key, required this.title});

  final String title;

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  @override
  Widget build(BuildContext context) => ChangeNotifierProvider<Geoloc>(
      create: (context) => Geoloc(),
      child: Builder(builder: (context) {
        final local = context.watch<Geoloc>();
        String mensagem = local.erro == ''
            ? 'Latitude: ${local.latitude}, Longitude: ${local.longitude}'
            : local.erro;

        return ContainerAll(
          child: Scaffold(
            appBar: AppBar(
              title: Text('Feira Finder'),
            ),
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(mensagem),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => SecondPage(
                                  latitude: local.latitude,
                                  longitude: local.longitude,
                                ),
                                ),
                      );
                    },
                    child: const Text('Abrir Mapa'),
                  ),
                ],
              ),
            ),
          ),
        );
      }),
    );
}

class SecondPage extends StatelessWidget {
  final double latitude;
  final double longitude;

  const SecondPage(
      {super.key, required this.latitude, required this.longitude});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mapa'),
      ),
      body: content(latitude, longitude),
    );
  }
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
