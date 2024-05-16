import 'package:flutter/material.dart';
import 'package:flutter_application_1/fairs.dart';
import 'package:flutter_application_1/main.dart';



class reviews {
  final String review;
  final String username;

  reviews({required this.review, required this.username});

  factory reviews.fromMap(Map<String, dynamic> json) => reviews(
        review: json["review"],
        username: json["username"],
      );

  Map<String, dynamic> toMap() => {
        "review": review,
        "username": username,
      };
}



class AddReviewPage extends StatefulWidget {
  final Fairs fair;
  final String username;

  AddReviewPage({required this.fair, required this.username});

  @override
  _AddReviewPageState createState() => _AddReviewPageState();
}


class _AddReviewPageState extends State<AddReviewPage> {
  final _reviewController = TextEditingController();
  final _usernameController = TextEditingController();

  final List<reviews> _reviews = [];
  late String username;

 Future<bool> fairExists(String fairName) async {
    final FairsDatabaseHelper db = FairsDatabaseHelper();
    List<Fairs> fairs = await db.getFairs();
    return fairs.any((fair) => fair.fairName == fairName);
  }

  void addReview(String review, String username) {
    setState(() {
      _reviews.add(reviews(review: review, username: username));
    });
  }

  @override
  Widget build(BuildContext context) {
    final _userController = TextEditingController(text: widget.username);
    return Scaffold(
      appBar: AppBar(
        title: Text('Add Review'),
        actions: <Widget>[
          IconButton(
            icon: Icon(Icons.save),
            onPressed: () {
              addReview(_reviewController.text, _usernameController.text);
              Navigator.pop(context);
            },
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: <Widget>[
            TextField(
              controller: _reviewController,
              decoration: InputDecoration(labelText: 'Review'),
            ),
            TextField(
              controller: _usernameController,
              decoration: InputDecoration(labelText: 'Username'),
            ),
          ],
        ),
      ),
    );
  }
}

