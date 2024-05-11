import 'package:flutter/material.dart';
import 'package:flutter_application_1/fairs.dart';
import 'package:flutter_application_1/geoloc.dart';

class FairsListPage extends StatefulWidget {
  @override
  _FairsListPageState createState() => _FairsListPageState();
}

class _FairsListPageState extends State<FairsListPage> {
  late Future<List<Fairs>> futureFairs;

  @override
  void initState() {
    super.initState();
    futureFairs = FairsDatabaseHelper().getFairs();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('List of Fairs', style: TextStyle(fontSize: 24)),
      ),
      body: FutureBuilder<List<Fairs>>(
        future: futureFairs,
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return ListView.builder(
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                Fairs fair = snapshot.data![index];
                return Card(
                  margin: EdgeInsets.all(8),
                  child: ListTile(
                    title: Text(fair.fairName, style: TextStyle(fontSize: 20)),
                    subtitle: Text('Date: ${fair.date}', style: TextStyle(fontSize: 16)),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => FairDetailsPage(fair: fair),
                        ),
                      );
                    },
                  ),
                );
              },
            );
          } else if (snapshot.hasError) {
            return Text('${snapshot.error}', style: TextStyle(fontSize: 18));
          }

          // By default, show a loading spinner.
          return CircularProgressIndicator();
        },
      ),
    );
  }
}

class FairDetailsPage extends StatelessWidget {
  final Fairs fair;

  FairDetailsPage({required this.fair});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: Icon(Icons.arrow_back),
                    onPressed: () => Navigator.pop(context),
                  ),
                  Text(fair.fairName, style: TextStyle(fontSize: 24)),
                  IconButton(
                    icon: Icon(Icons.add),
                    onPressed: () {
                      // Add your function to add a booth here
                    },
                  ),
                ],
              ),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.5),
                      spreadRadius: 5,
                      blurRadius: 7,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
                margin: EdgeInsets.symmetric(vertical: 10),
                padding: EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Date: ${fair.date}', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black)),
                    SizedBox(height: 5),
                    Text('Start Hour: ${fair.startHour}', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black)),
                    SizedBox(height: 5),
                    Text('Duration: ${fair.duration}', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black)),
                  ],
                ),
              ),
              SizedBox(height: 10),
              ...fair.stalls.map((stall) {
                return Card(
                  margin: EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    title: Text(stall.stallName, style: TextStyle(fontSize: 20)),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(stall.category, style: TextStyle(fontSize: 18)),
                        ListView.builder(
                          shrinkWrap: true,
                          itemCount: stall.products.length,
                          itemBuilder: (context, index) {
                            return Text(
                                '- ${stall.products[index].productName} | ${stall.products[index].price} €',
                                style: TextStyle(fontSize: 16));
                          },
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ],
          ),
        ),
      ),
    );
  }
}