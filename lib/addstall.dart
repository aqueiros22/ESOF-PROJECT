import 'package:flutter/material.dart';
import 'package:flutter_application_1/fairs.dart';
import 'package:flutter_application_1/main.dart';
import 'package:flutter_application_1/profile.dart';

class Product {
  final String productName;
  double price;
  double oldPrice;
  bool isOnSale;

  Product({
    required this.productName, 
    required this.price, 
    this.oldPrice = 0.0, 
    this.isOnSale = false
  });

  factory Product.fromMap(Map<String, dynamic> json) => Product(
    productName: json["productName"],
    price: json["price"],
    oldPrice: json["oldPrice"] ?? 0.0,
    isOnSale: json["isOnSale"] ?? false,
  );

  Map<String, dynamic> toMap() => {
    "productName": productName,
    "price": price,
    "oldPrice": oldPrice,
    "isOnSale": isOnSale,
  };
}

class AddStallPage extends StatefulWidget {
  final Fairs fair;
  final String username;

  AddStallPage({required this.fair, required this.username});

  @override
  _AddStallPageState createState() => _AddStallPageState();
}

class _AddStallPageState extends State<AddStallPage> {
  final _stallNameController = TextEditingController();
  final _categoryController = TextEditingController();
  final _productController = TextEditingController();
  final _priceController = TextEditingController();

  final List<Product> _products = [];
  late String username;

  Future<bool> fairExists(String fairName) async {
    final FairsDatabaseHelper db = FairsDatabaseHelper();
    List<Fairs> fairs = await db.getFairs();
    return fairs.any((fair) => fair.fairName == fairName);
  }

  void addProduct(String productName, double price) {
    setState(() {
      _products.add(Product(productName: productName, price: price));
    });
  }

  @override
  Widget build(BuildContext context) {
    final _userController = TextEditingController(text: widget.username);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black, // Change the color of the AppBar
        title: const Text(
          'Add Booth',
          style: TextStyle(
            fontSize: 24,
            color: Colors.white, // Change the color of the text
            fontWeight: FontWeight.bold, // Make the text bold
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        elevation: 0, // Remove the shadow under the AppBar
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView(
          children: <Widget>[
            TextField(
              controller: _stallNameController,
              decoration: const InputDecoration(
                labelText: 'Booth Name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _categoryController,
              decoration: const InputDecoration(
                labelText: 'Category',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _productController,
              decoration: const InputDecoration(
                labelText: 'Product Name',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),
            TextField(
              controller: _priceController,
              decoration: const InputDecoration(
                labelText: 'Product Price',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                foregroundColor: Colors.white,
                backgroundColor: Colors.black, // foreground
                padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 20),
              ),
              onPressed: () async {
                if (_priceController.text.isEmpty ||
                    _productController.text.isEmpty ||
                    _categoryController.text.isEmpty ||
                    _stallNameController.text.isEmpty) {
                  showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          title: Text('Error'),
                          content: Text('Please fill all the fields!'),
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
                } else {
                  double price = 0.0;
                  try {
                    price = double.parse(_priceController.text);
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
                    _productController.clear();
                    _priceController.clear();
                    return;
                  }
                  addProduct(_productController.text, price);
                  _productController.clear();
                  _priceController.clear();
                }
              },
              child: Text('Add Product'),
            ),
            SizedBox(height: 5),
            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: _products.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(_products[index].productName),
                  subtitle: Text(_products[index].price.toString()),
                );
              },
            ),
            SizedBox(height: 5),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                foregroundColor: Colors.white,
                backgroundColor: Colors.black, // foreground
                padding: EdgeInsets.symmetric(horizontal: 50, vertical: 20),
              ),
              onPressed: () async {
                if (_products.isEmpty) {
                  showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          title: Text('Error'),
                          content: Text('Please add at least one product'),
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
                } else {
                  // Check if stall with the same name already exists
                  if (widget.fair.stalls.any((stall) =>
                      stall.stallName == _stallNameController.text)) {
                    throw 'Stall with the same name already exists';
                  }

                  // Create a new stall and add it to the fair
                  Stall newStall = Stall(
                    stallName: _stallNameController.text,
                    fairName: widget.fair.fairName,
                    category: _categoryController.text,
                    user: _userController.text,
                    products: _products,
                  );
                  widget.fair.addStall(newStall);
                  _stallNameController.clear();
                  _categoryController.clear();
                  _productController.clear();

                  await FairsDatabaseHelper().updateFair(widget.fair);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => HomePage(username: widget.username),
                    ),
                  );
                }
              },
              child: Text('Save Booth'),
            ),
          ],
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
                        builder: (context) =>
                            HomePage(username: widget.username)),
                  );
                },
                icon: const Icon(Icons.home, color: Colors.white),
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
                icon: const Icon(Icons.map, color: Colors.white),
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
                icon: const Icon(Icons.person, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
