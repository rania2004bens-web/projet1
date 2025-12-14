import 'package:flutter/material.dart';
import 'product.dart';

class ProductPage extends StatelessWidget {
  final Product product;

  const ProductPage({required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pink,
        title: Text(product.name),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(product.image, height: 250),
            SizedBox(height: 20),

            Text(
              product.name,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 10),

            Text(
              "${product.oldPrice.toInt()} DA",
              style: TextStyle(
                decoration: TextDecoration.lineThrough,
                color: Colors.grey,
                fontSize: 16,
              ),
            ),

            SizedBox(height: 5),

            Text(
              "${product.newPrice.toInt()} DA",
              style: TextStyle(color: Colors.green, fontSize: 22),
            ),

            SizedBox(height: 20),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pink,
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 12),
              ),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text("Produit ajouté au panier"),
                    backgroundColor: Colors.pink,
                    duration: Duration(seconds: 2),
                  ),
                );
              },
              child: Text(
                "Ajouter au panier",
                style: TextStyle(fontSize: 16, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}