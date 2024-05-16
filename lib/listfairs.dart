import 'package:flutter/material.dart';
import 'package:flutter_application_1/addstall.dart';
import 'package:flutter_application_1/fairs.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FairsListPage extends StatefulWidget {
  final String username;

  const FairsListPage({Key? key, required this.username}) : super(key: key);

  @override
  _FairsListPageState createState() => _FairsListPageState();
}

class _FairsListPageState extends State<FairsListPage> {
  late Future<List<Fairs>> futureFairs;
  List<Fairs> favoriteFairs = [];
  late ValueNotifier<String?> usernameNotifier;

  @override
  void initState() {
    super.initState();
    futureFairs = FairsDatabaseHelper().getFairs();
    usernameNotifier = ValueNotifier<String?>(widget.username);
    loadFavorites(usernameNotifier.value); // use usernameNotifier.value
  }

  void loadFavorites(String? userId) async {
    if (userId == null) return;
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> favoriteFairIds = prefs.getStringList('favoriteFairs_$userId') ?? [];
    List<Fairs> fairs = await futureFairs;
    favoriteFairs = fairs.where((fair) => favoriteFairIds.contains(fair.fairName)).toList();
  }

  void saveFavorites(String? userId) async {
    if (userId == null) return;
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> favoriteFairIds = favoriteFairs.map((fair) => fair.fairName).toList();
    await prefs.setStringList('favoriteFairs_$userId', favoriteFairIds);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('List of Fairs', style: TextStyle(fontSize: 24)),
      ),
      body: Column(
        children: [
          _buildViewFavouriteFairsButton(context),
          Expanded(
            child: FutureBuilder<List<Fairs>>(
              future: futureFairs,
              builder: (context, snapshot) {
                if (snapshot.hasData) {
                  return ListView.builder(
                    itemCount: snapshot.data!.length,
                    itemBuilder: (context, index) {
                      Fairs fair = snapshot.data![index];
                      bool isFavorite = favoriteFairs.contains(fair);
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
                          trailing: IconButton(
                            icon: Icon(
                              isFavorite ? Icons.favorite : Icons.favorite_border,
                            ),
                            onPressed: () {
                              setState(() {
                                if (isFavorite) {
                                  favoriteFairs.remove(fair);
                                } else {
                                  favoriteFairs.add(fair);
                                }
                                saveFavorites(usernameNotifier.value);
                              });
                            },
                          ),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => FairDetailsPage(fair: fair, username: widget.username),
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
          ),
        ],
      ),
    );
  }

  Widget _buildViewFavouriteFairsButton(BuildContext context) {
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
            MaterialPageRoute(
              builder: (context) => FavoriteFairsPage(favoriteFairs: favoriteFairs, username: usernameNotifier.value),
            ),
          );
        },
        child: const Text(
          "View Favourite Fairs",
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}

class FairDetailsPage extends StatelessWidget {
  final Fairs fair;
  final String username;

  FairDetailsPage({required this.fair, required this.username});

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
                  child: Stack(
                    children: [
                      ListTile(
                        title: Text(stall.stallName,
                            style: TextStyle(
                                fontSize: 20, fontWeight: FontWeight.bold)),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(stall.category,
                                style: TextStyle(fontSize: 18, color: Colors.grey)),
                            ListView.builder(
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              itemCount: stall.products.length,
                              itemBuilder: (context, index) {
                                return Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 16.0),
                                  child: Text(
                                    '- ${stall.products[index].productName} | ${stall.products[index].price} €',
                                    style: TextStyle(fontSize: 16),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                      username == stall.user ? Positioned(
                        top: 8.0,
                        right: 8.0,
                        child: TextButton(
                          onPressed: () {
                            _showPromotionDialog(context, stall);
                          },
                          style: ButtonStyle(
                            backgroundColor: MaterialStateProperty.all<Color>(Colors.black),
                          ),
                          child: const Text(
                            "Promotion",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ): Container(),
                    ],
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
            MaterialPageRoute(builder: (context) => AddStallPage(fair: fair, username: username)),
          );
        },
        child: const Text(
          "Add Booth",
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }

  void _showPromotionDialog(BuildContext context, Stall stall) {
    List<Product> products = stall.products;
    List<double> newPrices = List.generate(products.length, (index) => products[index].price);

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setState) {
            return AlertDialog(
              title: Text("Update Prices"),
              content: Container(
                height: 200,
                width: double.maxFinite,
                child: ListView.builder(
                  itemCount: products.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      title: Text(products[index].productName),
                      subtitle: TextFormField(
                        initialValue: products[index].price.toString(),
                        keyboardType: TextInputType.number,
                        onChanged: (value) {
                          newPrices[index] = double.parse(value);
                        },
                      ),
                    );
                  },
                ),
              ),
              actions: <Widget>[
                TextButton(
                  child: Text("Save"),
                  onPressed: () {
                    setState(() {
                      for (int i = 0; i < products.length; i++) {
                        products[i].price = newPrices[i];
                      }
                    });
                    Navigator.of(context).pop();
                  },
                ),
              ],
            );
          },
        );
      },
    );
  }
}

class FavoriteFairsPage extends StatefulWidget {
  final List<Fairs> favoriteFairs;
  final String? username;

  const FavoriteFairsPage({Key? key, required this.favoriteFairs, required this.username}) : super(key: key);

  @override
  _FavoriteFairsPageState createState() => _FavoriteFairsPageState();
}

class _FavoriteFairsPageState extends State<FavoriteFairsPage> {
  late String user;

  @override
  void initState() {
    super.initState();
    user = widget.username!;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Favourite Fairs', style: TextStyle(fontSize: 24)),
      ),
      body: ListView.builder(
        itemCount: widget.favoriteFairs.length,
        itemBuilder: (context, index) {
          Fairs fair = widget.favoriteFairs[index];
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
                    builder: (context) => FairDetailsPage(fair: fair, username: user,),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
