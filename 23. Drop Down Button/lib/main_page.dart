import 'dart:developer';

import 'package:belajar_flutter/product.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';

import 'package:flutter/material.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  List<Product> product = [
    Product(name: 'Fried Chicken'),
    Product(name: 'Fried Rice'),
    Product(name: 'Fried Noodle'),
    Product(name: 'Fried Tofu'),
    Product(name: 'Fried Tempe'),
  ];

  Product? selectedProduct;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.cyanAccent,
      appBar: AppBar(title: const Text('Drop Down Button')),
      body: dropDownButton(),
    );
  }

  // Dengan page view builder
  Widget dropDownButton() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: DropdownButton<Product>(
          items: product
              .map(
                (product) => DropdownMenuItem<Product>(
                  value: product,
                  child: Text(product.name),
                ),
              )
              .toList(),
          value: selectedProduct,
          onChanged: (Product? value) {
            setState(() {
              selectedProduct = value;
            });
          },
          // untuk mengubah panjang dropdown button
          isExpanded: true,
          icon: const Icon(Icons.person),
          hint: const Text('Selected Produk'),
        ),
      ),
    );
  }
}
