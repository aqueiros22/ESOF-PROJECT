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
              SizedBox(height: 10),
              TextFormField(
                  key: Key('fairName'),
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
                key: Key('address'),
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
                key: Key('duration'),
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
              key: Key('startHour'),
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
            Container(
                height: 55,
                width: MediaQuery.of(context).size.width * .9,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: Colors.black, // Updated color
                ),
                child: TextButton(
                  onPressed: () {
                     if (_dateController.text.isEmpty || _imgurlController.text.isEmpty || _fairNameController.text.isEmpty || _addressController.text.isEmpty || _durationController.text.isEmpty || _startHourController.text.isEmpty) {
                      showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return AlertDialog(
                            title: Text('Error'),
                            content: Text('Please fill in all fields.'),
                            actions: <Widget>[
                              TextButton(
                                child: const Text("OK", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),),
                                onPressed: () {
                                  Navigator.of(context).pop();
                                },
                              ),
                            ],
                          );
                        },
                      );
                    } else {
                    _addFair();
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) =>
                              HomePage(username: widget.username)),
                    );
                  }
                  },
                  child: const Text(
                    "Create Fair",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.black,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
        currentIndex: 0,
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
}
