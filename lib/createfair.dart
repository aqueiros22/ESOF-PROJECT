import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/profile.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_application_1/fairs.dart';
import 'package:flutter_application_1/main.dart';
import 'package:intl/intl.dart';

class CreateFairPage extends StatefulWidget {
  final String username;
  const CreateFairPage({Key? key, required this.username}) : super(key: key);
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
  final _imgurlController = TextEditingController();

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
              location: _addressController.text,
              imgurl: _imgurlController.text,
            ),
          );
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => HomePage(username: widget.username),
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
        final double lng = location['lng']; // Debug print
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
        backgroundColor: Colors.black,
        title: const Text(
          'Create Fair',
          style: TextStyle(
            fontSize: 24,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_rounded,
            color: Colors.white,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        elevation: 0,
      ),
      body: Form(
        key: _formKey,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: ListView(
            children: <Widget>[
              TextFormField(
              controller: _fairNameController,
              decoration: const InputDecoration(
                labelText: 'Fair Name',
                labelStyle: TextStyle(color: Colors.black),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.black),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey),
                ),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter the fair name';
                }
                return null;
              },
            ),
            SizedBox(height: 10),
            TextFormField(
              controller: _addressController,
              decoration: const InputDecoration(
                labelText: 'Address',
                labelStyle: TextStyle(color: Colors.black),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.black),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey),
                ),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter the address';
                }
                return null;
              },
            ),
            SizedBox(height: 10),
            TextFormField(
              controller: _durationController,
              decoration: const InputDecoration(
                labelText: 'Duration',
                labelStyle: TextStyle(color: Colors.black),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.black),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey),
                ),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter the duration';
                }
                return null;
              },
            ),
            SizedBox(height: 10),
            TextFormField(
              controller: _dateController,
              decoration: const InputDecoration(
                labelText: 'Date',
                labelStyle: TextStyle(color: Colors.black),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.black),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey),
                ),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter the date';
                }
                return null;
              },
              onTap: () async {
                FocusScope.of(context).requestFocus(new FocusNode());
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
            SizedBox(height: 10),
            TextFormField(
              controller: _startHourController,
              decoration: const InputDecoration(
                labelText: 'Start Hour',
                labelStyle: TextStyle(color: Colors.black),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.black),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey),
                ),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter the start hour';
                }
                return null;
              },
              onTap: () async {
                FocusScope.of(context).requestFocus(new FocusNode());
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
            SizedBox(height: 10),
            TextFormField(
              controller: _imgurlController,
              decoration: const InputDecoration(
                labelText: 'Image URL',
                labelStyle: TextStyle(color: Colors.black),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.black),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey),
                ),
              ),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: _addFair,
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.white, backgroundColor: Colors.black, // Change the text color to white
                  minimumSize: Size(double.infinity, 50), // Make the button larger
                ),
                child: const Text(
                  'Create Fair',
                  style: TextStyle(fontSize: 20), // Increase the font size
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar:  Container(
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
                        builder: (context) => HomePage(username: widget.username)),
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
}
