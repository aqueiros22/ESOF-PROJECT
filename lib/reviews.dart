import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';


class ReviewsPage extends StatefulWidget {
  final String username;

  const ReviewsPage({Key? key, required this.username}) : super(key: key);

  @override
  _ReviewsPageState createState() => _ReviewsPageState();
}

class _ReviewsPageState extends State<ReviewsPage> {
  List<String> reviews = []; // Substitua isso pela sua lista de reviews

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Reviews'),
      ),
      body: ListView.builder(
        itemCount: reviews.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(reviews[index]),
            // Adicione mais detalhes sobre a review aqui
          );
        },
      ),
    );
  }
}


