import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_application_1/login/database.dart';
import 'package:flutter_application_1/login/login.dart';
import 'package:flutter_application_1/login/signup.dart';
import 'package:flutter_application_1/main.dart';

class ProfilePage extends StatelessWidget {
  final String? username;
  final Users? user;

  ProfilePage({Key? key, required this.username, this.user}) : super(key: key);

  final DatabaseHelper db = DatabaseHelper();

  @override
  Widget build(BuildContext context) {
    ValueNotifier<String?> usernameNotifier = ValueNotifier<String?>(username);

    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          SizedBox(height: 20), // Add some space at the top
          Center(
            child: Padding(
              padding: const EdgeInsets.only(top: 50.0), // Adjust top padding as needed
              child: ValueListenableBuilder<String?>(
                valueListenable: usernameNotifier,
                builder: (context, username, child) {
                  return const Text('');
                },
              ),
            ),
          ),
          Expanded(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  FutureBuilder<Users>(
                    future: db.fetchUser(username),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return CircularProgressIndicator();
                      } else if (snapshot.hasError) {
                        return Text('Erro: ${snapshot.error}');
                      } else {
                        Users? user = snapshot.data; // Make user nullable
                        return Column(
                          children: [
                            _buildInfoButton(context, user), // Pass the user object to _buildInfoButton
                            const SizedBox(height: 10),
                            _buildLogOutButton(context),
                                const SizedBox(height: 10),
                            _AboutUsButton(context),
                            const SizedBox(height: 10),
                            _BuildDetailsAboutTheAppButton(context),
                            const SizedBox(height: 10),
                            _buildDeleteButton(context, user),
                          ],
                        );
                      }
                    },
                  ),
                  const SizedBox(height: 20), // Add some space between the buttons
                  const Opacity(
                    opacity: 1,
                    child: Image(
                      image: AssetImage('lib/assets/LogoFeira.png'),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Container(
            color: Colors.black,
            height: 50,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                IconButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => HomePage(username: username.toString())),
                    );
                  },
                  icon: Icon(Icons.home, color: Colors.white),
                ),
                Opacity(
                  opacity: 1,
                  child: IconButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => MapScreen(
                                  username: username.toString(),
                                ),
                                ),
                      );
                    },
                    icon: Icon(Icons.map, color: Colors.white),
                  ),
                ),
                Opacity(
                  opacity: 0.5,
                  child: IconButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => ProfilePage(username: username, user: user)),
                      );
                    },
                    icon: Icon(Icons.person, color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  Widget _buildInfoButton(BuildContext context, Users? user) {
  final nameController = TextEditingController(text: user?.name);
  final usernameController = TextEditingController(text: user?.usrName);
  final emailController = TextEditingController(text: user?.usrEmail);
  final passwordController = TextEditingController();
  return Container(
    height: 55,
    width: MediaQuery.of(context).size.width * .9,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(8),
      color: Colors.black,
    ),
    child: TextButton(
      onPressed: () {
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return Center(
              child: Container(
                width: MediaQuery.of(context).size.width * 0.8, // 80% of screen width
                child: AlertDialog(
                  title: Text('Account Information'),
                  content: Column(
                    mainAxisSize: MainAxisSize.min, // To make column height as big as the content
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text('Name: ${user?.name ?? "Unknown"}'),
                      Text('Username: ${user?.usrName ?? "Unknown"}'),
                      Text('Email: ${user?.usrEmail ?? "Unknown"}'),
                    ],
                  ),
                  actions: <Widget>[
                    TextButton(
                      child: Text('Close'),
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
        "Account Information",
        style: TextStyle(color: Colors.white),
      ),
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
                  child: Text('Cancel'),
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                ),
                TextButton(
                  child: Text('Delete'),
                  onPressed: () async {
                    try {
                      await db.deleteUser(username);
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
}

Widget _BuildDetailsAboutTheAppButton(BuildContext context) {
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
                width: MediaQuery.of(context).size.width * 0.8, // 80% of screen width
                child: AlertDialog(
                  title: Text('Details About The App'),
                  content: Column(
                    mainAxisSize: MainAxisSize.min, // To make column height as big as the content
                    crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                      Text('FeiraFinder is your ultimate companion for exploring and participating in local fairs. With a variety of features, the app makes the experience of discovering, attending, and evaluating fairs more convenient and engaging than ever.'),
                      SizedBox(height: 10),
                      Text("With FeiraFinder, you can access fairs with confidence and convenience. Whether it's to explore new products, promote your business, or simply enjoy the unique atmosphere of local fairs, this app has everything you need."),
                    ],
                  ),
                  actions: [
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      child: Text('Close'),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
      child: const Text(
        "Details About The App",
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
                width: MediaQuery.of(context).size.width * 0.8, // 80% of screen width
                child: AlertDialog(
                  title: Text('About Us'),
                  content: Column(
                    mainAxisSize: MainAxisSize.min, // To make column height as big as the content
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text('This App was develop by the students of FEUP, aiming to help local fairs to be more accessible to the population.'),
                      Text('The main goal is to help the local economy and the local producers to sell their products.'),
                      Text('Any questions or suggestions, please contact us at: FeiraFinderAPP@gmail.com'),
                      Text('We hope you enjoy our app!'),
                    ],
                  ),
                  actions: <Widget>[
                    TextButton(
                      child: Text('Close'),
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