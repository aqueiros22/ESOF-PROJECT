import 'package:flutter/material.dart';
import 'package:flutter_application_1/addstall.dart';
import 'package:flutter_application_1/fairs.dart';
import 'package:flutter_application_1/main.dart';
import 'package:flutter_application_1/profile.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class FairsListPage extends StatefulWidget {
  final String username;

  const FairsListPage({super.key, required this.username});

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
      key: Key('fairs_list_page_scaffold'), // Adicione esta linha com uma chave única
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text(
          'Fairs',
          style: TextStyle(
            fontSize: 24,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          icon:
              const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        elevation: 0,
      ),
      body: Column(
        children: [
          SizedBox(height: 10),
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
                      SizedBox(height: 50);
                      return GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => FairDetailsPage(
                                    fair: fair, username: widget.username),
                              ),
                            );
                          },
                          child: Card(
                            elevation: 4,
                            margin: EdgeInsets.all(8),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15.0),
                            ),
                            child: Column(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.vertical(
                                      top: Radius.circular(0)),
                                  child: Container(
                                    width: double.infinity,
                                    height: 200,
                                    child: Image.network(
                                      fair.imgurl,
                                      fit: BoxFit.cover,
                                      errorBuilder:
                                          (context, exception, stackTrace) {
                                        print(
                                            'Image network error: $exception');
                                        return Icon(Icons.error,
                                            color: Colors.red);
                                      },
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.only(
                                      left: 10, right: 10, top: 0, bottom: 1),
                                  child: ListTile(
                                    contentPadding: EdgeInsets.only(
                                        left: 5, right: 10, top: 0, bottom: 10),
                                    title: Text(
                                      ' ${fair.fairName}',
                                      style: TextStyle(fontSize: 16),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    subtitle: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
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
                                  ),
                                ),
                              ],
                            ),
                          ));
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

  Widget _buildViewFavouriteFairsButton(BuildContext context) {
    return Column(
      children: [
        Container(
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
        ),
        SizedBox(height: 10),
      ],
    );
  }
}

