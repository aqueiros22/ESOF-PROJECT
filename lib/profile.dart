import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_application_1/addstall.dart';
import 'package:flutter_application_1/fairs.dart';
import 'package:flutter_application_1/login/database.dart';
import 'package:flutter_application_1/login/login.dart';
import 'package:flutter_application_1/login/signup.dart';
import 'package:flutter_application_1/main.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class ProfilePage extends StatelessWidget {
  final String? username;
  final Users? user;

  ProfilePage({Key? key, required this.username, this.user}) : super(key: key);

  final DatabaseHelper db = DatabaseHelper();

  @override
  Widget build(BuildContext context) {
    ValueNotifier<String?> usernameNotifier = ValueNotifier<String?>(username);

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          'Profile',
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color.fromARGB(255, 0, 0, 0),
                Color.fromARGB(255, 0, 0, 0)
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      backgroundColor: Colors.grey[200],
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Card(
          elevation: 5,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                SizedBox(height: 20),
                Expanded(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        FutureBuilder<Users>(
                          future: db.fetchUser(username),
                          builder: (context, snapshot) {
                            if (snapshot.connectionState ==
                                ConnectionState.waiting) {
                              return const SpinKitFadingCircle(
                                color: Colors.black,
                                size: 50.0,
                              );
                            } else if (snapshot.hasError) {
                              return Text('Error: ${snapshot.error}');
                            } else {
                              Users? user = snapshot.data;
                              return SingleChildScrollView(
                              child:Column(
                                children: [
                                  _buildStallsButton(context),
                                  const SizedBox(height: 10),
                                  _buildReviewsButton(context),
                                  const SizedBox(height: 10),
                                  _buildLogOutButton(context),
                                  const SizedBox(height: 10),
                                  _AboutUsButton(context),
                                  const SizedBox(height: 10),
                                  _buildDeleteButton(context, user),
                                ],
                              )
                              );
                            }
                          },
                        ),
                        const SizedBox(height: 20),
                        const Opacity(
                          opacity: 1,
                          child: Image(
                            image: AssetImage('lib/assets/LogoFeira.png'),
                            width: 150,
                            height: 150,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.black,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
        currentIndex: 2,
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
                  builder: (context) => HomePage(username: username.toString()),
                ),
              );
              break;
            case 1:
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      MapScreen(username: username.toString()),
                ),
              );
              break;
            case 2:
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      ProfilePage(username: username.toString()),
                ),
              );
              break;
          }
        },
      ),
    );
  }

  Widget _buildDeleteButton(BuildContext context, Users? user) {
    return Container(
      height: 55,
      width: MediaQuery.of(context).size.width * .9,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Colors.red, // Updated color for delete button
      ),
      child: TextButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (BuildContext context) {
              return AlertDialog(
                title: Text('Delete Account'),
                content: Text('Are you sure you want to delete your account?'),
                actions: <Widget>[
                  TextButton(
                    child: const Text(
                      "Cancel",
                      style: TextStyle(
                          color: Colors.black, fontWeight: FontWeight.bold),
                    ),
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                  ),
                  TextButton(
                    child: const Text(
                      "Delete",
                      style: TextStyle(
                          color: Colors.red, fontWeight: FontWeight.bold),
                    ),
                    onPressed: () async {
                      try {
                        await db.deleteUser(username);
                        FairsDatabaseHelper()
                            .deleteUserStalls(username.toString());
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context) => SignUp()),
                        );
                      } catch (e) {
                        print('Erro ao excluir conta: $e');
                      }
                    },
                  ),
                ],
              );
            },
          );
        },
        child: const Text(
          "Delete Account",
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }

  Widget _buildLogOutButton(BuildContext context) {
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
            MaterialPageRoute(builder: (context) => LoginScreen()),
          );
        },
        child: const Text(
          "Log Out",
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }

  Widget _buildStallsButton(BuildContext context) {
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
                    UserStallsPage(username: username.toString())),
          );
        },
        child: const Text(
          "My Booths",
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }

  Widget _buildReviewsButton(BuildContext context) {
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
                    ViewReviewsPageUser(username: username.toString())),
          );
        },
        child: const Text(
          "My Booth Reviews",
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }

  Widget _AboutUsButton(BuildContext context) {
    return Container(
      height: 55,
      width: MediaQuery.of(context).size.width * .9,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Colors.black, // Updated color
      ),
      child: TextButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (BuildContext context) {
              return Center(
                child: Container(
                  width: MediaQuery.of(context).size.width *
                      0.8, // 80% of screen width
                  child: AlertDialog(
                    title: Text('About Us'),
                    content: const Column(
                      mainAxisSize: MainAxisSize
                          .min, // To make column height as big as the content
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                            'This App was develop by the students of FEUP, aiming to help local fairs to be more accessible to the population.'),
                        Text(
                            'The main goal is to help the local economy and the local producers to sell their products.'),
                        Text(
                            'Any questions or suggestions, please contact us at: FeiraFinderAPP@gmail.com'),
                        Text('We hope you enjoy our app!'),
                      ],
                    ),
                    actions: <Widget>[
                      TextButton(
                        child: const Text(
                          "Close",
                          style: TextStyle(
                              color: Colors.black, fontWeight: FontWeight.bold),
                        ),
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
        child: const Text(
          "About Us",
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}

class ViewReviewsPageUser extends StatefulWidget {
  final String username;

  ViewReviewsPageUser({Key? key, required this.username}) : super(key: key);

  @override
  _ViewReviewsUserPageState createState() => _ViewReviewsUserPageState();
}

class _ViewReviewsUserPageState extends State<ViewReviewsPageUser> {
  late Future<Map<String, List<Review>>> futureReviews;
  FairsDatabaseHelper fairsDatabaseHelper = FairsDatabaseHelper();
  Map<String, bool> _expandedStalls = {};
  @override
  void initState() {
    super.initState();
    futureReviews = fairsDatabaseHelper.getUserReviewsByStall(widget.username);
  }

  @override
  Widget build(BuildContext context) {
    FairsDatabaseHelper fairsDatabaseHelper = FairsDatabaseHelper();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: FutureBuilder<double>(
          future: fairsDatabaseHelper.getAverageUserReview(widget.username),
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              return Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    'User Rating: ${snapshot.data!.toStringAsFixed(1)}',
                    style: const TextStyle(
                      fontSize: 24,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Icon(Icons.star, color: Colors.amber, size: 24.0),
                ],
              );
            } else if (snapshot.hasError) {
              return Text('Error: ${snapshot.error}');
            }
            return const SpinKitFadingCircle(
              color: Colors.black,
              size: 50.0,
            );
          },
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
      body: FutureBuilder<Map<String, List<Review>>>(
        future: fairsDatabaseHelper.getUserReviewsByStall(widget.username),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return ListView.builder(
              padding: const EdgeInsets.all(8.0),
              itemCount: snapshot.data!.keys.length,
              itemBuilder: (context, index) {
                String stallName = snapshot.data!.keys.elementAt(index);
                List<Review> reviews = snapshot.data![stallName]!;
                _expandedStalls[stallName] ??= false;
                if (reviews.isEmpty) {
                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 8.0),
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16.0, vertical: 8.0),
                      title: Text(
                        stallName,
                        style: const TextStyle(
                          fontSize: 18.0,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      subtitle: const Text(
                        'No reviews yet',
                        style: TextStyle(
                          fontSize: 14.0,
                          fontStyle: FontStyle.italic,
                          color: Colors.black54,
                        ),
                      ),
                    ),
                  );
                } else {
                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 8.0),
                    child: Theme(
                      data: Theme.of(context)
                          .copyWith(dividerColor: Colors.transparent),
                      child: ExpansionTile(
                        maintainState: true,
                        tilePadding: const EdgeInsets.symmetric(
                            horizontal: 16.0, vertical: 8.0),
                        onExpansionChanged: (bool expanded) {
                          setState(() {
                            _expandedStalls[stallName] = expanded;
                          });
                        },
                        trailing: Icon(
                          _expandedStalls[stallName] ?? false
                              ? Icons.arrow_drop_up_outlined
                              : Icons.arrow_drop_down,
                          color: Colors.black,
                        ),
                        title: Text(
                          stallName,
                          style: const TextStyle(
                            fontSize: 18.0,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        children: reviews.map((review) {
                          return Column(
                            children: [
                              ListTile(
                                contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 16.0, vertical: 4.0),
                                title: Text(
                                  review.message,
                                  style: const TextStyle(
                                    fontSize: 16.0,
                                    fontStyle: FontStyle.italic,
                                    color: Colors.black87,
                                  ),
                                ),
                                subtitle: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Text(
                                      '${review.value}',
                                      style: const TextStyle(
                                        fontSize: 14.0,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black54,
                                      ),
                                    ),
                                    const SizedBox(width: 4.0),
                                    const Icon(Icons.star,
                                        color: Colors.amber, size: 14.0),
                                  ],
                                ),
                              ),
                              const Divider(
                                color: Colors.black26,
                                thickness: 1,
                                indent: 16,
                                endIndent: 16,
                              ),
                            ],
                          );
                        }).toList(),
                      ),
                    ),
                  );
                }
              },
            );
          } else if (snapshot.hasError) {
            return Center(
              child: Text(
                'Error: ${snapshot.error}',
                style: const TextStyle(
                  fontSize: 16.0,
                  color: Colors.red,
                ),
              ),
            );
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
        currentIndex: 2,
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

class UserStallsPage extends StatefulWidget {
  final String username;

  UserStallsPage({required this.username});

  @override
  _UserStallsPageState createState() => _UserStallsPageState();
}

class _UserStallsPageState extends State<UserStallsPage> {
  Future<List<Stall>>? _stallsFuture;
  FairsDatabaseHelper fairsDatabaseHelper = FairsDatabaseHelper();

  @override
  void initState() {
    super.initState();
    _stallsFuture = fairsDatabaseHelper.getUserStall(widget.username);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text(
          'My Booths',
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
      body: FutureBuilder<List<Stall>>(
        future: _stallsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: SpinKitFadingCircle(
                color: Colors.black,
                size: 50.0,
              ),
            );
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else {
            return ListView.builder(
                itemCount: snapshot.data!.length,
                itemBuilder: (context, index) {
                  final stall = snapshot.data![index];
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
                              widget.username == stall.user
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
                                                snapshot.data!
                                                    .toStringAsFixed(1),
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
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => EditStallPage(
                                          username: widget.username,
                                          stall: stall,
                                        ),
                                      ),
                                    );
                                  },
                                  icon: const Icon(Icons.create),
                                  label: const Text('Edit Booth'),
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
                                          username: widget.username,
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
                });
          }
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.black,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
        currentIndex: 2,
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
              backgroundColor: Colors.white,
              titleTextStyle: const TextStyle(
                color: Colors.black,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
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
                  child: const Text(
                    "Save",
                    style: TextStyle(
                        color: Colors.green, fontWeight: FontWeight.bold),
                  ),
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
                  child: const Text(
                    "Cancel",
                    style: TextStyle(
                        color: Colors.red, fontWeight: FontWeight.bold),
                  ),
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

class EditStallPage extends StatefulWidget {
  final Stall stall;
  final String username;

  EditStallPage({required this.stall, required this.username});

  @override
  _EditStallPageState createState() => _EditStallPageState();
}

class _EditStallPageState extends State<EditStallPage> {
  final _categoryController = TextEditingController();
  final _productController = TextEditingController();
  final _priceController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _categoryController.text = widget.stall.category;
  }

  void removeProduct(int index) {
    setState(() {
      widget.stall.products.removeAt(index);
    });
  }

  void addProduct(String productName, double price) {
    setState(() {
      widget.stall.products
          .add(Product(productName: productName, price: price));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text(
          'Edit Booth',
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
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: ListView(
          children: <Widget>[
            const SizedBox(height: 10),
            TextField(
              controller: _categoryController,
              decoration: const InputDecoration(
                labelText: 'Category',
                border: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.black),
                ),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _productController,
              decoration: const InputDecoration(
                labelText: 'Product Name',
                border: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.black),
                ),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _priceController,
              decoration: const InputDecoration(
                labelText: 'Product Price',
                border: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.black),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Container(
              height: 55,
              width: MediaQuery.of(context).size.width * .9,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: Colors.black, // Updated color
              ),
              child: TextButton(
                onPressed: () {
                  try {
                    double price = double.parse(_priceController.text);
                    addProduct(_productController.text, price);
                    _productController.clear();
                    _priceController.clear();
                  } catch (e) {
                    showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return AlertDialog(
                            title: Text('Error'),
                            content: Text('Invalid price format'),
                            actions: <Widget>[
                              TextButton(
                                onPressed: () {
                                  Navigator.of(context).pop();
                                },
                                child: Text('OK'),
                              ),
                            ],
                          );
                        });
                  }
                },
                child: const Text(
                  "Add Product",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
            ListView.builder(
              shrinkWrap: true,
              itemCount: widget.stall.products.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(widget.stall.products[index].productName),
                  trailing: IconButton(
                    icon: Icon(Icons.delete),
                    onPressed: () => removeProduct(index),
                  ),
                );
              },
            ),
            Container(
              height: 55,
              width: MediaQuery.of(context).size.width * .9,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: Colors.black, // Updated color
              ),
              child: TextButton(
                onPressed: () {
                  widget.stall.category = _categoryController.text;
                  FairsDatabaseHelper().updateStall(widget.stall);
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) =>
                              ProfilePage(username: widget.username)));
                },
                child: const Text(
                  "Save Changes",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.black,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
        currentIndex: 2,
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
                      style: const TextStyle(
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
        currentIndex: 2,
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
