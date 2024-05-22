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
                border: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Colors.black,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _categoryController,
              decoration: const InputDecoration(
                labelText: 'Category',
                border: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Colors.black,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _productController,
              decoration: const InputDecoration(
                labelText: 'Product Name',
                border: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Colors.black,
                ),
                ),
              ),
            ),
            SizedBox(height: 10),
            TextField(
              controller: _priceController,
              decoration: const InputDecoration(
                labelText: 'Product Price',
                border: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Colors.black,
                  ),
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
                              child: const Text("OK", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),),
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
                                child: const Text("OK", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),),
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
                child: const Text(
                  "Add Product",
                  style: TextStyle(color: Colors.white),
                ),
              ),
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
            Container(
            height: 55,
            width: MediaQuery.of(context).size.width * .9,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: Colors.black, // Updated color
            ),
            child: TextButton(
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
                              child: const Text("OK", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),),
                            ),
                          ],
                        );
                      });
                } else {
                  if (widget.fair.stalls.any((stall) =>
                      stall.stallName == _stallNameController.text)) {
                    throw 'Stall with the same name already exists';
                  }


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

                  await FairsDatabaseHelper().updateFair(widget.fair, newStall);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => HomePage(username: widget.username),
                    ),
                  );
                }
              },
              child: const Text(
                "Save Booth",
                style: TextStyle(color: Colors.white),
              ),
            ),
          )
          ],
        ),
      ),
       bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.black,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
        currentIndex: 1,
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
}