// ignore: must_be_immutable
class FairDetailsPage extends StatelessWidget {
  final Fairs fair;
  final String username;
  FairsDatabaseHelper fairsDatabaseHelper = FairsDatabaseHelper();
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
          padding: const EdgeInsets.all(16.0),
          child: ListView(
            children: [
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                elevation: 4,
                margin: const EdgeInsets.symmetric(vertical: 10),
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: Container(
                          width: double.infinity,
                          height: 200,
                          child: Image.network(
                            fair.imgurl,
                            fit: BoxFit.cover,
                            errorBuilder: (context, exception, stackTrace) {
                              print('Image network error: $exception');
                              return const Icon(Icons.error, color: Colors.red);
                            },
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        fair.location,
                        style: const TextStyle(fontSize: 18),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        fair.date,
                        style: const TextStyle(fontSize: 18),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        'Duration: ${fair.duration}',
                        style: const TextStyle(fontSize: 18),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        fair.startHour,
                        style: const TextStyle(fontSize: 18),
                      ),
                    ],
                  ),
                ),
              ),
              const Divider(),
              _buildAddBoothButton(context),
              const Divider(),
              ...fair.stalls.map((stall) {
                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  elevation: 4,
                  margin:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              stall.stallName,
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                            username == stall.user
                                ? Align(
                                    alignment: Alignment.centerRight,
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
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              stall.category,
                              style: const TextStyle(
                                fontSize: 18,
                                color: Colors.grey,
                              ),
                            ),
                            const SizedBox(height: 8),
                            FutureBuilder<double>(
                              future: fairsDatabaseHelper
                                  .getAverageReview(stall.stallName),
                              builder: (BuildContext context,
                                  AsyncSnapshot<double> snapshot) {
                                if (snapshot.connectionState ==
                                    ConnectionState.waiting) {
                                  return const Center(
                                    child: SpinKitFadingCircle(
                                      color: Colors.black,
                                      size: 50.0,
                                    ),
                                  );
                                } else if (snapshot.hasError) {
                                  return Text('Error: ${snapshot.error}');
                                } else {
                                  return snapshot.data != 0.0
                                      ? Row(
                                          children: <Widget>[
                                            Text(
                                              snapshot.data!.toStringAsFixed(1),
                                              style: const TextStyle(
                                                fontSize: 16,
                                                color: Colors.amber,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            const SizedBox(width: 4),
                                            const Padding(
                                              padding:
                                                  EdgeInsets.only(right: 15),
                                              child: Icon(
                                                Icons.star,
                                                color: Colors.amber,
                                                size: 18,
                                              ),
                                            ),
                                          ],
                                        )
                                      : Container();
                                }
                              },
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: stall.products.length,
                          itemBuilder: (context, index) {
                            final product = stall.products[index];
                            return Padding(
                              padding:
                                  const EdgeInsets.symmetric(vertical: 4.0),
                              child: Text.rich(
                                TextSpan(
                                  children: <TextSpan>[
                                    TextSpan(
                                      text: '${product.productName} | ',
                                      style: const TextStyle(fontSize: 16),
                                    ),
                                    if (product.isOnSale)
                                      TextSpan(
                                        text:
                                            '${product.oldPrice.toStringAsFixed(2)} €',
                                        style: const TextStyle(
                                          fontSize: 16,
                                          decoration:
                                              TextDecoration.lineThrough,
                                          color: Colors.redAccent,
                                        ),
                                      ),
                                    if (product.isOnSale)
                                      const TextSpan(
                                        text: ' -> ',
                                        style: TextStyle(fontSize: 16),
                                      ),
                                    TextSpan(
                                      text:
                                          '${product.price.toStringAsFixed(2)} €',
                                      style: const TextStyle(
                                        fontSize: 16,
                                        color: Colors.green,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                        const SizedBox(height: 12),
                        Row(
                        children: [
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () {
                                if (username.toString() == stall.user) {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => EditStallPage(
                                        stall: stall,
                                        username: username,
                                      ),
                                    ),
                                  );
                                } else {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => CreateReviewPage(
                                        stallId: stall.stallName,
                                        username: username,
                                      ),
                                    ),
                                  );
                                }
                              },
                              icon: const Icon(Icons.create),
                              label: Text(username.toString() == stall.user ? 'Edit Booth' : 'Create Review'),
                              style: ElevatedButton.styleFrom(
                                foregroundColor: Colors.black,
                                textStyle: const TextStyle(fontSize: 16),
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => ViewReviewsPage(
                                      stallId: stall.stallName,
                                      username: username,
                                    ),
                                  ),
                                );
                              },
                              icon: const Icon(Icons.reviews),
                              label: const Text('View Reviews'),
                              style: ElevatedButton.styleFrom(
                                foregroundColor: Colors.black,
                                textStyle: const TextStyle(fontSize: 16),
                              ),
                            ),
                          ),
                        ],
                      ),
                      ],
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.black,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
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
                  builder: (context) => HomePage(username: username),
                ),
              );
              break;
            case 1:
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => MapScreen(username: username),
                ),
              );
              break;
            case 2:
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProfilePage(username: username),
                ),
              );
              break;
          }
        },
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
                    physics: ScrollPhysics(),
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
            child: InkWell(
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
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    height: 200,
                    child: Image.network(
                      fair.imgurl,
                      fit: BoxFit.cover,
                      errorBuilder: (context, exception, stackTrace) {
                        return const Icon(Icons.error, color: Colors.red);
                      },
                    ),
                  ),
                  ListTile(
                    title: Text(
                      fair.fairName,
                      style: const TextStyle(fontSize: 20),
                      overflow: TextOverflow.ellipsis,
                    ),
                    subtitle: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          flex: 2,
                          child: Text(
                            ' ${fair.location}',
                            style: const TextStyle(fontSize: 16),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Flexible(
                          child: Text(
                            ' ${fair.date}',
                            style: const TextStyle(fontSize: 16),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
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
                  builder: (context) => HomePage(username: user),
                ),
              );
              break;
            case 1:
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => MapScreen(username: user),
                ),
              );
              break;
            case 2:
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProfilePage(username: user),
                ),
              );
              break;
          }
        },
      ),
    );
  }
}

