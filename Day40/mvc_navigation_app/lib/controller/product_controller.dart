import 'package:flutter/material.dart';
import '../model/product_model.dart';
import '../view/product_detail_view.dart';

class ProductController {

  List<Product> products = [
    Product(
      name: "Laptop",
      description: "Powerful coding laptop",
      price: 75000,
    ),

    Product(
      name: "Phone",
      description: "Flagship smartphone",
      price: 45000,
    ),

    Product(
      name: "Headphones",
      description: "Noise cancelling headset",
      price: 5000,
    ),
  ];

  void openDetails(BuildContext context, Product product) {

    Navigator.push(
      context,

      MaterialPageRoute(
        builder: (_) => ProductDetailView(product: product),
      ),
    );
  }
}