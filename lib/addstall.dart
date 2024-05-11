
import 'package:flutter/material.dart';
import 'package:flutter_application_1/fairs.dart';
import 'package:flutter_application_1/main.dart';

class Product {
  final String productName;
  double price;

  Product({required this.productName, required this.price});

  factory Product.fromMap(Map<String, dynamic> json) => Product(
        productName: json["productName"],
        price : json["price"],
      );

  Map<String, dynamic> toMap() => {
        "productName": productName,
        "price": price,
      };
}
class AddStallPage extends StatefulWidget {
  final Fairs fair;

  AddStallPage({required this.fair});

  @override
  _AddStallPageState createState() => _AddStallPageState();
}

class _AddStallPageState extends State<AddStallPage> {
  final _stallNameController = TextEditingController();
  final _categoryController = TextEditingController();
  final _productController = TextEditingController();
  final _priceController = TextEditingController();
  final List<Product> _products = [];

  Future<bool> fairExists(String fairName) async {
    final FairsDatabaseHelper db = FairsDatabaseHelper();
    List<Fairs> fairs = await db.getFairs();
    return fairs.any((fair) => fair.fairName == fairName);
  }

  void addProduct(String productName, double price) {
    setState(() {
      _products.add(Product(productName: productName, price:price));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Add Booth'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: <Widget>[
            TextField(
              controller: _stallNameController,
              decoration: InputDecoration(labelText: 'Booth Name'),
            ),
            TextField(
              controller: _categoryController,
              decoration: InputDecoration(labelText: 'Category'),
            ),
            TextField(
              controller: _productController,
              decoration: InputDecoration(labelText: 'Product Name'),
            ),
            TextField(
              controller: _priceController,
              decoration: InputDecoration(labelText: 'Product Price'),
            ),
            ElevatedButton(
              onPressed: () {
                if (_priceController.text.isEmpty){
                  showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          title: Text('Error'),
                          content: Text('Please insert the product price and the name!'),
                          actions: <Widget>[
                            TextButton(
                              onPressed: () {
                                Navigator.of(context).pop();
                              },
                              child: Text('OK'),
                            ),
                          ],
                        );
                      }
                  );
                }
                else {
                  double price = 0.0;
                  try {
                    price = double.parse(_priceController.text);
                  }
                  catch (e) {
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
                        }
                    );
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
            Expanded(
              child: ListView.builder(
                itemCount: _products.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(_products[index].productName),
                    subtitle: Text(_products[index].price.toString()),
                  );
                },
              ),
            ),
            ElevatedButton(
    onPressed: () async {
      try {
        // Check if stall with the same name already exists
        if (widget.fair.stalls.any((stall) => stall.stallName == _stallNameController.text)) {
          throw 'Stall with the same name already exists';
        }

        // Create a new stall and add it to the fair
        Stall newStall = Stall(
          stallName: _stallNameController.text,
          fairName: widget.fair.fairName,
          category: _categoryController.text,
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
            builder: (context) => const HomePage(),
          ),
        );
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('An error occurred: $e')),
        );
      }
    },
    child: Text('Save Booth'),
  ),
          ],
        ),
      ),
    );
  }
}
