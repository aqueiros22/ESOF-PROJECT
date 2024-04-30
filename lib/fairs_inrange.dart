import 'package:flutter/material.dart';
import 'package:flutter_application_1/fairs.dart';
import 'package:flutter_application_1/geoloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';


class FairsInRangeListPage extends StatefulWidget {
  final double range;

  FairsInRangeListPage({required this.range});

  @override
  _FairsInRangeListPageState createState() => _FairsInRangeListPageState();
}

class _FairsInRangeListPageState extends State<FairsInRangeListPage> {
  late Future<List<Fairs>> futureFairs;

  @override
  void initState() {
    super.initState();
    futureFairs = FairsDatabaseHelper().getInRangeFairs(widget.range);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('List of Fairs in Range'),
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
                                  '- ${stall.products[index].productName}');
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