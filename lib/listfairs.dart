import 'package:flutter/material.dart';
import 'package:flutter_application_1/addstall.dart';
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
                    subtitle: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(' ${fair.location}', style: TextStyle(fontSize: 16)),
                      Text(' ${fair.date}', style: TextStyle(fontSize: 16)),
                    ],
                  ),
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
      appBar: AppBar(
        title: Text(fair.fairName, style: TextStyle(fontSize: 24)),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(8),
          child: ListView(
            children: [
              Card(
                elevation: 4,
                margin: EdgeInsets.symmetric(vertical: 10),
                child: Padding(
                  padding: EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('${fair.location}', style: TextStyle(fontSize: 18)),
                      SizedBox(height: 5),
                      Text('${fair.date}', style: TextStyle(fontSize: 18)),
                      SizedBox(height: 5),
                      Text('${fair.duration}', style: TextStyle(fontSize: 18)),
                      SizedBox(height: 5),
                      Text('${fair.startHour}', style: TextStyle(fontSize: 18)),
                    ],
                  ),
                ),
              ),
              Divider(),
              _buildAddBoothButton(context),
              Divider(),
              ...fair.stalls.map((stall) {
                return Card(
                  elevation: 2,
                  margin: EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    title: Text(stall.stallName, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(stall.category, style: TextStyle(fontSize: 18, color: Colors.grey)),
                        ListView.builder(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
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
    Widget _buildAddBoothButton(BuildContext context) {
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
            MaterialPageRoute(builder: (context) => AddStallPage(fair: fair,)),
          );
        },
        child: const Text(
          "Add Booth",
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}
