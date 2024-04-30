import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_application_1/fairs.dart';
import 'package:flutter_application_1/main.dart';
import 'package:intl/intl.dart';

class CreateFairPage extends StatefulWidget {
  @override
  _CreateFairPageState createState() => _CreateFairPageState();
}

class _CreateFairPageState extends State<CreateFairPage> {
  final _formKey = GlobalKey<FormState>();
  final _fairNameController = TextEditingController();
  final _addressController = TextEditingController();
  final _durationController = TextEditingController();
  final _dateController = TextEditingController();
  final _startHourController = TextEditingController();

  Future<void> _addFair() async {
    if (_formKey.currentState!.validate()) {
      final address = _addressController.text;
      final coordinates = await _getCoordinatesFromAddress(address);
      if (coordinates != null &&
          coordinates.containsKey('lat') &&
          coordinates.containsKey('lng')) {
        final db = FairsDatabaseHelper();
        try {
          await db.addFair(
            Fairs(
              fairName: _fairNameController.text,
              lat: coordinates['lat']!,
              lng: coordinates['lng']!,
              duration: _durationController.text,
              startHour: _startHourController.text,
              date: _dateController.text,
              address: _addressController.text,
            ),
          );
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => HomePage(),
            ),
          );
        } catch (e) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Failed to add fair: $e'),
            ),
          );
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to get coordinates for the address'),
          ),
        );
      }
    }
  }

  Future<Map<String, double>?> _getCoordinatesFromAddress(
      String address) async {
    final apiKey = 'AIzaSyC_obF8dUIF9CeZDb1Vew4g1uC8Ki3TVO8';
    final encodedAddress = Uri.encodeComponent(address);
    final apiUrl =
        'https://maps.googleapis.com/maps/api/geocode/json?address=$encodedAddress&key=$apiKey';

    final response = await http.get(Uri.parse(apiUrl));
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      if (data['status'] == 'OK') {
        final location = data['results'][0]['geometry']['location'];
        final double lat = location['lat'];
        final double lng = location['lng'];
        print('Latitude: $lat, Longitude: $lng'); // Debug print
        return {'lat': lat, 'lng': lng};
      }
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    DateTime selectedDate = DateTime.now();
    TimeOfDay selectedTime = TimeOfDay.now();

    return Scaffold(
      appBar: AppBar(
        title: Text('Criar Feira'),
      ),
      body: Form(
        key: _formKey,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: <Widget>[
              TextFormField(
                controller: _fairNameController,
                decoration: InputDecoration(labelText: 'Nome da Feira'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor, insira o nome da feira';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _addressController,
                decoration: InputDecoration(labelText: 'Endereço'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor, insira o endereço';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _durationController,
                decoration: InputDecoration(labelText: 'Duração'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor, insira a duração';
                  }
                  return null;
                },
              ),
             TextFormField(
                controller: _dateController,
                decoration: InputDecoration(labelText: 'Data'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor, insira a data';
                  }
                  return null;
                },
                onTap: () async {
                  FocusScope.of(context).requestFocus(new FocusNode()); // to prevent opening the onscreen keyboard
                  final DateTime? pickedDate = await showDatePicker(
                    context: context,
                    initialDate: selectedDate,
                    firstDate: DateTime(2000),
                    lastDate: DateTime(2100),
                  );
                  if (pickedDate != null && pickedDate != selectedDate) {
                    selectedDate = pickedDate;
                    _dateController.text = DateFormat('yyyy-MM-dd').format(selectedDate);
                  }
                },
              ),
              TextFormField(
                controller: _startHourController,
                decoration: InputDecoration(labelText: 'Hora de Início'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor, insira a hora de início';
                  }
                  return null;
                },
                onTap: () async {
                  FocusScope.of(context).requestFocus(new FocusNode()); // to prevent opening the onscreen keyboard
                  final TimeOfDay? pickedTime = await showTimePicker(
                    context: context,
                    initialTime: selectedTime,
                  );
                  if (pickedTime != null && pickedTime != selectedTime) {
                    selectedTime = pickedTime;
                    _startHourController.text = '${selectedTime.format(context)}';
                  }
                },
              ),
              ElevatedButton(
                onPressed: _addFair,
                child: Text('Criar Feira'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
