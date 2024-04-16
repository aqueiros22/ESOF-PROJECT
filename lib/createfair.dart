import 'package:flutter/material.dart';
import 'package:flutter_application_1/fairs.dart';
import 'package:flutter_application_1/main.dart';

class CreateFairPage extends StatefulWidget {
  @override
  _CreateFairPageState createState() => _CreateFairPageState();
}

class _CreateFairPageState extends State<CreateFairPage> {
  final _formKey = GlobalKey<FormState>();
  final _fairNameController = TextEditingController();
  final _latController = TextEditingController();
  final _lngController = TextEditingController();
  final _durationController = TextEditingController();
  final _startHourController = TextEditingController();

  @override
  Widget build(BuildContext context) {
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
                controller: _latController,
                decoration: InputDecoration(labelText: 'Latitude'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor, insira a latitude';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _lngController,
                decoration: InputDecoration(labelText: 'Longitude'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor, insira a longitude';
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
                controller: _startHourController,
                decoration: InputDecoration(labelText: 'Hora de Início'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor, insira a hora de início';
                  }
                  return null;
                },
              ),
              ElevatedButton(
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    final db = FairsDatabaseHelper();
                  try {
                      await db.addFair(
                        Fairs(
                          fairName: _fairNameController.text,
                          lat: double.parse(_latController.text),
                          lng: double.parse(_lngController.text),
                          duration: _durationController.text,
                          startHour: _startHourController.text,
                        ),
                      );
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => HomePage(), // replace with your next page
                        ),
                      );
                    } catch (e) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Failed to add fair: $e'),
                        ),
                      );
                    }
                  }
                },
                child: Text('Criar Feira'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}