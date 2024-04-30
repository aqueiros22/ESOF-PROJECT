import 'package:flutter/material.dart';
import 'package:flutter_application_1/fairs.dart';

class Product {
  final String productName;

  Product({required this.productName});

  factory Product.fromMap(Map<String, dynamic> json) => Product(
        productName: json["productName"],
      );

  Map<String, dynamic> toMap() => {
        "productName": productName,
      };
}

class AddStallPage extends StatefulWidget {
  @override
  _AddStallPageState createState() => _AddStallPageState();
}

class _AddStallPageState extends State<AddStallPage> {
  final _fairNameController = TextEditingController();
  final _stallNameController = TextEditingController();
  final _categoryController = TextEditingController();
  final _productController = TextEditingController();
  final List<Product> _products = [];

  Future<bool> fairExists(String fairName) async {
    final FairsDatabaseHelper db = FairsDatabaseHelper();
    List<Fairs> fairs = await db.getFairs();
    return fairs.any((fair) => fair.fairName == fairName);
  }

  void addProduct(String productName) {
    setState(() {
      _products.add(Product(productName: productName));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Add Stall'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: <Widget>[
            TextField(
              controller: _fairNameController,
              decoration: InputDecoration(labelText: 'Fair Name'),
            ),
            TextField(
              controller: _stallNameController,
              decoration: InputDecoration(labelText: 'Stall Name'),
            ),
            TextField(
              controller: _categoryController,
              decoration: InputDecoration(labelText: 'Category'),
            ),
            TextField(
              controller: _productController,
              decoration: InputDecoration(labelText: 'Product'),
            ),
            ElevatedButton(
              onPressed: () {
                addProduct(_productController.text);
                _productController.clear();
              },
              child: Text('Add Product'),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: _products.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(_products[index].productName),
                  );
                },
              ),
            ),
            ElevatedButton(
              onPressed: () async {
                if (await fairExists(_fairNameController.text)) {
                  try {
                    final FairsDatabaseHelper db = FairsDatabaseHelper();
                    List<Fairs> fairs = await db.getFairs();
                    Fairs fair = fairs.firstWhere(
                            (fair) => fair.fairName == _fairNameController.text);

                    // Check if stall with the same name already exists
                    if (fair.stalls.any((stall) => stall.stallName == _stallNameController.text)) {
                      throw 'Stall with the same name already exists';
                    }

                    // Create a new stall and add it to the fair
                    Stall newStall = Stall(
                      stallName: _stallNameController.text,
                      fairName: fair.fairName,
                      category: _categoryController.text,
                      products: _products,
                    );
                    fair.addStall(newStall);
                    _fairNameController.clear();
                    _stallNameController.clear();
                    _categoryController.clear();
                    _productController.clear();


                    // Update the fair in the database
                    await db.updateFair(fair);
                  } catch (e) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('An error occurred: $e')),
                    );
                  }
                } else {
                  showDialog(
                    context: context,
                    builder: (context) {
                      return AlertDialog(
                        title: Text('Error'),
                        content: Text('Fair does not exist'),
                        actions: <Widget>[
                          TextButton(
                            onPressed: () {
                              Navigator.of(context).pop();
                            },
                            child: Text('OK'),
                          ),
                        ],
                      );
                    },
                  );
                }
              },
              child: Text('Save Stall'),
            ),
          ],
        ),
      ),
    );
  }
}