class CreateReviewPage extends StatefulWidget {
  final String stallId;
  final String username;

  CreateReviewPage({Key? key, required this.stallId, required this.username})
      : super(key: key);

  @override
  _CreateReviewPageState createState() => _CreateReviewPageState();
}

class _CreateReviewPageState extends State<CreateReviewPage> {
  final _formKey = GlobalKey<FormState>();
  final _messageController = TextEditingController();
  int _rating = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text(
          'Create Review',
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
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Text(
                    'Create Review for ${widget.stallId}',
                    style: const TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 20),
                  TextFormField(
                    controller: _messageController,
                    cursorColor: Colors.black,
                    style: TextStyle(color: Colors.black),
                    decoration: const InputDecoration(
                      labelText: 'Message',
                      hintStyle: TextStyle(color: Colors.black),
                      border: OutlineInputBorder(),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.black),
                      ),
                    ),
                    maxLines: null,
                    keyboardType: TextInputType.multiline,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter a message';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 20),
                  RatingBar.builder(
                    minRating: 1,
                    direction: Axis.horizontal,
                    allowHalfRating: false,
                    itemCount: 5,
                    itemPadding: EdgeInsets.symmetric(horizontal: 4.0),
                    itemBuilder: (context, _) => const Icon(
                      Icons.star,
                      color: Colors.amber,
                    ),
                    onRatingUpdate: (rating) {
                      setState(() {
                        _rating = rating.toInt();
                      });
                    },
                  ),
                  const SizedBox(height: 20),
                  Container(
                    height: 55,
                    width: MediaQuery.of(context).size.width * .9,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: Colors.black,
                    ),
                    child: TextButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          if (_rating == 0) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  content: Text('Please select a rating')),
                            );
                          } else {
                            var review = Review(
                              stallName: widget.stallId,
                              value: _rating,
                              message: _messageController.text,
                            );
                            FairsDatabaseHelper().addReview(review);
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => HomePage(
                                  username: widget.username,
                                ),
                              ),
                            );
                          }
                        }
                      },
                      child: const Text(
                        'Submit',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  )
                ],
              ),
            ),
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

class ViewReviewsPage extends StatefulWidget {
  final String stallId;
  final String username;

  ViewReviewsPage({Key? key, required this.stallId, required this.username})
      : super(key: key);

  @override
  _ViewReviewsPageState createState() => _ViewReviewsPageState();
}

class _ViewReviewsPageState extends State<ViewReviewsPage> {
  late Future<List<Review>> futureReviews;
  FairsDatabaseHelper fairsDatabaseHelper = FairsDatabaseHelper();
  @override
  void initState() {
    super.initState();
    futureReviews = fairsDatabaseHelper.getReviews(widget.stallId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text(
          'Reviews',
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
      body: FutureBuilder<List<Review>>(
        future: futureReviews,
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return ListView.builder(
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: EdgeInsets.all(8.0),
                  child: ListTile(
                    title: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Text('${snapshot.data![index].value}'),
                            const Icon(Icons.star, color: Colors.amber),
                          ],
                        ),
                        Text(snapshot.data![index].stallName),
                      ],
                    ),
                    subtitle: Text(
                      snapshot.data![index].message,
                      style: TextStyle(
                        fontSize: 16.0,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ),
                );
              },
            );
          } else if (snapshot.hasError) {
            return Text('${snapshot.error}');
          }
          return const SpinKitFadingCircle(
            color: Colors.black,
            size: 50.0,
          );
        },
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
