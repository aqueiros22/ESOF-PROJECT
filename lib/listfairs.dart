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
        title: Text('List of Fairs'),
      ),
      body: FutureBuilder<List<Fairs>>(
        future: futureFairs,
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return ListView.builder(
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                Fairs fair = snapshot.data![index];
                return ExpansionTile(
                  title: Text(fair.fairName),
                  subtitle: Text(
                    'Date: ${fair.date}\n'
                    'Start Hour: ${fair.startHour}\n'
                    'Duration: ${fair.duration}\n',
                  ),
                  children: fair.stalls.map((stall) {
                    return ListTile(
                      title: Text(stall.stallName),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(stall.category),
                          ListView.builder(
                            shrinkWrap: true,
                            itemCount: stall.products.length,
                            itemBuilder: (context, index) {
                              return Text(
                                  '- ${stall.products[index].productName} | ${stall.products[index].price} €');
                            },
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                );
              },
            );
          } else if (snapshot.hasError) {
            return Text('${snapshot.error}');
          }

          // By default, show a loading spinner.
          return CircularProgressIndicator();
        },
      ),
    );
  }
}
