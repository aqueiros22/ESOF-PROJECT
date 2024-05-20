import 'package:flutter/material.dart';
import 'package:flutter_application_1/addstall.dart';
import 'package:flutter_application_1/fairs.dart';
import 'package:flutter_application_1/main.dart';
import 'package:flutter_application_1/profile.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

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
    List<String> favoriteFairIds =
        prefs.getStringList('favoriteFairs_$userId') ?? [];
    List<Fairs> fairs = await futureFairs;
    favoriteFairs =
        fairs.where((fair) => favoriteFairIds.contains(fair.fairName)).toList();
  }

  void saveFavorites(String? userId) async {
    if (userId == null) return;
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> favoriteFairIds =
        favoriteFairs.map((fair) => fair.fairName).toList();
    await prefs.setStringList('favoriteFairs_$userId', favoriteFairIds);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: 50),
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
                              children: [
                                Expanded(
                                  flex:2,
                                  child: Text(
                                    ' ${fair.location}', 
                                    style: TextStyle(fontSize: 16),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                Expanded(
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      Text(
                                        ' ${fair.date}', 
                                        style: TextStyle(fontSize: 16),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          trailing: IconButton(
                            icon: Icon(
                              isFavorite
                                  ? Icons.favorite
                                  : Icons.favorite_border,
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
                                builder: (context) => FairDetailsPage(
                                    fair: fair, username: widget.username),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  );
                } else if (snapshot.hasError) {
                  return Text('${snapshot.error}',
                      style: TextStyle(fontSize: 18));
                }

                // By default, show a loading spinner.
                return const SpinKitFadingCircle(
                  color: Colors.black,
                  size: 50.0,
                );
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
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
                        builder: (context) =>
                            HomePage(username: widget.username)),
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
              builder: (context) => FavoriteFairsPage(
                  favoriteFairs: favoriteFairs,
                  username: usernameNotifier.value),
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
        backgroundColor: Colors.black,
        title: Text(
          fair.fairName,
          style: const TextStyle(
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
                                style: TextStyle(
                                    fontSize: 18, color: Colors.grey)),
                            ListView.builder(
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              itemCount: stall.products.length,
                              itemBuilder: (context, index) {
                                return Padding(
                                  padding:
                                      EdgeInsets.symmetric(horizontal: 16.0),
                                  child: Text.rich(
                                    TextSpan(
                                      children: <TextSpan>[
                                        TextSpan(
                                          text:
                                              '- ${stall.products[index].productName} | ',
                                          style: TextStyle(fontSize: 16),
                                        ),
                                        if (stall.products[index].isOnSale)
                                          TextSpan(
                                            text:
                                                '${stall.products[index].oldPrice} €',
                                            style: TextStyle(
                                                fontSize: 16,
                                                decoration:
                                                    TextDecoration.lineThrough),
                                          ),
                                        if (stall.products[index].isOnSale)
                                          const TextSpan(
                                            text: ' -> ',
                                            style: TextStyle(fontSize: 16),
                                          ),
                                        TextSpan(
                                          text:
                                              '${stall.products[index].price} €',
                                          style: TextStyle(fontSize: 16),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                      username == stall.user
                          ? Positioned(
                              top: 8.0,
                              right: 8.0,
                              child: TextButton(
                                onPressed: () {
                                  _showPromotionDialog(context, stall);
                                },
                                style: ButtonStyle(
                                  backgroundColor:
                                      MaterialStateProperty.all<Color>(
                                          Colors.black),
                                ),
                                child: const Text(
                                  "Promotion",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            )
                          : Container(),
                    ],
                  ),
                );
              }).toList(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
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
                        builder: (context) => HomePage(username: username)),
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
                              username: username,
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
                              username: username,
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
            MaterialPageRoute(
                builder: (context) =>
                    AddStallPage(fair: fair, username: username)),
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
    List<double> oldPrices =
        List.generate(products.length, (index) => products[index].price);
    List<double> newPrices =
        List.generate(products.length, (index) => products[index].price);

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setState) {
            List<TextEditingController> controllers = List.generate(
              products.length,
              (index) =>
                  TextEditingController(text: products[index].price.toString()),
            );
            final _formKey = GlobalKey<FormState>();
            return AlertDialog(
              title: Text("Update Prices"),
              content: Container(
                height: 200,
                width: double.maxFinite,
                child: Form(
                  key: _formKey,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  child: ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: products.length,
                    itemBuilder: (context, index) {
                      return ListTile(
                        title: Text(
                            '${products[index].productName} | ${products[index].price} €',
                            style: TextStyle(fontSize: 16)),
                        subtitle: TextFormField(
                          controller: controllers[index],
                          keyboardType: TextInputType.number,
                          validator: (value) {
                            if (value!.isEmpty) {
                              return 'Please enter a price';
                            }
                            final n = num.tryParse(value);
                            if (n == null) {
                              return '"$value" is not a valid number';
                            }
                            return null;
                          },
                          onChanged: (value) {
                            final n = num.tryParse(value);
                            if (n != null) {
                              products[index].oldPrice = products[index].price;
                              products[index].price = n.toDouble();
                              products[index].isOnSale =
                                  products[index].oldPrice >
                                      products[index].price;
                            }
                          },
                        ),
                      );
                    },
                  ),
                ),
              ),
              actions: <Widget>[
                TextButton(
                  child: Text("Save"),
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      setState(() {
                        for (int i = 0; i < products.length; i++) {
                          products[i].price = products[i].price;
                          products[i].oldPrice = newPrices[i];
                          products[i].isOnSale =
                              double.parse(newPrices[i].toString()) >
                                  double.parse(products[i].price.toString());
                        }
                      });
                      FairsDatabaseHelper().updateStall(stall);
                      Navigator.of(context).pop();
                    }
                  },
                ),
                TextButton(
                  child: const Text("Cancel"),
                  onPressed: () {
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

  const FavoriteFairsPage(
      {Key? key, required this.favoriteFairs, required this.username})
      : super(key: key);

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
        backgroundColor: Colors.black,
        title: const Text(
          'Favourite Fairs',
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
      body: ListView.builder(
        itemCount: widget.favoriteFairs.length,
        itemBuilder: (context, index) {
          Fairs fair = widget.favoriteFairs[index];
          
          return Card(
                margin: EdgeInsets.all(8),
                child: ListTile(
                  title: Text(
                    fair.fairName, 
                    style: TextStyle(fontSize: 20),
                    overflow: TextOverflow.ellipsis,
                  ),
                  subtitle: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        flex: 2,
                        child: Text(
                          ' ${fair.location}', 
                          style: TextStyle(fontSize: 16),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Flexible(
                        child: Text(
                          ' ${fair.date}', 
                          style: TextStyle(fontSize: 16),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => FairDetailsPage(
                          fair: fair,
                          username: user,
                        ),
                      ),
                    );
                  },
                ),
              );
        },
      ),
      bottomNavigationBar: Container(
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
                        builder: (context) => HomePage(username: user)),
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
                              username: user,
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
                              username: user,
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
